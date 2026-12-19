ghost function BoundNat(n: int): nat {
  if n < 0 then 0 else n as nat
}

function modp_rec(n: int, p: int): int
  requires p > 0
  requires n >= 0
{
    if n == 0 then 1 % p else (modp_rec(n - 1, p) * 2) % p
}
// pure-end
method modp(n: int, p: int) returns (r: int, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires p > 0
  requires n >= 0
  // pre-conditions-end
  // post-conditions-start
  ensures r == modp_rec(n, p)
    ensures steps <= BoundNat(n) + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
