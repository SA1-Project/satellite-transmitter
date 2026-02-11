with Packet_Builder;
with Common_Types;

package Stream_Serializer is

   procedure Write_Stream (Packets : Packet_Builder.Packet_Array; File_Name : String);

end Stream_Serializer;
