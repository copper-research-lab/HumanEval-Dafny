method right_angle_triangle(a : int, b : int, c : int) returns (result : bool, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures result == (a * a + b * b == c * c || a * a + c * c == b * b || b * b + c * c == a * a)
    ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
