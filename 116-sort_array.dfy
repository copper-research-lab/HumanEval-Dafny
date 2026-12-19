ghost function BoundAbs(x: int): nat {
  if x < 0 then (-x) as nat else x as nat
}

ghost function BoundLog2(n: nat): nat
  decreases n
{
  if n <= 1 then 0 else 1 + BoundLog2(n / 2)
}

ghost function BoundMaxAbs(s: seq<int>): nat
  decreases |s|
{
  if |s| == 0 then 0 else
    var rest := BoundMaxAbs(s[1..]);
    var a := BoundAbs(s[0]);
    if a >= rest then a else rest
}

function popcount(n: nat): nat {
  if n == 0 then 0
  else popcount(n / 2) + n % 2
}
// pure-end
method sort_array(s: seq<nat>) returns (sorted: seq<nat>, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures forall i, j :: 0 <= i < j < |sorted| ==> popcount(sorted[i]) <= popcount(sorted[j])
  ensures |sorted| == |s|
  ensures multiset(s) == multiset(sorted)
    ensures steps <= |s| * |s| + |s| * (BoundLog2(BoundMaxAbs(s)) + 1)
  ensures maxSpaces <= |s|
  // post-conditions-end
{
}
