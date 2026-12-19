function IsPrime(n: nat) : bool
{
  n > 1 &&
  forall k :: 2 <= k < n ==> n % k != 0
}
// pure-end
method x_or_y(n: nat, x: int, y: int) returns (result: int, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures IsPrime(n) ==> result == x
  ensures !IsPrime(n) ==> result == y
    ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
