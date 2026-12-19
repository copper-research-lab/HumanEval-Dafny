function Sum(a: seq<int>, s: int, t: int): int
  requires 0 <= s <= t <= |a|
{
  if s == t then 0 else Sum(a, s, t-1) + a[t-1]
}
// pure-end
method minSubArraySum(a: seq<int>) returns (s: int, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires |a| > 0
  // pre-conditions-end
  // post-conditions-start
  ensures forall p,q :: 0 <= p < q <= |a| ==> Sum(a, p, q) >= s
  ensures exists k, m :: 0 <= k < m <= |a| && s == Sum(a, k, m)
    ensures steps <= |a|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
