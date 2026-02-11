with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Image_Generator;
with Pixel_Packer;
with Packet_Builder;
with Common_Types;
with Stream_Serializer;


procedure Main is
   use Ada.Text_IO;
   use Image_Generator;
   use Pixel_Packer;
   use Packet_Builder;
   use Common_Types;

   Pixels  : Pixel_Array (0 .. Width - 1);
   Packed  : Byte_Array (0 .. (Width * 3 / 2) - 1);
   Packets : Packet_Array (0 .. 0); -- temporary declaration

begin

  Pixels := Generate_Checkboard(0);
  Packed := Pixel_Packer.Pack_12bit(Pixels);
  Packets := Packet_Builder.Build_Packets
             (Packed,
              0,
              0);
   Stream_Serializer.Write_Stream(Packets, "raw_stream.bin");

   Put_Line ("Packet count: " & Integer'Image (Packets'Length));

end Main;
