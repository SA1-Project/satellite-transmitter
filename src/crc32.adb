with Interfaces;

package body CRC32 is

   use Interfaces;

   Polynomial : constant Unsigned_32 := 16#04C11DB7#;

   function Compute (Data : Byte_Array; Length : Natural) return Unsigned_32 is
      CRC : Unsigned_32 := 16#FFFFFFFF#;
   begin

      for I in 0 .. Length - 1 loop

         CRC := CRC xor Shift_Left (Unsigned_32 (Data (I)), 24);

         for Bit in 1 .. 8 loop

            if (CRC and 16#80000000#) /= 0 then
               CRC := Shift_Left (CRC, 1) xor Polynomial;
            else
               CRC := Shift_Left (CRC, 1);
            end if;

         end loop;

      end loop;

      return not CRC; -- Final inversion

   end Compute;

end CRC32;
