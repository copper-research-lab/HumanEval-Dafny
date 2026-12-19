method generate_integers(a : int, b : int) returns (result: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures forall i : int :: i >= 0 && i < |result| ==> result[i] % 2 == 0
  ensures forall i : int :: i >= 0 && i < |result| ==> result[i] in [2, 4, 6, 8]
    ensures steps <= 8
  ensures maxSpaces <= 4
  // post-conditions-end
{
}
