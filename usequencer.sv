module usequencer(
    input logic clk, 
                  input logic rst, 
                  input logic [3:0] opcode, 
                  output logic [7:0] debug_mapp_addr, 
                  output logic [3:0] uop);

  parameter rom_width = 30;
  
  wire [7:0] temporary;
  wire mux_sel;
  wire [7:0] out_pc_mux;
  reg [7:0] rom_address;
  reg [rom_width-1:0] out_rom;

  assign mux_sel = out_rom[8];
  
endmodule
