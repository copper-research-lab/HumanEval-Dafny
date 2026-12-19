function IsSubstring(s: string, sub: string) : bool
{
  |s| >= |sub| && exists i {:trigger s[i..i+|sub|]} :: 0 <= i <= |s| - |sub| && s[i..i+|sub|] == sub
}
// pure-end
function RotateString(s: string, n: nat): string
  requires 0 <= n <= |s|
{
  s[n..] + s[..n]
}
// pure-end
method cycpattern_check(word: string, pattern: string) returns (result: bool, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures result ==> exists i :: 0 <= i <= |pattern| && IsSubstring(word, RotateString(pattern, i))
  ensures !result ==> forall i :: 0 <= i <= |pattern| ==> !IsSubstring(word, RotateString(pattern, i))
    ensures steps <= |word| * |pattern| * |pattern|
  ensures maxSpaces <= |pattern|
  // post-conditions-end
{
}
