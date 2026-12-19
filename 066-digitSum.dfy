function digitSum_rec(s: string): int
  // post-conditions-start
  ensures digitSum_rec(s) >= 0
  // post-conditions-end
{
  // impl-start
  if |s| == 0 then
    0
  else
    var remaining := digitSum_rec(s[1..]);
    to_int(s[0]) + remaining
  // impl-end
}

function to_int(c: char): int
    ensures 'A' <= c <= 'Z' ==> to_int(c) == c as int
    ensures c < 'A' || c > 'Z' ==> to_int(c) == 0
{
    if 'A' <= c <= 'Z' then c as int else 0
}
// pure-end
method digitSum(s: string) returns (res: int, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures res == digitSum_rec(s)
      ensures steps <= |s|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
