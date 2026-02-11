with Interfaces; 
use Interfaces;

package Image_Generator is
   
   Width : constant := 256;
   type Pixel_Array is array (Natural range <>) of Unsigned_16;
   function Generate_Checkboard (Line : Natural) return Pixel_Array;
   
end Image_Generator;
