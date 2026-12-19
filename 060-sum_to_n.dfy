method sum_to_n(n: int) returns (r : int, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures r == n * (n + 1) / 2
    ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
