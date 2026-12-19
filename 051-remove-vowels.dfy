function is_vowel(c: char) : bool
{
    c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u' || c == 'A' || c == 'E' || c == 'I' || c == 'O' || c == 'U'
}

method remove_vowels(text : string) returns (s : string, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures forall i : int :: i >= 0 && i < |s| ==> !is_vowel(s[i])
    ensures forall i : int :: i >= 0 && i < |s| ==> s[i] in text
    ensures forall j : int :: j >= 0 && j < |text| && !is_vowel(text[j]) ==> text[j] in s
      ensures steps <= |text|
  ensures maxSpaces <= |text|
  // post-conditions-end
{
}
