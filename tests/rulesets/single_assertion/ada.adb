-- Rule fixture: a function with exactly one Assert pragma.
function Halve (Value : Integer) return Integer is -- ruleset:match
begin
   pragma Assert (Value mod 2 = 0);
   return Value / 2;
end Halve;
