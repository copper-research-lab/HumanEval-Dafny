datatype Option<T> = None | Some(T)

function getVal(mx : Option<int>) : int
    requires exists i : int :: mx == Some(i)
{
    match mx {
        case Some(n) => n
    }
}
// pure-end
method rolling_max(numbers: seq<int>) returns (result : seq<int>, ghost steps: nat, ghost maxSpaces: nat)
    // post-conditions-start
    ensures |numbers| == |result|
    ensures forall i : int :: i >= 0 && i < |numbers| ==> numbers[i] <= result[i]
    ensures forall i : int :: i >= 0 && i + 1 < |numbers| ==> result[i] <= result[i + 1]
      ensures steps <= |numbers|
  ensures maxSpaces <= |numbers|
  // post-conditions-end
{
}
