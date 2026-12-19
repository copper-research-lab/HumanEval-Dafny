method incr_list(l: seq<int>) returns (result: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures |result| == |l|
    ensures forall i :: 0 <= i < |l| ==> result[i] == l[i] + 1
      ensures steps <= |l|
  ensures maxSpaces <= |l|
  // post-conditions-end
{
}
