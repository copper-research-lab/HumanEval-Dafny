method compare(scores: seq<int>, guesses: seq<int>) returns (result: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires |scores| == |guesses|
  // pre-conditions-end
  // post-conditions-start
  ensures |result| == |scores|
  ensures forall i :: 0 <= i < |result| ==> result[i] == abs(scores[i] - guesses[i])
    ensures steps <= |scores|
  ensures maxSpaces <= |scores|
  // post-conditions-end
{
}
function abs(x: int): int
    ensures 0 <= abs(x)
{
  if x < 0 then -x else x
}
// pure-end
