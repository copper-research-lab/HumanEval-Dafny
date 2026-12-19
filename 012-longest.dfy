ghost function BoundMaxLen(ss: seq<string>): nat
  decreases |ss|
{
  if |ss| == 0 then 0 else
    var rest := BoundMaxLen(ss[1..]);
    if |ss[0]| >= rest then |ss[0]| else rest
}

datatype Option<T> = None | Some(T)

function getVal(mx : Option<string>) : string
    requires mx != None
{
    match mx {
        case Some(n) => n
    }
}
// pure-end
method longest(strings: seq<string>) returns (result : Option<string>, ghost steps: nat, ghost maxSpaces: nat)
  // post-conditions-start
  ensures result == None <==> |strings| == 0
  ensures result != None ==> forall s :: s in strings ==> |getVal(result)| >= |s|
  ensures result != None ==> getVal(result) in strings 
    ensures steps <= |strings|
  ensures maxSpaces <= |strings| + BoundMaxLen(strings)
  // post-conditions-end
{
}
