method smallest_change(s: seq<int>) returns (c: int, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures c == |set i | 0 <= i < |s| / 2 && s[i] != s[|s| - 1 - i]|
    ensures steps <= |s|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
