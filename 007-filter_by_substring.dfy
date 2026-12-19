ghost function BoundMaxLen(ss: seq<string>): nat
  decreases |ss|
{
  if |ss| == 0 then 0 else
    var rest := BoundMaxLen(ss[1..]);
    if |ss[0]| >= rest then |ss[0]| else rest
}

ghost function BoundSumLengths(ss: seq<string>): nat
  decreases |ss|
{
  if |ss| == 0 then 0 else |ss[0]| + BoundSumLengths(ss[1..])
}

//TODO: Better conditions
method filter_by_substring(strings: seq<string>, substring: string) returns (res : seq<string>, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures |res| <= |strings|
    ensures (forall s :: s in res ==> s in strings)
      ensures steps <= |strings| * |strings| + |substring| * BoundSumLengths(strings)
  ensures maxSpaces <= |strings| + BoundMaxLen(strings)
  // post-conditions-end
{
}
