function IsPrimeHexDigit(c: char): bool
{
  c == '2' || c == '3' || c == '5' || c == '7' || c == 'B' || c == 'D'
}
// pure-end
function hex_key_rec(num: seq<char>) : (count : int)
  // post-conditions-start
  ensures 0 <= count <= |num|
  // post-conditions-end
{
  // impl-start
  if |num| == 0 then 0
  else (if IsPrimeHexDigit(num[0]) then 1 else 0) + hex_key_rec(num[1..])
  // impl-end
}
// pure-end
method hex_key(s: seq<char>) returns (count : int, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures count == hex_key_rec(s)
    ensures 0 <= count <= |s|
      ensures steps <= |s|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
