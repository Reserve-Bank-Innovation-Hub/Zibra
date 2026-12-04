-- Rule fixture: an allocation outside initialization.
procedure Copy_Name is
   Copy : access String;
begin
   Copy := new String'("name"); -- ruleset:match
end Copy_Name;
