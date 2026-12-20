/* Copyright (c) Gerbil contributors. */
#ifndef GERBIL_STD_OS_MEMORY_NATIVE_H
#define GERBIL_STD_OS_MEMORY_NATIVE_H

#include <errno.h>
#include <stdint.h>
#include <stddef.h>

#if defined(__APPLE__) && defined(__MACH__)
#include <mach/mach.h>
#elif defined(__FreeBSD__)
#include <sys/types.h>
#include <sys/sysctl.h>
#elif defined(__OpenBSD__)
#include <sys/types.h>
#include <sys/sysctl.h>
#include <uvm/uvmexp.h>
#elif defined(__NetBSD__)
#include <sys/types.h>
#include <sys/sysctl.h>
#include <uvm/uvm_extern.h>
#elif defined(__DragonFly__)
#include <sys/types.h>
#include <sys/sysctl.h>
#include <sys/vmmeter.h>
#endif

/* System-wide estimate in bytes, or negative errno. Inactive pages may need
 * writeback; counters can change during sampling. This is not a hard bound on
 * available memory or a guarantee that an allocation will succeed. */
static int64_t
gerbil_available_memory(void)
{
    uint64_t free_pages, reclaimable_pages, page_size, pages;
    uint64_t reserved_pages = 0;

#if defined(__APPLE__) && defined(__MACH__)
    mach_port_t host = mach_host_self();
    vm_size_t native_page_size = 0;
    vm_statistics64_data_t stats;
    mach_msg_type_number_t count = HOST_VM_INFO64_COUNT;
    kern_return_t status, cleanup_status;

    if (host == MACH_PORT_NULL)
        return -EIO;
    status = host_page_size(host, &native_page_size);
    if (status == KERN_SUCCESS)
        status = host_statistics64(host, HOST_VM_INFO64,
                                   (host_info64_t)&stats, &count);
    /* Release our host send right even when either query fails. */
    cleanup_status = mach_port_deallocate(mach_task_self(), host);
    /* Mach errors have a different namespace from errno. */
    if (status != KERN_SUCCESS || cleanup_status != KERN_SUCCESS ||
        count != HOST_VM_INFO64_COUNT)
        return -EIO;
    free_pages = (uint64_t)stats.free_count;
    /* Speculative pages are already included in free_count. */
    reclaimable_pages = (uint64_t)stats.purgeable_count;
    page_size = (uint64_t)native_page_size;

#elif defined(__FreeBSD__)
    const char *names[] = {
        "vm.stats.vm.v_free_count",
        "vm.stats.vm.v_inactive_count",
        "vm.stats.vm.v_free_reserved",
        "vm.stats.vm.v_page_size"
    };
    uint32_t values[4];
    size_t i;

    for (i = 0; i < sizeof(values) / sizeof(values[0]); ++i) {
        size_t length = sizeof(values[i]);
        if (sysctlbyname(names[i], &values[i], &length, NULL, 0) == -1)
            return -(int64_t)(errno > 0 ? errno : EIO);
        if (length != sizeof(values[i]))
            return -EIO;
    }
    free_pages = (uint64_t)values[0];
    reclaimable_pages = (uint64_t)values[1];
    reserved_pages = (uint64_t)values[2];
    page_size = (uint64_t)values[3];

#elif defined(__OpenBSD__)
    int mib[2] = { CTL_VM, VM_UVMEXP };
    struct uvmexp stats;
    size_t length = sizeof(stats);

    if (sysctl(mib, 2, &stats, &length, NULL, 0) == -1)
        return -(int64_t)(errno > 0 ? errno : EIO);
    if (length != sizeof(stats) || stats.pagesize <= 0 ||
        stats.free < 0 || stats.inactive < 0 || stats.reserve_kernel < 0)
        return -EIO;
    free_pages = (uint64_t)stats.free;
    reclaimable_pages = (uint64_t)stats.inactive;
    reserved_pages = (uint64_t)stats.reserve_kernel;
    page_size = (uint64_t)stats.pagesize;

#elif defined(__NetBSD__)
    int mib[2] = { CTL_VM, VM_UVMEXP2 };
    struct uvmexp_sysctl stats;
    size_t length = sizeof(stats);

    if (sysctl(mib, 2, &stats, &length, NULL, 0) == -1)
        return -(int64_t)(errno > 0 ? errno : EIO);
    if (length != sizeof(stats) || stats.pagesize <= 0 ||
        stats.free < 0 || stats.inactive < 0 || stats.reserve_kernel < 0)
        return -EIO;
    free_pages = (uint64_t)stats.free;
    /* Use the longstanding inactive field, not the newer fileclean field. */
    reclaimable_pages = (uint64_t)stats.inactive;
    reserved_pages = (uint64_t)stats.reserve_kernel;
    page_size = (uint64_t)stats.pagesize;

#elif defined(__DragonFly__)
    struct vmstats stats;
    size_t length = sizeof(stats);

    if (sysctlbyname("vm.vmstats", &stats, &length, NULL, 0) == -1)
        return -(int64_t)(errno > 0 ? errno : EIO);
    if (length != sizeof(stats) || stats.v_free_count < 0 ||
        stats.v_cache_count < 0 || stats.v_free_reserved < 0)
        return -EIO;
    free_pages = (uint64_t)stats.v_free_count;
    reclaimable_pages = (uint64_t)stats.v_cache_count;
    reserved_pages = (uint64_t)stats.v_free_reserved;
    page_size = (uint64_t)stats.v_page_size;

#else
    return -ENOSYS;
#endif

    if (page_size == 0)
        return -EIO;
    if (free_pages > UINT64_MAX - reclaimable_pages)
        return -EOVERFLOW;
    pages = free_pages + reclaimable_pages;
    pages = pages > reserved_pages ? pages - reserved_pages : 0;
    /* This ceiling also prevents uint64_t multiplication overflow. */
    if (pages > (uint64_t)INT64_MAX / page_size)
        return -EOVERFLOW;
    return (int64_t)(pages * page_size);
}

#endif /* GERBIL_STD_OS_MEMORY_NATIVE_H */
