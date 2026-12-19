ghost function BoundNat(n: int): nat {
  if n < 0 then 0 else n as nat
}

function factorial_spec(n : int) : int
  requires n > 0
  decreases n
{
  if n == 1 then 1 else n * factorial_spec(n - 1)
}
// pure-end
function sum_spec(n : int) : int
  requires n > 0
  decreases n
{
  if n == 1 then 1 else n + sum_spec(n - 1)
}
// pure-end
method f(n : int) returns (result : seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires n >= 1
  // pre-conditions-end
  // post-conditions-start
  ensures |result| == n
  ensures forall i : int :: i > 0 && i <= |result| && i % 2 == 0 ==> result[i-1] == factorial_spec(i)
  ensures forall i : int :: i > 0 && i <= |result| && i % 2 != 0 ==> result[i-1] == sum_spec(i)
    ensures steps <= (BoundNat(n) + 1) * (BoundNat(n) + 1)
  ensures maxSpaces <= BoundNat(n) + 1
  // post-conditions-end
{
}
