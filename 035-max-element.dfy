method max_element(l : seq<int>) returns (result : int, ghost steps: nat, ghost maxSpaces: nat)
    // pre-conditions-start
    requires |l| > 0
    // pre-conditions-end
    // post-conditions-start
    ensures forall i : int :: i >= 0 && i < |l| ==> l[i] <= result
    ensures exists i : int :: i >= 0 && i < |l| && l[i] == result
      ensures steps <= |l|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
