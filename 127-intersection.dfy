ghost function BoundAbs(x: int): nat {
  if x < 0 then (-x) as nat else x as nat
}

function IsPrime(n: nat) : bool
{
  n > 1 &&
  forall k :: 2 <= k < n ==> n % k != 0
}
// pure-end
function min(a: int, b: int): int
{
  if a <= b then a else b
}
// pure-end
function max(a: int, b: int): int
{
  if a >= b then a else b
}
// pure-end
method intersection(start1: int, end1: int, start2: int, end2: int) returns (result: string, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires start1 <= end1 && start2 <= end2
  // pre-conditions-end
  // post-conditions-start
  ensures result == "YES" || result == "NO"
  ensures result == "YES" <==>
    (max(start1, start2) <= min(end1, end2) &&
     IsPrime((min(end1, end2) - max(start1, start2) + 1) as nat))
    ensures steps <= BoundAbs(end1 - start1) + BoundAbs(end2 - start2) + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
