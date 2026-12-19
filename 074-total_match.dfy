ghost function BoundSumLengths(ss: seq<string>): nat
  decreases |ss|
{
  if |ss| == 0 then 0 else |ss[0]| + BoundSumLengths(ss[1..])
}

method total_match(list1: seq<string>, list2: seq<string>) returns (result: seq<string>, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures |result| == |list1| || |result| == |list2|
  ensures result == list1 || result == list2
  ensures sum_chars_rec(result) <= sum_chars_rec(list1)
  ensures sum_chars_rec(result) <= sum_chars_rec(list2)
  ensures sum_chars_rec(list1) == sum_chars_rec(list2) ==> result == list1
    ensures steps <= BoundSumLengths(list1) + BoundSumLengths(list2)
  ensures maxSpaces <= BoundSumLengths(list1) + BoundSumLengths(list2)
  // post-conditions-end
{
}
function sum_chars_rec(list: seq<string>): nat
{
  if |list| == 0 then 0
  else |list[0]| + sum_chars_rec(list[1..])
}
// pure-end
