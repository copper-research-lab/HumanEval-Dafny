ghost function BoundNat(n: int): nat {
  if n < 0 then 0 else n as nat
}

function IsPrime(n: int) : bool
{
  n > 1 && forall k :: 2 <= k < n ==> n % k != 0
}
// pure-end
method count_up_to(n: int) returns (primes: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires n >= 0
  // pre-conditions-end
  // post-conditions-start
  ensures forall i :: 0 <= i < |primes| ==> IsPrime(primes[i])
  ensures forall i :: 0 <= i < |primes| ==> primes[i] < n
  ensures forall p :: 2 <= p < n && IsPrime(p) <==> p in primes
    ensures steps <= (BoundNat(n) + 1) * (BoundNat(n) + 1)
  ensures maxSpaces <= BoundNat(n) + 1
  // post-conditions-end
{
}
