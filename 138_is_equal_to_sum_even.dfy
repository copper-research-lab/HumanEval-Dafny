method is_equal_to_sum_even(n: int) returns (b : bool, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures b <==> n % 2 == 0 && n >= 8 // 2 + 2 + 2 + (n - 6)
    ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
