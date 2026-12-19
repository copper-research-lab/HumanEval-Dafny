method any_int(a: int, b: int, c: int) returns (r: bool, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures r == (a == b + c || b == a + c || c == a + b)
    ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
