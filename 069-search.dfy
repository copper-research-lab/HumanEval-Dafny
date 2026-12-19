method freq(s: seq<int>, x: int) returns (count: int, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures count == |(set i | 0 <= i < |s| && s[i] == x)|
      ensures steps <= |s|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
