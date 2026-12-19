method vowels_count(s: string) returns (count: int, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures count >= 0
  ensures count == |(set i | 0 <= i < |s| && is_vowel(s[i]))| + if |s| > 0 && (s[|s| - 1] == 'y' || s[|s| - 1] == 'Y') then 1 else 0
    ensures steps <= |s|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
function is_vowel(c: char): bool
  ensures is_vowel(c) <==> c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u' || c == 'A' || c == 'E' || c == 'I' || c == 'O' || c == 'U'
{
    c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u' || c == 'A' || c == 'E' || c == 'I' || c == 'O' || c == 'U'
}
// pure-end
