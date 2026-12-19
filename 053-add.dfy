method add(x: int, y: int) returns (z: int, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures z == x + y
    ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
