ghost function BoundNat(n: int): nat {
  if n < 0 then 0 else n as nat
}

method maximum(s: seq<int>, k: int) returns (result: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires 1 <= k <= |s|
  requires 1 <= |s| <= 1000
  requires forall x :: x in s ==> -1000 <= x <= 1000
  // pre-conditions-end
  // post-conditions-start
  ensures |result| == k
  ensures forall i, j :: 0 <= i < j < k ==> result[i] <= result[j]
  ensures forall x :: x in result ==> x in s
    ensures steps <= |s| * |s| + BoundNat(k)
  ensures maxSpaces <= |s|
  // post-conditions-end
{
}
