ghost function BoundMaxLen(ss: seq<string>): nat
  decreases |ss|
{
  if |ss| == 0 then 0 else
    var rest := BoundMaxLen(ss[1..]);
    if |ss[0]| >= rest then |ss[0]| else rest
}

method find_max(strings : seq<string>) returns (s : string, ghost steps: nat, ghost maxSpaces: nat)
   // pre-conditions-start
    requires |strings| > 0
    // pre-conditions-end
    // post-conditions-start
    ensures s in strings
    ensures forall i : int :: 0 <= i < |strings| ==> |set c | c in s| >= |set c | c in strings[i]|
      ensures steps <= |strings| * BoundMaxLen(strings)
  ensures maxSpaces <= BoundMaxLen(strings)
  // post-conditions-end
{
}
