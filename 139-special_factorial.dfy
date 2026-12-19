function factorial(n: nat): nat
  decreases n
{
  if n == 0 then 1 else n * factorial(n - 1)
}
// pure-end
function special_factorial_rec(n: nat): nat
  decreases n
{
  if n == 0 then 1 else factorial(n) * special_factorial_rec(n - 1)
}
// pure-end
method special_factorial(n: nat) returns (result: nat, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires n > 0
  // pre-conditions-end
  // post-conditions-start
  ensures result == special_factorial_rec(n)
    ensures steps <= n + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
