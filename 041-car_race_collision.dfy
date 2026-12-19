method car_race_collision(n: int) returns (cnt: int, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires n >= 0
  // pre-conditions-end
  // post-conditions-start
  ensures cnt == n * n
    ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
