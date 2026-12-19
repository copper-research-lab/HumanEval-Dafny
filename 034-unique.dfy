method unique(s: seq<int>) returns (result: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures forall i, j :: 0 <= i < j < |result| ==> result[i] < result[j]
    ensures forall x :: x in result ==> x in s
    ensures forall x :: x in s ==> x in result
      ensures steps <= |s| * |s| * |s|
  ensures maxSpaces <= |s|
  // post-conditions-end
{
}
