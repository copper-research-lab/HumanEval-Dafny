function tri_rec(n: nat): nat
  decreases if n % 2 == 0 then 0 else n
{
  if n == 1 then 3
  else if n % 2 == 0 then 1 + n / 2
  else tri_rec(n - 1) + tri_rec(n - 2) + tri_rec(n + 1)
}
// pure-end
method tri(n: nat) returns (result: seq<nat>, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures |result| == n + 1
  ensures forall i :: 0 <= i <= n ==> result[i] == tri_rec(i)
    ensures steps <= n + 1
  ensures maxSpaces <= n + 1
  // post-conditions-end
{
}
