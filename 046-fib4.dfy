function fib4_rec(n: nat): nat
  decreases n
{
  if n == 0 || n == 1 || n == 3 then 0
  else if n == 2 then 2
  else fib4_rec(n - 1) + fib4_rec(n - 2) + fib4_rec(n - 3) + fib4_rec(n - 4)
}
// pure-end
method fib4(n: nat) returns (result: nat, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures result == fib4_rec(n)
    ensures steps <= n + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
