method common(l1 : seq<int>, l2 : seq<int>) returns (c : set<int>, ghost steps: nat, ghost maxSpaces: nat)
   // post-conditions-start
    ensures forall i :: i in c ==> i in l1 && i in l2
    ensures forall i :: i in l1 && i in l2 ==> i in c
      ensures steps <= |l1| * |l2| + |l1|
  ensures maxSpaces <= |l1|
  // post-conditions-end
{
}
