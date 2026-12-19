method is_sorted(a: seq<int>) returns (f: bool, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures f == forall i, j :: 0 <= i <= j < |a| ==> a[i] <= a[j] && forall i :: 0 <= i < |a| ==> count_set(a, a[i]) <= 2
    ensures steps <= |a| * |a|
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
function count_set(a: seq<int>, x: int): int {
  |set i | 0 <= i < |a| && a[i] == x|
}
// pure-end
