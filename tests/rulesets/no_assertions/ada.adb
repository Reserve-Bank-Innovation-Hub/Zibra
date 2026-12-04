-- Rule fixture: a function with no Assert pragma.
function Double_Value (Value : Integer) return Integer is -- ruleset:match
begin
   return Value + Value;
end Double_Value;
