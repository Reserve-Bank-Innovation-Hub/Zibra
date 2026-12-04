-- Rule fixture: a bare loop with no exit condition.
procedure Spin (Value : in out Integer) is
begin
   loop -- ruleset:match
      Value := Value + 1;
   end loop;
end Spin;
