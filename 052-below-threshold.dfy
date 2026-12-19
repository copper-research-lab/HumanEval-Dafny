method below_threshold(l : seq<int>, t : int) returns (b : bool, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures b == (forall i : int :: i >= 0 && i < |l| ==> l[i] < t)
      ensures steps <= |l|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
