method same_chars(s0 : string, s1 : string) returns (b : bool, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures b == ((set i | i in s0) == (set i | i in s1))
      ensures steps <= |s0| + |s1|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
