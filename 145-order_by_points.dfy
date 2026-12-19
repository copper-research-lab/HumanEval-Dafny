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
method order_by_points(s: seq<int>) returns (sorted: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures forall i, j :: 0 <= i < j < |sorted| ==> digits_sum(sorted[i]) <= digits_sum(sorted[j])
  ensures |sorted| == |s|
  ensures multiset(s) == multiset(sorted)
    ensures steps <= |s| * |s| * |s|
  ensures maxSpaces <= |s|
  // post-conditions-end
{
}
