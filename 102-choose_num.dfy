ghost function BoundAbs(x: int): nat {
  if x < 0 then (-x) as nat else x as nat
}

method choose_num(x : int, y : int) returns (num : int, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  requires 0 <= x && 0 <= y
  // pre-conditions-end
  // post-conditions-start
  ensures num == -1 || (num >= x && num <= y)
  ensures num == -1 || num % 2 == 0
  ensures num == -1 || (forall i : int :: x <= i <= y && i % 2 == 0 ==> num >= i)
  ensures num == -1 <==> (x > y || (x == y && x % 2 == 1))
    ensures steps <= BoundAbs(x) + BoundAbs(y) + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
