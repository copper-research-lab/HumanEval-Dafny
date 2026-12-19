function sum(s: seq<int>) : int
{
    if |s| == 0 then 0 else s[0] + sum(s[1..])
}
// pure-end
function square_seq(lst: seq<int>) : (sq : seq<int>)
    ensures |sq| == |lst|
{
    seq(|lst|, i requires 0 <= i < |lst| => if i % 3 == 0 then lst[i] * lst[i] else (if i % 4 == 0 then lst[i] * lst[i] * lst[i] else lst[i]))
}
// pure-end
method sum_squares(lst: seq<int>) returns (r : int, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures r == sum(square_seq(lst))
      ensures steps <= |lst|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
