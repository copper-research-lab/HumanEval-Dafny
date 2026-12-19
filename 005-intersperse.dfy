method intersperse(numbers: seq<int>, delimeter: int) returns (res: seq<int>, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures |numbers| != 0 ==> |numbers| * 2 - 1 == |res|
  ensures |numbers| == 0 ==> |res| == 0
  ensures forall i : int :: i >= 0 && i < |res| && i % 2 == 0 ==> res[i] == numbers[i / 2]
  ensures forall i : int :: i >= 0 && i < |res| && i % 2 == 1 ==> res[i] == delimeter
    ensures steps <= |numbers| * |numbers|
  ensures maxSpaces <= 2 * |numbers|
  // post-conditions-end
{
}
