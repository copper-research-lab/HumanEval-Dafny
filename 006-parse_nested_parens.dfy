method parse_nested_parens(paren_string: string) returns (res : seq<int>, ghost steps: nat, ghost maxSpaces: nat)
    // pre-conditions-start
    requires forall i :: i >= 0 && i < |paren_string| ==> paren_string[i] == '(' || paren_string[i] == ')' || paren_string[i] == ' '
    // pre-conditions-end
    // post-conditions-start
    ensures forall x :: x in res ==> x >= 0
      ensures steps <= |paren_string| * |paren_string|
  ensures maxSpaces <= |paren_string|
  // post-conditions-end
{
}
