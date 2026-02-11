with Interfaces;
with Common_Types;

package Packet_Builder is

   use Interfaces;
   use Common_Types;

   Max_Payload : constant := 512;

   type Packet_Header is record
      Sync         : Unsigned_16;
      Packet_Id    : Unsigned_16;
      Line_Number  : Unsigned_32;
      Payload_Size : Unsigned_32;
      Checksum     : Unsigned_32;
   end record;

   pragma Pack (Packet_Header);

   type Packet is record
      Header  : Packet_Header;
      Payload : Byte_Array (0 .. Max_Payload - 1);
   end record;

   type Packet_Array is array (Natural range <>) of Packet;

   function Build_Packets
     (Data        : Byte_Array;
      Line_Number : Unsigned_32;
      Start_Id    : Unsigned_16)
      return Packet_Array;

end Packet_Builder;
