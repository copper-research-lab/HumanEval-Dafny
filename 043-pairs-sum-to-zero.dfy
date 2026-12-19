method pairs_sum_to_zero(l : seq<int>) returns (result : bool, ghost steps: nat, ghost maxSpaces: nat)
   // post-conditions-start
    ensures result ==> exists i : int, j : int :: 0 <= i < |l| && 0 <= j < |l| && i != j && l[i] + l[j] == 0
    ensures !result ==> forall i : int, j : int :: 0 <= i < |l| && 0 <= j < |l| && i != j ==> l[i] + l[j] != 0
      ensures steps <= |l| * |l|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
