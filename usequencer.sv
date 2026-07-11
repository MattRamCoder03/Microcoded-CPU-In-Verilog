module usequencer(
    input logic clk, input logic clr, input logic rst, input logic [3:0] opcode, output logic [7:0] debug_mapp_addr, output logic [3:0] uop);
    //enable not present for simulation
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
	8'h00: rom_out = 000000000000000000000000000001; // nop
	8'h01: rom_out = 000000001100000000000000000010; // mar <- pc
	8'h02: rom_out = 110000000001010000000000000011; // mdr <- M[mar], pc <- pc + 1
	8'h03: rom_out = 000000000000001000000000000100; // ir <- mdr
	8'h04: rom_out = 000000000000000000000100000001; // MAP

	8'h10: rom_out = 000000001100000000000000010001; //mar <- pc
	8'h11: rom_out = 110000000001010000000000010010; // mdr <- M[mar], pc <- pc + 1
	8'h12: rom_out = 000000000000000111000000000001; // r_n <- mdr

	8'h20: rom_out = 000000001100000000000000100001; // mar <- pc
	8'h21: rom_out = 110000000001010000000000100010; // mdr <- M[mar], pc <- pc + 1
	8'h22: rom_out = 000000010100000000000000100011; // mar <- mdr
	8'h23: rom_out = 000000000001010000000000100100; // mdr <- M[mar]
	8'h24: rom_out = 000000000000000111000000000001; // r_n <- mdr

	8'h30: rom_out = 000000001100000000000000110001; // mar <- pc
	8'h31: rom_out = 110000000001010000000000110010; // mdr <- M[mar], pc <- pc + 1
	8'h32: rom_out = 000000010100010000000000110011;// mar <- mdr, mdr <- r_m
	8'h33: rom_out = 000000000010000000000000000001; // M[mar] <- mdr

	8'h40: rom_out = 000000000000000101000000000001; // r_n <- r_m

	8'h50: rom_out = 000000000000000011000000000001; // r_n <- r_n + r_m

	8'h60: rom_out = 000000000000000001000000000001; // r_n <- r_n xor r_m

	8'h70: rom_out = 000000000000000000110000000001; // Z <- not V

	8'h80: rom_out = 000000000000000000010000000001; // Z <- V

	8'h90: rom_out = 000000001100000000000010010001; // mar <- pc
	8'h91: rom_out = 000000000001010000000010010010; //mdr <- M[mar]
	8'h92: rom_out = 001000000000000000000000000001; // pc <- mdr

	8'hA0: rom_out = 000000001100000000000010100001; // mar <- pc
	8'hA1: rom_out = 110000000001010000000010100010; //mdr <- M[mar], pc <- pc + 1
	8'hA2: rom_out = 001000000000000000001000000001; // pc <- mdr

	8'hB0: rom_out = 000000001100000000000010110001; // mar <- pc
	8'hB1: rom_out = 110000000001010000000010110010; // mdr <- M[mar], pc <- pc + 1
	8'hB2: rom_out = 000000100000000000000000000001; // sp <- mdr

	8'hC0: rom_out = 000000000100000000000011000001; // mar <- sp
	8'hC1: rom_out = 000000000001010000000011000010; // mdr <- M[mar]
	8'hC2: rom_out = 000000000000000111000000000001; // r_n <- mdr 

	8'hD0: rom_out = 110001000000000000000011010001; // sp <- sp - 1, pc <- pc + 1
	8'hD1: rom_out = 000000000100110000000011010010; // mar <- sp, mdr <- pc
	8'hD2: rom_out = 010000000010000000000011010011; // M[mar] <- mdr, pc <- pc - 1
	8'hD3: rom_out = 000000001100000000000011010100; // mar <- pc
	8'hD4: rom_out = 000000000001010000000011010101; //mdr <- M[mar]
	8'hD5: rom_out = 001000000000000000000000000001; // pc <- mdr

	8'hE0: rom_out = 000000000100000000000011100001; // mar <- sp
	8'hE1: rom_out = 000011000001010000000011100010; // mdr <- M[mar], sp <- sp + 1
	8'hE2: rom_out = 001000000000000000000000000001; // pc <- mdr
	8'hF0: rom_out = 000100000000000000000000000001; // pc <- 0
		default: rom_out=21'd0;
	endcase
end 

assign uop = out_rom[rom_width-9:10];
assign debug_map_addr = out_rom[8:0];
  
endmodule
