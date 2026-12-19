function sum(s: seq<int>) : int
    {
        if |s| == 0 then 0 else s[0] + sum(s[1..])
    }
// pure-end
function ceil(f: real) : (c : int)
    {
        (f + 1.0).Floor
    }
// pure-end
function square_seq(lst: seq<real>) : (sq : seq<int>)
        ensures |sq| == |lst|
    {
        seq(|lst|, i requires 0 <= i < |lst| => ceil(lst[i] - 0.0001) * ceil(lst[i] - 0.0001))
    }
// pure-end
method sum_squares(lst: seq<real>) returns (r : int, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures r == sum(square_seq(lst))
      ensures steps <= |lst|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
