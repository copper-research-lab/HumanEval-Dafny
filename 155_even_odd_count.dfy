ghost function BoundAbs(x: int): nat {
  if x < 0 then (-x) as nat else x as nat
}

ghost function BoundDigits(n: nat): nat
  decreases n
{
  if n < 10 then 1 else 1 + BoundDigits(n / 10)
}

method even_odd_count(n: int) returns (even: nat, odd: nat, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures n == 0 ==> even == 1
  ensures n != 0 ==> even == even_count(abs(n))
  ensures odd == odd_count(abs(n))
    ensures steps <= BoundDigits(BoundAbs(n))
  ensures maxSpaces <= 1
  // post-conditions-end
{
}
function odd_count(n: nat): nat {
  if n == 0 then 0
  else odd_count(n / 10) + n % 2
}
// pure-end
function even_count(n: nat): nat
{
  if n == 0 then 0
  else even_count(n / 10) + (1 - n % 2)
}
// pure-end

function abs(x: int): nat
  ensures abs(x) >= 0
  ensures abs(x) == x || abs(x) == -x
{
  (if x >= 0 then x else -x) as nat
}
//pure-end
