method sort_even(a: seq<int>) returns (sorted: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires |a| > 0
  // pre-conditions-end
  // post-conditions-start
  ensures |sorted| == |a|
  ensures forall i, j :: 0 <= i < j && 2 * i < |sorted| && 2 * j < |sorted| ==>
      sorted[2 * i] <= sorted[2 * j]
      ensures forall i :: 0 <= i < |a| && i % 2 == 1 ==> sorted[i] == a[i]
      ensures multiset(a) == multiset(sorted)
    ensures steps <= |a| * |a| * |a|
  ensures maxSpaces <= |a|
  // post-conditions-end
{
}
