with Interfaces;
with Image_Generator;
with Common_Types;


package Pixel_Packer is
   
   use Interfaces;
   use Common_Types;

   function Pack_12bit (Pixels : Image_Generator.Pixel_Array) return Byte_Array;

end Pixel_Packer;
