method eat(number : int, need : int, remaining : int) returns (result: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires number >= 0 && need >= 0 && remaining >= 0
  // pre-conditions-end
  // post-conditions-start
  ensures |result| == 2
  ensures remaining >= need ==> result[0] == number + need && result[1] == remaining - need
  ensures remaining < need ==> result[0] == number + remaining && result[1] == 0
    ensures steps <= 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
