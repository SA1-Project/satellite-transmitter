with Interfaces;
with Image_Generator;


package body Pixel_Packer is
   
   use Interfaces;
   function Pack_12bit (Pixels : Image_Generator.Pixel_Array) return Byte_Array is
      
      Output_Length : constant Natural := Pixels'Length * 3 / 2;
      Packed : Byte_Array (0 .. Output_Length - 1 );
      
      I : Natural := Pixels'First;
      O : Natural := Pixels'First;
      
      P1, P2 : Unsigned_16;
      
   begin
      
      while I < Pixels'Last loop
      
         P1 := Pixels (I)     and 16#0FFF#;
         P2 := Pixels (I + 1) and 16#0FFF#;
         
         -- First byte: top 8 bits of P1
         Packed(O) := Unsigned_8 (Shift_Right (P1, 4));
         
         -- Second byte: lower 4 bits of P1 + upper 4 bits of P2
         Packed(O + 1) := Unsigned_8 ( (P1 and 16#F#) * 16 + Shift_Right (P2, 8) );
         
         -- Third byte: lower 8 bits of P2
         Packed(O + 2) := Unsigned_8 (P2 and 16#FF#);
         
         I := I + 2;
         O := O + 3;
         
      end loop;
      
      return Packed;
      
      end Pack_12bit;
      
      
   
end Pixel_Packer;
