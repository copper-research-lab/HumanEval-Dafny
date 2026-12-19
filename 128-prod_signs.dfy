datatype Option<T> = None | Some(T)

function getVal(mx : Option<int>) : int
    requires mx != None
{
    match mx {
        case Some(n) => n
    }
}
// pure-end

function abs(x: int): int
  ensures abs(x) >= 0
  ensures abs(x) == x || abs(x) == -x
  ensures x >= 0 ==> abs(x) == x
  ensures x < 0 ==> abs(x) == -x
{
  if x >= 0 then x else -x
}
// pure-end
function sum_abs(s: seq<int>) : int
  ensures sum_abs(s) >= 0
{
  if |s| == 0 then 0 else abs(s[0]) + sum_abs(s[1..])
}
// pure-end
method prod_signs(numbers: seq<int>) returns (so: Option<int>, ghost steps: nat, ghost maxSpaces: nat)
  ensures so == None <==> |numbers| == 0
  ensures |numbers| > 0 && !(0 in numbers) ==> abs(getVal(so)) == sum_abs(numbers)
  ensures 0 in numbers <==> so == Some(0)
  ensures |numbers| > 0 ==> |set i | 0 <= i < |numbers| && numbers[i] < 0| % 2 == 1 ==> getVal(so) <= 0
  ensures |numbers| > 0 ==> |set i | 0 <= i < |numbers| && numbers[i] < 0| % 2 == 0 ==> getVal(so) >= 0
  ensures steps <= |numbers|
  ensures maxSpaces <= 1
{
}
