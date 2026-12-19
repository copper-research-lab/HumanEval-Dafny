function psum(s: seq<int>): int
{
    if |s| == 0 then 0
    else psum(s[..(|s|)-1]) + s[ |s| - 1 ]
}
// pure-end
method below_zero(ops: seq<int>) returns (res : bool, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures !res ==> forall i : int :: 0 <= i <= |ops| ==> psum(ops[..i]) >= 0
    ensures res ==> exists i : int :: 0 <= i <= |ops| && psum(ops[..i]) < 0
      ensures steps <= |ops|
  ensures maxSpaces <= 1
  // post-conditions-end
    {
}
