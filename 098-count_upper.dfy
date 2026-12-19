method count_upper(s: string) returns (cnt: int, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures cnt == |set i | 0 <= i < |s| && i % 2 == 0 && is_upper_vowel(s[i])|
    ensures steps <= |s|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
function is_upper_vowel(c: char) : bool {
  c == 'A' || c == 'E' || c == 'U' || c == 'I' || c == 'O'
}
// pure-end
