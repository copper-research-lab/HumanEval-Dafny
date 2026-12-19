ghost function BoundAbs(x: int): nat {
  if x < 0 then (-x) as nat else x as nat
}

function power(x: nat, y: nat): nat {
    if y == 0 then 1 else x * power(x, y-1)
}
// pure-end
method is_simple_power(x: int, n: nat) returns (ans : bool, ghost steps: nat, ghost maxSpaces: nat)
    // pre-conditions-start
    requires n > 0
    // pre-conditions-end
    // post-conditions-start
    ensures ans <==> exists y :: x == power(n, y)
      ensures steps <= BoundAbs(x) + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
