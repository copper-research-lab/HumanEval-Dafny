function is_palindrome(s : string) : bool {
    forall k :: 0 <= k < |s| ==> s[k] == s[|s| - 1 - k]
}
// pure-end
function starts_with(result : string, s : string) : bool {
    |result| >= |s| && forall k :: 0 <= k < |s| ==> result[k] == s[k]
}
// pure-end
method make_palindrome(s: string) returns (result: string, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures |result| <= 2 * |s|
    ensures is_palindrome(result)
    ensures starts_with(result, s)
      ensures steps <= |s| * |s| * |s|
  ensures maxSpaces <= 2 * |s|
  // post-conditions-end
{
}
