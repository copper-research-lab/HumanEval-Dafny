method strange_sort_list(s: seq<int>) returns (strange: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures |s| == |strange|
      ensures steps <= |s| * |s| * |s|
  ensures maxSpaces <= |s|
  // post-conditions-end
{
}
