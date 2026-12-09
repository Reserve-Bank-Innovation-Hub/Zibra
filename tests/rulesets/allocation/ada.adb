-- Rule fixture: an allocation outside initialization.
with Interfaces.C.Strings;

procedure Copy_Name is
   Copy : access String;
   Name : Interfaces.C.Strings.chars_ptr;
begin
   Copy := new String'("name"); -- ruleset:match
   Name := Interfaces.C.Strings.New_String ("name");
end Copy_Name;
