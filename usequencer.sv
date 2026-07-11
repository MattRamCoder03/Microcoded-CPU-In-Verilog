module usequencer(
    input logic clk, input logic clr, input logic rst, input logic [3:0] opcode, output logic [7:0] debug_mapp_addr, output logic [3:0] uop);
    
parameter rom_width = 30;
  
wire [7:0] temp;
wire pc_mux_sel;
wire [7:0] out_pc_mux;
reg [7:0] rom_address;
reg [rom_width-1:0] out_rom;
    
assign pc_mux_sel = out_rom[8];
assign temp ={opcode,4'd0};

///program counter mux 
assign out_pc_mux = pc_mux_sel ? temp:out_rom[7:0];

always_ff@(posedge clk) begin 
    if (clr) begin 
        rom_address<=8'd0;
    end 
    else begin 
        rom_address<=out_pc_mux;
    end 
end 

always_comb begin 
	case (rom_address)
		// read from rom here
		default: rom_out=21'd0;
	endcase
end 

assign uop = out_rom[rom_width-9:10];
assign debug_map_addr = out_rom[8:0];
  
endmodule
