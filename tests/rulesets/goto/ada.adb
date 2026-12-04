-- Rule fixture: an unstructured jump.
procedure Cleanup (Value : in out Integer) is
begin
   if Value < 0 then
      goto Out_Of_Here; -- ruleset:match
   end if;
   Value := Value + 1;
   <<Out_Of_Here>>
   null;
end Cleanup;
