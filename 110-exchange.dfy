function IsEven(n: int) : bool
{
  n % 2 == 0
}
// pure-end
function CountEvens(lst: seq<int>): nat
{
  // impl-start
  if |lst| == 0 then 0
  else (if IsEven(lst[0]) then 1 else 0) + CountEvens(lst[1..])
  // impl-end
}
// pure-end
method exchange(lst1: seq<int>, lst2: seq<int>) returns (result: string, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires |lst1| > 0 && |lst2| > 0
  // pre-conditions-end
  // post-conditions-start
  ensures result == "YES" || result == "NO"
  ensures result == "YES" ==> CountEvens(lst1) + CountEvens(lst2) >= |lst1|
  ensures result == "NO" ==> CountEvens(lst1) + CountEvens(lst2) < |lst1|
    ensures steps <= |lst1| + |lst2|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
