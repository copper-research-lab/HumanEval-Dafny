ghost function BoundAbs(x: int): nat {
  if x < 0 then (-x) as nat else x as nat
}

ghost function BoundMaxAbs(s: seq<int>): nat
  decreases |s|
{
  if |s| == 0 then 0 else
    var rest := BoundMaxAbs(s[1..]);
    var a := BoundAbs(s[0]);
    if a >= rest then a else rest
}

ghost function BoundDigits(n: nat): nat
  decreases n
{
  if n < 10 then 1 else 1 + BoundDigits(n / 10)
}

method count_nums(s: seq<int>) returns (cnt: nat, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures cnt == |set i | 0 <= i < |s| && digits_sum(s[i]) > 0|
    ensures steps <= |s| * (BoundDigits(BoundMaxAbs(s)) + 1)
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
function digits_sum(x: int): int
  decreases abs(x)
{
  if abs(x) < 10 then x else abs(x) % 10 + digits_sum(if x > 0 then x / 10 else -(-x / 10))
}
// pure-end
function abs(x: int): int
  ensures abs(x) >= 0
  ensures abs(x) == x || abs(x) == -x
{
  if x >= 0 then x else -x
}
// pure-end
