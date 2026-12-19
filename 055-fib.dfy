function fib(n: nat): nat
  decreases n
{
  if n == 0 then 0
  else if n == 1 then 1
  else fib(n - 1) + fib(n - 2)
}
// pure-end
method ComputeFib(n: nat) returns (result: nat, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures result == fib(n)
    ensures steps <= n + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
