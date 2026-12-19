ghost function BoundNat(n: int): nat {
  if n < 0 then 0 else n as nat
}

method make_a_pile(n: int) returns (pile: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires n >= 0
  // pre-conditions-end
  // post-conditions-start
  ensures |pile| == n
  ensures forall i :: 1 <= i < n ==> pile[i] == pile[i - 1] + 2
  ensures n > 0 ==> pile[0] == n
    ensures steps <= BoundNat(n) + 1
  ensures maxSpaces <= BoundNat(n) + 1
  // post-conditions-end
{
}
