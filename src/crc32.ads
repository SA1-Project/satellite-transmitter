with Interfaces;
with Common_Types;

package CRC32 is

   use Interfaces;
   use Common_Types;
   
   function Compute (Data : Byte_Array; Length : Natural) return Unsigned_32;

end CRC32;
