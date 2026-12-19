method all_prefixes(s: string) returns (prefixes: seq<string>, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures |prefixes| == |s|
    ensures forall i :: 0 <= i < |prefixes| ==> s[..i+1] == prefixes[i]
      ensures steps <= |s|
  ensures maxSpaces <= |s|
  // post-conditions-end
{
}
