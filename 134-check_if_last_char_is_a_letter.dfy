method check_if_last_char_is_a_letter(s: string) returns (b: bool, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures b <==> |s| > 0 && is_alpha(s[|s| - 1]) && (|s| == 1 || s[|s| - 2] == ' ')
    ensures steps <= |s|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
function is_alpha(c: char) : bool {
    'a' <= c <= 'z' || 'A' <= c <= 'Z'
}
// pure-end
