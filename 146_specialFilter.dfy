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

function first_digit(n: int): int
  requires n >= 0
  ensures 0 <= first_digit(n) < 10
{
  if n < 10 then n else first_digit(n / 10)
}
// pure-end
function last_digit(n: int): int
  requires n >= 0
  ensures 0 <= last_digit(n) < 10
  ensures last_digit(n) == n % 10
{
  n % 10
}
// pure-end
method specialFilter(s: seq<int>) returns (r: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures forall i :: 0 <= i < |r| ==> r[i] > 10
  ensures forall x :: x in r ==> x in s
  ensures forall i :: 0 <= i < |r| ==> first_digit(r[i]) % 2 == 1 && last_digit(r[i]) % 2 == 1
    ensures steps <= |s| * (BoundDigits(BoundMaxAbs(s)) + 1)
  ensures maxSpaces <= |s|
  // post-conditions-end
{
}
