ghost function BoundAbs(x: int): nat {
  if x < 0 then (-x) as nat else x as nat
}

// recursive version should be more promising
method greatest_common_divisor(a: int, b: int) returns (gcd: int, ghost steps: nat, ghost maxSpaces: nat)
    // pre-conditions-start
    requires a != 0 || b != 0
    // pre-conditions-end
    // post-conditions-start
    ensures gcd != 0
      ensures steps <= BoundAbs(a) + BoundAbs(b) + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
