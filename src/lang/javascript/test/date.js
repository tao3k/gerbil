#lang :javascript
const show = (...a) => console.log(...a.map(x => x instanceof Date ? (isNaN(x) ? "invalid" : x.toISOString()) : x));
show(new Date(0), new Date(NaN), new Date(8.64e15), new Date(8.64e15 + 1), new Date(-62198755200000), new Date(-1));
show(new Date(2024, 1, 29), new Date(2024, 0), new Date(99, 0, 1), new Date(2024, 12, 1), new Date(2024, 0, 0), new Date(2024, 0, 1, 25, 61, 61, 1001));
show(Date.UTC(2024), Date.UTC(2024, 1, 30), Date.UTC(), Date.UTC(NaN), Date.UTC(1970, 0, 1, 0, 0, 0, 0.9));
for (const s of ["2024", "2024-02", "2024-02-29", "2024-02-29T12:34", "2024-02-29T12:34:56", "2024-02-29T12:34:56.789Z", "2024-02-29T12:34:56.7+05:30",
  "+002024-01-01", "-000001-01-01T00:00:00Z", "2024-13-01", "2024-01-32", "2024-01-01T24:00:00Z", "2024-01-01T24:00:01Z", "nonsense", "",
  "Dec 16, 2025", "16 December 2025 13:12:05", "Wed Dec 16 2025 13:12:05 GMT-0800 (Pacific Standard Time)", "Wed, 16 Dec 2025 21:12:05 GMT", "12/16/2025", "12/16/2025 1:30 PM", "2025-12-16 10:00", "Dec 16 2025 12:00 AM", "Jan 1 2020 PST"])
  show(s, new Date(s));
const d = new Date(2024, 2, 10, 1, 30); show(d.getHours(), d.getTimezoneOffset()); d.setHours(2); show(d, d.getHours(), d.getTimezoneOffset());
show(new Date(2024, 10, 3, 1, 30), new Date(2024, 10, 3, 2, 30), new Date(2050, 6, 1), new Date(2050, 11, 1), new Date(2100, 2, 14, 2, 30));
const e = new Date(Date.UTC(2024, 0, 31, 10, 20, 30, 40));
show(e.getUTCFullYear(), e.getUTCMonth(), e.getUTCDate(), e.getUTCDay(), e.getUTCHours(), e.getUTCMinutes(), e.getUTCSeconds(), e.getUTCMilliseconds(), e.getFullYear(), e.getMonth(), e.getDate(), e.getDay(), e.getHours());
e.setUTCMonth(1); show(e); e.setUTCFullYear(2023, 5, 15); show(e); e.setUTCHours(0, 0, 0, 0); show(e); e.setUTCDate(0); show(e); e.setMonth(NaN); show(e); e.setFullYear(2020); show(e); show(e.setTime(5), e.setHours());
const f = new Date(2025, 11, 16, 13, 12, 5);
console.log(f.toDateString(), f.toTimeString().slice(0, 17), f.toUTCString());
console.log(JSON.stringify({ f, g: new Date(NaN) }), typeof (f + 1), f - 0, +f === f.getTime(), `${new Date(NaN)}`, f > new Date(0), f[Symbol.toPrimitive]("number"));
console.log([f], { f }, new Date(NaN), typeof Date(), typeof Date.now(), Math.abs(Date.now() - new Date()) < 1000, Object.prototype.toString.call(f));
try { new Date(NaN).toISOString(); } catch (x) { console.log(x.name); } try { Date.prototype.getTime.call({}); } catch (x) { console.log(x.name); }
class D2 extends Date { tomorrow() { return new D2(this.getTime() + 864e5); } } console.log(new D2(0).tomorrow().toISOString(), new D2(0) instanceof Date);
const g = new Date(0); g.setUTCFullYear(-1); show(g, g.getUTCFullYear()); console.log(g.toUTCString(), new Date(-62167219200000).toUTCString());
