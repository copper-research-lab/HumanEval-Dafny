method is_palindrome(text : string) returns (result : bool, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures result == (forall i : int :: i >= 0 && i < |text| ==> text[i] == text[|text| - i - 1])
      ensures steps <= |text|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
