# Native socket options

Socket options are interpreted at a protocol level, so the level is part of
an option's identity. The available constants depend on the target operating
system.

A listening socket and an accepted connection can need different settings.
Decide which endpoint owns the option and whether it needs to be in place
before binding or connecting.

```scheme
(import :std/os/sockopt)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`SockOpt`](#sockopt) | Associate a socket option with its native value conversions. |
| [Native structures](#native-structures) | Represent multicast memberships and socket linger settings. |
| [Options at IPPROTO_IP](#options-at-ipproto_ip) | Configure IPv4 behavior. |
| [Options at IPPROTO_IPV6](#options-at-ipproto_ipv6) | Configure IPv6 behavior. |
| [Options at IPPROTO_TCP](#options-at-ipproto_tcp) | Configure TCP behavior. |
| [Options at SOL_SOCKET](#options-at-sol_socket) | Set or query socket-level options. |
| [Socket constants](#socket-constants) | Identify socket option names and values. |
| [`defsockopt`](#defsockopt) | Define an option descriptor with its level, native option number and access procedures. |
| [`ip_mreq-imr_interface-set!`](#ip_mreq-imr_interface-set) | Set the local interface address in an IPv4 multicast membership request. |
| [`ip_mreq-imr_multiaddr-set!`](#ip_mreq-imr_multiaddr-set) | Set the multicast group address in an IPv4 membership request. |
| [`ipv6_mreq-ipv6mr_interface-set!`](#ipv6_mreq-ipv6mr_interface-set) | Set the interface index in an IPv6 multicast membership request. |
| [`ipv6_mreq-ipv6mr_multiaddr-set!`](#ipv6_mreq-ipv6mr_multiaddr-set) | Set the multicast group address in an IPv6 membership request. |
| [`socket-device-getsockopt`](#socket-device-getsockopt) | Read the option on an open socket device using the descriptor's getter. |
| [`socket-device-setsockopt`](#socket-device-setsockopt) | Set the option on an open socket device using the descriptor's setter. |

See also [Operating system interfaces](../os.md).

## Reference

### Types and templates

#### SockOpt

```scheme def
(defclass SockOpt
  ((level :  :fixnum)
   (name  :  :fixnum)
   (size  :  :fixnum)
   (getf  :? :procedure)
   (setf  :? :procedure))
  final: #t
  print: (level name))
