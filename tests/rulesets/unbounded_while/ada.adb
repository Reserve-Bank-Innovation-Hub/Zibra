-- Rule fixture: an unconditional while loop.
function Count_Down (Value : Integer) return Integer is
   Current : Integer := Value;
begin
   while True loop -- ruleset:match
      Current := Current - 1;
   end loop;
   return Current;
end Count_Down;
