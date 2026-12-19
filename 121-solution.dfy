method solution(numbers: seq<int>) returns (s: int, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures s == sum(numbers, seq(|numbers|, i requires 0 <= i < |numbers| => i % 2 == 0 && numbers[i] % 2 == 1))
    ensures steps <= |numbers|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
function sum(s: seq<int>, p: seq<bool>) : int
  requires |s| == |p|
{
  if |s| == 0 then 0 else (if p[0] then s[0] else 0) + sum(s[1..], p[1..])
}
// pure-end
