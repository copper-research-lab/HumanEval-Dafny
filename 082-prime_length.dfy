function IsPrime(n: int) : bool
{
  n > 1 &&
  forall k :: 2 <= k < n ==> n % k != 0
}
// pure-end
method prime_length(s: string) returns (p : bool, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures p <==> IsPrime(|s|)
    ensures steps <= |s|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
