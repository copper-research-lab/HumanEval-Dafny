method reverse_delete(s: string, chars: string) returns (res: string, is_palindrome: bool, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures forall i :: 0 <= i < |res| ==> res[i] !in chars
  ensures forall i :: 0 <= i < |res| ==> res[i] in s
  ensures forall i :: 0 <= i < |s| && s[i] !in chars ==> s[i] in res
  ensures is_palindrome <==> is_palindrome_pred(res)
    ensures steps <= |s| * |s| + |s| * |chars|
  ensures maxSpaces <= |s|
  // post-conditions-end
{
}
function is_palindrome_pred(s : string) : bool {
  forall k :: 0 <= k < |s| ==> s[k] == s[|s| - 1 - k]
}
// pure-end
