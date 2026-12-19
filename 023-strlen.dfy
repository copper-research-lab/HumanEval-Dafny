method strlen(s: string) returns (len: int, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures len == |s|
    ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
