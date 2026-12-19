ghost function BoundLog2(n: nat): nat
  decreases n
{
  if n <= 1 then 0 else 1 + BoundLog2(n / 2)
}

method solve(n: nat) returns (r: nat, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures r == popcount(n)
    ensures steps <= BoundLog2(n) + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
function popcount(n: nat): nat {
  if n == 0 then 0 else n % 2 + popcount(n / 2)
}
// pure-end
