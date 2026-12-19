ghost function BoundMaxLen(ss: seq<string>): nat
  decreases |ss|
{
  if |ss| == 0 then 0 else
    var rest := BoundMaxLen(ss[1..]);
    if |ss[0]| >= rest then |ss[0]| else rest
}

function comparison(a : string, b : string, i : int): bool
    requires 0 <= i <= |a| && 0 <= i <= |b|
    decreases |a| - i
    decreases |b| - i
    ensures (a == b) ==> comparison(a, b, i)
{
    if (i < |a| && i < |b|) then
        if a[i] < b[i] then
            true
        else if a[i] > b[i] then
            false
        else
            comparison(a, b, i + 1)
    else
        if |a| <= |b| then
            true
        else
            false
}
// pure-end
method sorted_list_sum(list: seq<string>) returns (sorted: seq<string>, ghost steps: nat, ghost maxSpaces: nat)
    requires |list| > 0
    ensures |sorted| <= |list|
    ensures forall i : int :: 0 <= i < |sorted| ==> |sorted[i]| % 2 == 0
    ensures forall x : int, y : int :: 0 <= x < y < |sorted| ==> |sorted[x]| <= |sorted[y]|
    ensures multiset(sorted) <= multiset(list)
  ensures steps <= |list| * |list| * |list| + |list| * |list| * BoundMaxLen(list)
  ensures maxSpaces <= |list|
{
}
