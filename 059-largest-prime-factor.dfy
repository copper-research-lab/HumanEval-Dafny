ghost function BoundNat(n: int): nat {
  if n < 0 then 0 else n as nat
}

function is_prime_pred(k: int) : bool
{
  forall i :: 2 <= i < k ==> k % i != 0
}
// pure-end
method largest_prime_factor(n: int) returns (largest: int, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires n >= 2
  // pre-conditions-end
  // post-conditions-start
  ensures 1 <= largest <= n && (largest == 1 || (largest > 1 && is_prime_pred(largest)))
    ensures steps <= BoundNat(n) * BoundNat(n) + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
