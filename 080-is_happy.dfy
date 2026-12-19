function ThreeDistinct(s: string, i: int): bool
    requires 0 < i < |s| - 1
{
    (s[i - 1] != s[i]) && (s[i] != s[i + 1]) && (s[i - 1] != s[i + 1])
}
// pure-end
function Happy(s: string) : bool
{
    |s| >= 3 &&
    forall i :: 0 < i < |s| - 1 ==> ThreeDistinct(s, i)
}
// pure-end
method is_happy(s: string) returns (happy : bool, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures happy <==> Happy(s)
      ensures steps <= |s|
  ensures maxSpaces <= 1
  // post-conditions-end
    {
}
