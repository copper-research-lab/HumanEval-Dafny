method sort_array(s: seq<int>) returns (sorted: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures |sorted| == |s|
  ensures |s| > 0 && (s[0] + s[|s| - 1]) % 2 == 0 ==>
    forall i, j :: 0 <= i < j < |sorted| ==> sorted[i] >= sorted[j]
  ensures |s| > 0 && (s[0] + s[|s| - 1]) % 2 != 0 ==>
    forall i, j :: 0 <= i < j < |sorted| ==> sorted[i] <= sorted[j]
    ensures steps <= |s| * |s|
  ensures maxSpaces <= |s|
  // post-conditions-end
{
}
