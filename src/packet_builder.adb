with Interfaces;
with CRC32;

package body Packet_Builder is

   use Interfaces;

   function Checksum (Data : Byte_Array; Size : Natural) return Unsigned_32 is
      Sum : Unsigned_32 := 0;
   begin
      for I in 0 .. Size - 1 loop
         Sum := Sum + Unsigned_32 (Data (I));
      end loop;
      return Sum;
   end Checksum;


   function Build_Packets (Data : Byte_Array; Line_Number : Unsigned_32; Start_Id : Unsigned_16) return Packet_Array is

      Packet_Count : constant Natural := (Data'Length + Max_Payload - 1) / Max_Payload;

      Result : Packet_Array (0 .. Packet_Count - 1);

      Offset : Natural := 0;
      P_Id   : Unsigned_16 := Start_Id;

   begin

      for P in Result'Range loop

         declare
            Remaining : constant Natural := Data'Length - Offset;

            Size : constant Natural := Natural'Min (Max_Payload, Remaining);
         begin

            -- Fill header
            Result(P).Header.Sync         := 16#ABCD#;
            Result(P).Header.Packet_Id    := P_Id;
            Result(P).Header.Line_Number  := Line_Number;
            Result(P).Header.Payload_Size := Unsigned_32 (Size);

            -- Copy payload
            for I in 0 .. Size - 1 loop
               Result(P).Payload(I) := Data (Offset + I);
            end loop;

            -- Compute checksum
            --Result(P).Header.Checksum :=
            --  Checksum (Result(P).Payload, Size);

            Result(P).Header.Checksum :=
              CRC32.Compute
                (Result(P).Payload,
                 Size);


            Offset := Offset + Size;
            P_Id   := P_Id + 1;

         end;

      end loop;

      return Result;

   end Build_Packets;

end Packet_Builder;
