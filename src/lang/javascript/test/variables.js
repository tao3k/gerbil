#lang :javascript
function f(){return typeof a+a}
console.log(f());
var a=1;
console.log(f());
console.log(typeof b); var b=2;
if(true){var c=3} console.log(c);
for(var i=0;i<2;i++){} console.log(i);
var g=function(n){return n<2?n:g(n-1)+g(n-2)}; console.log(g(15), g.name);
var d=1; var d; console.log(d); var d=3; console.log(d);
var [p,q=p]=[4]; console.log(p,q);
if(d){var k=1} var k=function(){return 'k'}; console.log(k());
export var e1=5; console.log(e1);

// a builtin that the module assigns is a variable of the module
{
  const before = Number;
  console.log(Number("3"), (5).constructor === Number);
  Number = 12;
  console.log(Number, Number + 1, (5).constructor === before);
  Number = before;
  console.log(Number("4"));
  Array = function () { throw new Error("not this one"); };
  console.log(Object.getOwnPropertyNames({ a: 1 }), [1, 2].map(x => x * 2));
  [Map, { a: Set }] = [1, { a: () => "called" }];
  console.log(Map, Set());
  (Boolean => { Boolean = 2; console.log(Boolean); })(1);
  console.log(Boolean(0));
}
