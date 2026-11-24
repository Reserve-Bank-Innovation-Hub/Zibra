--  SPDX-License-Identifier: Apache-2.0
--  Each `expect:` comment lists the rules reported for its line; other lines report none.
with Ada.Unchecked_Deallocation;                       --  expect: allocation
procedure Demo is
   type Buffer is array (Positive range <>) of Integer; --  expect: explicit_integer
   type Buffer_Access is access Buffer;
   type Count is new Natural;                          --  expect: explicit_integer
   procedure Free is new Ada.Unchecked_Deallocation (Buffer, Buffer_Access); --  expect: allocation
   P : Buffer_Access := new Buffer (1 .. 16);          --  expect: allocation
   function Fact (N : Natural) return Natural is      --  expect: assertions explicit_integer recursion
   begin
      if N = 0 then
         return 1;
      end if;
      return N * Fact (N - 1);
   end Fact;
   procedure Checked (X : Integer) is                  --  expect: explicit_integer
   begin
      pragma Assert (X > 0);
      pragma Assert (X < 9);
   end Checked;
begin
   loop                                                --  expect: loop_bound
      exit;
   end loop;
   while True loop                                     --  expect: loop_bound
      null;
   end loop;
   for I in 1 .. 3 loop
      null;
   end loop;
   Free (P);
end Demo;
