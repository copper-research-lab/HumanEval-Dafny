function is_sorted(a: seq<int>) : bool {
  forall i, j :: 0 <= i < j < |a| ==> a[i] <= a[j]
}
// pure-end
method move_one_ball(a: seq<int>) returns (can: bool, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires |a| > 0
  requires forall i, j :: 0 <= i < |a| && 0 <= j < |a| && i != j ==> a[i] != a[j]
  // pre-conditions-end
  // post-conditions-start
  ensures can <==> exists i :: 0 <= i < |a| && is_sorted(a[i..] + a[..i])
    ensures steps <= |a| * |a|
  ensures maxSpaces <= |a|
  // post-conditions-end
{
}
