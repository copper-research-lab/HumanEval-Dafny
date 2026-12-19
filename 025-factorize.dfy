ghost function BoundLog2(n: nat): nat
  decreases n
{
  if n <= 1 then 0 else 1 + BoundLog2(n / 2)
}

function prod(s: seq<int>) : int {
  if |s| == 0 then 1 else prod(s[..|s| - 1]) * s[|s| - 1]
}
// pure-end
method factorize(n: nat) returns (factors: seq<nat>, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires n > 0
  // pre-conditions-end
  // post-conditions-start
  ensures prod(factors) == n
    ensures steps <= n + 1
  ensures maxSpaces <= BoundLog2(n) + 1
  // post-conditions-end
{
}
