ghost function BoundNat(n: int): nat {
  if n < 0 then 0 else n as nat
}

method largest_divisor(n: int) returns (d : int, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires n > 1
  // pre-conditions-end
  // post-conditions-start
  ensures 1 <= d < n
  ensures n % d == 0
  ensures forall k :: d < k < n ==> n % k != 0
    ensures steps <= BoundNat(n) + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
