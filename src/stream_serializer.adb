with Ada.Streams.Stream_IO;
with Ada.Streams;
with Packet_Builder;
with Common_Types;

package body Stream_Serializer is

   use Ada.Streams;
   use Ada.Streams.Stream_IO;
   use Packet_Builder;
   use Common_Types;

   procedure Write_Stream (Packets : Packet_Array; File_Name : String) is

      File : File_Type;

   begin

      Create (File, Out_File, File_Name);

      for P of Packets loop

         -- Write Header as raw bytes
         declare
            Header_Bytes : Stream_Element_Array (1 .. Packet_Header'Size / 8);
            for Header_Bytes'Address use P.Header'Address;
         begin
            Write (File, Header_Bytes);
         end;

         -- Write Payload
         declare
            Payload_Bytes : Stream_Element_Array (1 .. Stream_Element_Offset (P.Header.Payload_Size));
            for Payload_Bytes'Address use P.Payload'Address;
         begin
            Write (File, Payload_Bytes);
         end;

      end loop;

      Close (File);

   end Write_Stream;

end Stream_Serializer;
