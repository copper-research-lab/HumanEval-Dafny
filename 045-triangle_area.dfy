method triangle_area(a: real, h: real) returns (area: real, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires h >= 0.0 && a >= 0.0
  // pre-conditions-end
  // post-conditions-start
  ensures area == (h * a) / 2.0
    ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
