ghost function BoundNat(n: int): nat {
  if n < 0 then 0 else n as nat
}

method is_prime(k: int) returns (result: bool, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires k >= 1
  // pre-conditions-end
  // post-conditions-start
  ensures result ==> forall i :: 2 <= i < k ==> k % i != 0
  ensures (k > 1 && !result) ==> exists j :: 2 <= j < k && k % j == 0
    ensures steps <= BoundNat(k) + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