```

Describes a socket option and the procedures that translate its values to and from
the native representation.

#### Native structures

`ip_mreq`, `ip_mreq_source`, `ipv6_mreq`, `linger`.

### Constants

#### Options at IPPROTO_IP

Pass the `SockOpt` value to the device operations below.

`IPPROTO_IP.IP_ADD_MEMBERSHIP`, `IPPROTO_IP.IP_ADD_SOURCE_MEMBERSHIP`,
`IPPROTO_IP.IP_BLOCK_SOURCE`, `IPPROTO_IP.IP_DROP_MEMBERSHIP`,
`IPPROTO_IP.IP_DROP_SOURCE_MEMBERSHIP`, `IPPROTO_IP.IP_FREEBIND`,
`IPPROTO_IP.IP_HDRINCL`, `IPPROTO_IP.IP_MTU`, `IPPROTO_IP.IP_MTU_DISCOVER`,
`IPPROTO_IP.IP_MULTICAST_ALL`, `IPPROTO_IP.IP_MULTICAST_IF`,
`IPPROTO_IP.IP_MULTICAST_LOOP`, `IPPROTO_IP.IP_MULTICAST_TTL`,
`IPPROTO_IP.IP_NODEFRAG`, `IPPROTO_IP.IP_RECVERR`, `IPPROTO_IP.IP_RECVOPTS`,
`IPPROTO_IP.IP_RECVORIGDSTADDR`, `IPPROTO_IP.IP_RECVTOS`,
`IPPROTO_IP.IP_RECVTTL`, `IPPROTO_IP.IP_RETOPTS`,
`IPPROTO_IP.IP_ROUTER_ALERT`, `IPPROTO_IP.IP_TOS`, `IPPROTO_IP.IP_TTL`,
`IPPROTO_IP.IP_UNBLOCK_SOURCE`.

#### Options at IPPROTO_IPV6

Pass the `SockOpt` value to the device operations below.

`IPPROTO_IPV6.IPV6_ADD_MEMBERSHIP`, `IPPROTO_IPV6.IPV6_ADDRFORM`,
`IPPROTO_IPV6.IPV6_AUTHHDR`, `IPPROTO_IPV6.IPV6_DROP_MEMBERSHIP`,
`IPPROTO_IPV6.IPV6_DSTOPTS`, `IPPROTO_IPV6.IPV6_FLOWINFO`,
`IPPROTO_IPV6.IPV6_HOPLIMIT`, `IPPROTO_IPV6.IPV6_HOPOPTS`,
`IPPROTO_IPV6.IPV6_MTU`, `IPPROTO_IPV6.IPV6_MTU_DISCOVER`,
`IPPROTO_IPV6.IPV6_MULTICAST_HOPS`, `IPPROTO_IPV6.IPV6_MULTICAST_IF`,
`IPPROTO_IPV6.IPV6_MULTICAST_LOOP`, `IPPROTO_IPV6.IPV6_RECVPKTINFO`,
`IPPROTO_IPV6.IPV6_ROUTER_ALERT`, `IPPROTO_IPV6.IPV6_RTHDR`,
`IPPROTO_IPV6.IPV6_UNICAST_HOPS`, `IPPROTO_IPV6.IPV6_V6ONLY`.

#### Options at IPPROTO_TCP

Pass the `SockOpt` value to the device operations below.

`IPPROTO_TCP.TCP_CORK`, `IPPROTO_TCP.TCP_DEFER_ACCEPT`,
`IPPROTO_TCP.TCP_KEEPCNT`, `IPPROTO_TCP.TCP_KEEPIDLE`,
`IPPROTO_TCP.TCP_KEEPINTVL`, `IPPROTO_TCP.TCP_MAXSEG`,
`IPPROTO_TCP.TCP_NODELAY`, `IPPROTO_TCP.TCP_SYNCNT`.

#### Options at SOL_SOCKET

Pass the `SockOpt` value to the device operations below.

`SOL_SOCKET.SO_BROADCAST`, `SOL_SOCKET.SO_DEBUG`, `SOL_SOCKET.SO_DOMAIN`,
`SOL_SOCKET.SO_DONTROUTE`, `SOL_SOCKET.SO_ERROR`, `SOL_SOCKET.SO_KEEPALIVE`,
`SOL_SOCKET.SO_LINGER`, `SOL_SOCKET.SO_PROTOCOL`, `SOL_SOCKET.SO_RCVBUF`,
`SOL_SOCKET.SO_RCVLOWAT`, `SOL_SOCKET.SO_RCVTIMEO`,
`SOL_SOCKET.SO_REUSEADDR`, `SOL_SOCKET.SO_REUSEPORT`,
`SOL_SOCKET.SO_SNDBUF`, `SOL_SOCKET.SO_SNDLOWAT`, `SOL_SOCKET.SO_SNDTIMEO`,
`SOL_SOCKET.SO_TIMESTAMP`, `SOL_SOCKET.SO_TYPE`,
`SOL_SOCKET.SO_USELOOPBACK`.

#### Socket constants

`FIONREAD`, `IP_ADD_MEMBERSHIP`, `IP_ADD_SOURCE_MEMBERSHIP`,
`IP_BIND_ADDRESS_NO_PORT`, `IP_BLOCK_SOURCE`, `IP_DROP_MEMBERSHIP`,
`IP_DROP_SOURCE_MEMBERSHIP`, `IP_FREEBIND`, `IP_HDRINCL`, `IP_MSFILTER`,
`IP_MTU`, `IP_MTU_DISCOVER`, `IP_MULTICAST_ALL`, `IP_MULTICAST_IF`,
`IP_MULTICAST_LOOP`, `IP_MULTICAST_TTL`, `IP_NODEFRAG`, `IP_OPTIONS`,
`IP_PASSSEC`, `IP_PKTINFO`, `IP_RECVERR`, `IP_RECVOPTS`,
`IP_RECVORIGDSTADDR`, `IP_RECVTOS`, `IP_RECVTTL`, `IP_RETOPTS`,
`IP_ROUTER_ALERT`, `IP_TOS`, `IP_TRANSPARENT`, `IP_TTL`,
`IP_UNBLOCK_SOURCE`, `IPTOS_LOWDELAY`, `IPTOS_MINCOST`, `IPTOS_RELIABILITY`,
`IPTOS_THROUGHPUT`, `IPV6_ADD_MEMBERSHIP`, `IPV6_ADDRFORM`, `IPV6_AUTHHDR`,
`IPV6_DROP_MEMBERSHIP`, `IPV6_DSTOPTS`, `IPV6_FLOWINFO`, `IPV6_HOPLIMIT`,
`IPV6_HOPOPTS`, `IPV6_MTU`, `IPV6_MTU_DISCOVER`, `IPV6_MULTICAST_HOPS`,
`IPV6_MULTICAST_IF`, `IPV6_MULTICAST_LOOP`, `IPV6_RECVERR`,
`IPV6_RECVPKTINFO`, `IPV6_ROUTER_ALERT`, `IPV6_RTHDR`, `IPV6_UNICAST_HOPS`,
`IPV6_V6ONLY`, `MSG_CONFIRM`, `MSG_CTRUNC`, `MSG_DONTROUTE`, `MSG_DONTWAIT`,
`MSG_EOR`, `MSG_ERRQUEUE`, `MSG_MORE`, `MSG_NOSIGNAL`, `MSG_OOB`,
`MSG_PEEK`, `MSG_TRUNC`, `MSG_WAITALL`, `SIOCATMARK`, `SIOCINQ`, `SIOCOUTQ`,
`SO_ACCEPTCONN`, `SO_ATTACH_BPF`, `SO_ATTACH_FILTER`,
`SO_ATTACH_REUSEPORT_CBPF`, `SO_ATTACH_REUSEPORT_EBPF`, `SO_BINDTODEVICE`,
`SO_BROADCAST`, `SO_BUSY_POLL`, `SO_DEBUG`, `SO_DETACH_BPF`,
`SO_DETACH_FILTER`, `SO_DOMAIN`, `SO_DONTROUTE`, `SO_ERROR`,
`SO_INCOMING_CPU`, `SO_INCOMING_NAPI_ID`, `SO_KEEPALIVE`, `SO_LINGER`,
`SO_LOCK_FILTER`, `SO_MARK`, `SO_OOBINLINE`, `SO_PASSCRED`, `SO_PASSSEC`,
`SO_PEEK_OFF`, `SO_PEERCRED`, `SO_PEERSEC`, `SO_PRIORITY`, `SO_PROTOCOL`,
`SO_RCVBUF`, `SO_RCVLOWAT`, `SO_RCVTIMEO`, `SO_REUSEADDR`, `SO_REUSEPORT`,
`SO_RXQ_OVFL`, `SO_SELECT_ERR_QUEUE`, `SO_SNDBUF`, `SO_SNDBUFFORCE`,
`SO_SNDLOWAT`, `SO_SNDTIMEO`, `SO_TIMESTAMP`, `SO_TIMESTAMPNS`, `SO_TYPE`,
`SO_USELOOPBACK`, `SOL_SOCKET`, `TCP_CONGESTION`, `TCP_CORK`,
`TCP_DEFER_ACCEPT`, `TCP_INFO`, `TCP_KEEPCNT`, `TCP_KEEPIDLE`,
`TCP_KEEPINTVL`, `TCP_LINGER2`, `TCP_MAXSEG`, `TCP_NODELAY`, `TCP_QUICKACK`,
`TCP_SYNCNT`, `TCP_USER_TIMEOUT`, `TCP_WINDOW_CLAMP`, `TIOCOUTQ`,
`UDP_CORK`.

### Macros

#### defsockopt

```scheme def
(defsockopt level name type get set)
```

Define an option descriptor with its level, native option number and access
procedures.

### Procedures

#### ip_mreq-imr_interface-set!

```scheme def
(def (ip_mreq-imr_interface-set! (mreq : ip_mreq)
                                   (addr : :u8vector))
  => :void)
