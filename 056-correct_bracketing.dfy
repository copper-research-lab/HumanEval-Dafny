function CalcBal(s: string, i: int, j: int) : int
    requires 0 <= i <= j <= |s|
{
    if i == j then 0
    else (if s[j - 1] == '<' then 1 else -1) + CalcBal(s, i, j - 1)
}
// pure-end
method correct_bracketing(s: string) returns (b: bool, ghost steps: nat, ghost maxSpaces: nat)
    // pre-conditions-start
    requires forall i :: 0 <= i < |s| ==> s[i] == '<' || s[i] == '>'
    // pre-conditions-end
    // post-conditions-start
    ensures (forall i :: 0 <= i <= |s| ==> CalcBal(s, 0, i) >= 0) && (CalcBal(s, 0, |s|) == 0) ==> b
    ensures b ==> (forall i :: 0 <= i <= |s| ==> CalcBal(s, 0, i) >= 0) && (CalcBal(s, 0, |s|) == 0)
      ensures steps <= |s|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
