

method truncate_number(x : real) returns (d : real, ghost steps: nat, ghost maxSpaces: nat)
    // pre-conditions-start
    requires x >= 0.0
    // pre-conditions-end
    // post-conditions-start
    ensures (0.0 <= d <= 1.0)
    ensures (x - d) == (x.Floor as real)
      ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
    {
}
