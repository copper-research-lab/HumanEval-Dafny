ghost function BoundAbs(x: int): nat {
  if x < 0 then (-x) as nat else x as nat
}

method iscube(n: int) returns (r: bool, ghost steps: nat, ghost maxSpaces: nat)
  // pre-conditions-start
  // pre-conditions-end
  // post-conditions-start
  ensures r && n >= 0 ==> exists r :: 0 <= r <= n && n == cube(r)
  ensures !r && n >= 0 ==> forall r :: 0 <= r <= n ==> n != cube(r)
  ensures r && n < 0 ==> exists r :: 0 <= r <= -n && n == -cube(r)
  ensures !r && n < 0 ==> forall r :: 0 <= r <= -n ==> n != -cube(r)
    ensures steps <= BoundAbs(n) + 1
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
function cube(n: int): int { n * n * n }
// pure-end
