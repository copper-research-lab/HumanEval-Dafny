method sort_third(a: seq<int>) returns (sorted_even: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires |a| > 0
  // pre-conditions-end
  // post-conditions-start
  ensures |sorted_even| == |a|
  ensures forall i, j :: 0 <= i < j < |sorted_even| && i % 3 == 0 && j % 3 == 0 ==>
      sorted_even[i] <= sorted_even[j]
  ensures forall i :: 0 <= i < |a| && i % 3 != 0 ==> sorted_even[i] == a[i]
  ensures multiset(a) == multiset(sorted_even)
    ensures steps <= |a| * |a| * |a|
  ensures maxSpaces <= |a|
  // post-conditions-end
{
}
