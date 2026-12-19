function sum(s: seq<int>) : int {
    if |s| == 0 then 0 else s[0] + sum(s[1..])
}
// pure-end
function prod(s: seq<int>) : int {
    if |s| == 0 then 1 else s[0] * prod(s[1..])
}
// pure-end
method sum_product(numbers: seq<int>) returns (s : int, p : int, ghost steps: nat, ghost maxSpaces: nat)
    // post-condition-start
    ensures s == sum(numbers)
    ensures p == prod(numbers)
      ensures steps <= |numbers|
  ensures maxSpaces <= 1
    // post-condition-end
 {
}
