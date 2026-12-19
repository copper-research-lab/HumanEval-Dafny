method monotonic(xs: seq<int>) returns (result: bool, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires |xs| > 0
  // pre-conditions-end
  // post-conditions-start
  ensures result <==> (forall i, j :: 0 <= i < j < |xs| ==> xs[i] <= xs[j]) || (forall i, j :: 0 <= i < j < |xs| ==> xs[i] >= xs[j])
    ensures steps <= |xs|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
