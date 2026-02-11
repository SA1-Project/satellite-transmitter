with Interfaces;
use Interfaces;

package body Image_Generator is

   function Generate_Checkboard (Line : Natural) return Pixel_Array is
      Pixels : Pixel_Array (0 .. Width - 1);
      Block  : constant := 32;
   begin

      for X in Pixels'Range loop
         if ((X / Block + Line / Block) mod 2) = 0 then
            Pixels(X) := 4095;
         else
            Pixels(X) := 0;
         end if;
      end loop;

      return Pixels;

   end Generate_Checkboard;

end Image_Generator;
