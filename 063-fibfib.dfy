function fibfib(n: nat): nat
  decreases n
{
  if n == 0 || n == 1 then 0
  else if n == 2 then 1
  else fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)
}
// pure-end
method ComputeFibFib(n: nat) returns (result: nat, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures result == fibfib(n)
    ensures steps <= n + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
