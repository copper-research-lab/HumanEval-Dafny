function sumc(s: seq<int>, p: seq<bool>) : int
    requires |s| == |p|
    {
        if |s| == 0 then 0 else (if p[0] then s[0] else 0) + sumc(s[1..], p[1..])
    }
// pure-end
function add_conditon(lst: seq<int>) : (p : seq<bool>)
    ensures |lst| == |p|
    {
        seq(|lst|, i requires 0 <= i < |lst| => i % 2 == 1 && lst[i] % 2 == 0)
    }

    method add(v: seq<int>) returns (r : int, ghost steps: nat, ghost maxSpaces: nat)
        // post-conditions-start
        ensures r == sumc(v, add_conditon(v))
          ensures steps <= |v|
  ensures maxSpaces <= 1
  // post-conditions-end
        {
}