```

Set the local interface address in an IPv4 multicast membership request.

#### ip_mreq-imr_multiaddr-set!

```scheme def
(def (ip_mreq-imr_multiaddr-set! (mreq : ip_mreq)
                                   (addr : :u8vector))
  => :void)
```

Set the multicast group address in an IPv4 membership request.

#### ipv6_mreq-ipv6mr_interface-set!

```scheme def
(def (ipv6_mreq-ipv6mr_interface-set! (mreq  : ipv6_mreq)
                                        (iface : :fixnum))
  => :void)
```

Set the interface index in an IPv6 multicast membership request.

#### ipv6_mreq-ipv6mr_multiaddr-set!

```scheme def
(def (ipv6_mreq-ipv6mr_multiaddr-set! (mreq : ipv6_mreq)
                                        (addr : :u8vector))
  => :void)
```

Set the multicast group address in an IPv6 membership request.

#### socket-device-getsockopt

```scheme def
(def (socket-device-getsockopt (dev : SocketDevice)
                               (opt : SockOpt)))
```

Read the option on an open socket device using the descriptor's getter.

#### socket-device-setsockopt

```scheme def
(def (socket-device-setsockopt (dev : SocketDevice)
                               (opt : SockOpt)
                               value))
```

Set the option on an open socket device using the descriptor's setter.
