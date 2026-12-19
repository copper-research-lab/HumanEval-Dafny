function Prime(p: nat) : bool
{
    p > 1 &&
    forall k :: 1 < k < p ==> p % k != 0
}
// pure-end
method is_multiply_prime(x: nat) returns (ans : bool, ghost steps: nat, ghost maxSpaces: nat)
    // pre-conditions-start
    requires x > 1
    // pre-conditions-end
    // post-conditions-start
    ensures ans <==> exists a: nat, b: nat, c: nat :: Prime(a) && Prime(b) && Prime(c) && x == a * b * c
      ensures steps <= x * x * x
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
