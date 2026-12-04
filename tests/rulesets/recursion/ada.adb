-- Rule fixture: a function that calls itself.
function Factorial (N : Integer) return Integer is -- ruleset:match
begin
   if N <= 1 then
      return 1;
   end if;
   return N * Factorial (N - 1);
end Factorial;
