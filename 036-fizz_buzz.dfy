ghost function BoundLog2(n: nat): nat
  decreases n
{
  if n <= 1 then 0 else 1 + BoundLog2(n / 2)
}

method fizz_buzz(n: nat) returns (result: nat, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures result == sum(
    seq(n, i requires 0 <= i < n => (if i % 11 == 0 || i % 13 == 0 then count7_r(i) else 0))
  )
    ensures steps <= (n + 1) * (BoundLog2(n) + 1)
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
function count7_r(x: nat): nat {
  var lst := if x % 10 == 7 then 1 else 0;
  if x < 10 then lst else lst + count7_r(x / 10)
}
// pure-end
function sum(s: seq<int>) : int {
  if |s| == 0 then 0 else s[0] + sum(s[1..])
}
// pure-end
