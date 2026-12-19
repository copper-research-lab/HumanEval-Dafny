ghost function BoundMaxLen(ss: seq<string>): nat
  decreases |ss|
{
  if |ss| == 0 then 0 else
    var rest := BoundMaxLen(ss[1..]);
    if |ss[0]| >= rest then |ss[0]| else rest
}

method filter_by_prefix(xs: seq<string>, p: string) returns (filtered: seq<string>, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures forall i :: 0 <= i < |filtered| ==> starts_with(filtered[i], p)
    ensures steps <= |xs| * (BoundMaxLen(xs) + |p| + 1)
  ensures maxSpaces <= |xs|
  // post-conditions-end
{
}
function starts_with(s: string, p: string): bool {
  |p| == 0 || (|s| != 0 && |s| >= |p| && s[0] == p[0] && starts_with(s[1..], p[1..]))
}
// pure-end
