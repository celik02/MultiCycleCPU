module controller
 #(parameter W=4)
 (
	input clk,
	input [2:0] i_OP,
	input i_load, i_comp, i_clr,
	input [3:0] q_out,
	input [W-1:0] i_R1,
	output reg [2:0] op_out, //ALU out signal
	output reg [1:0] alu_src_b_sel, alu_src_a_sel, R0_in_mux_sel, R1_in_mux_sel,
	output reg [1:0] Q_in_mux_sel,
	output reg r0_en, r0_rst, //R0
	output reg r1_en,r1_rst,
	output reg Q_rst, Q_par_ser,Q_shr_l,  //Q shift reg 
	output reg acc_shr_l, acc_rst,acc_par_ser, //ACC
	output reg ovf_rst,
	output [1:0] WSTATE,
	output [2:0] WMUL_STATE,
	output reg acc_en,
	output reg q_en,
	output [3:0] WSC
	
);


reg [1:0] NEXT_STATE, STATE;
reg [2:0] MUL_NEXT_STATE, MUL_STATE, PREV_STATE;
reg [3:0] SC; // to make it handle until 16  bit numbers
reg flag; 
assign WSTATE = STATE;
assign WMUL_STATE = MUL_STATE;
assign WSC = SC;

localparam ADD=3'b000, SUB=3'b001, MUL=3'b010, DIV=3'b011, AND=3'b100, OR=3'b101, XOR=3'b110, BIC=3'b111;
localparam MUL_INIT=3'b000, MUL_COMPR0=3'b001, MUL_COMPR1=3'b010, MUL_ADD=3'b100, MUL_SHR=3'b101, MUL_WRITE=3'b110, END=3'b111;	
localparam LOAD=2'b00, CLR=2'b01, COMP=2'b10;

reg SC_en, SC_rst;


//sequential
always @(posedge clk)
	begin
		STATE<=NEXT_STATE;
		MUL_STATE <=MUL_NEXT_STATE;
		PREV_STATE<=MUL_STATE;
	end
	

//SC  when I tried to implement in state block quartus infered latches. 
always @(posedge clk)
	begin
		if(SC_en)
			SC <= SC - 1'b1;
		else if(SC_rst)
			SC <= W;
	end
	

//combinational 	
always @(*)  // make  this combinational block always run
	begin
		NEXT_STATE = CLR; // default state is CLR
		MUL_NEXT_STATE = MUL_INIT; // kick-start
		
		if(i_comp)
			NEXT_STATE = COMP;  // COMP is the first so it will block LOAD and CLR if it is HIGH
		else if(i_clr)
			NEXT_STATE = CLR;
		else if (i_load)
			NEXT_STATE = LOAD;
		else 
			NEXT_STATE = STATE;

	if(STATE === COMP && i_OP === MUL)
		begin
		
		case(MUL_STATE)
				default:begin
							  NEXT_STATE = STATE;
							  MUL_NEXT_STATE = MUL_STATE;
							 
					     end 
					  
			MUL_INIT:begin
							if(i_R1[W-1])
								MUL_NEXT_STATE = MUL_COMPR0;
							else if(i_R1[0])
								MUL_NEXT_STATE = MUL_ADD;
							else
								MUL_NEXT_STATE = MUL_SHR;
								
							NEXT_STATE = COMP; // to keep state in always COMP during computation.
						
						end
						
			MUL_COMPR0:begin
							  MUL_NEXT_STATE = MUL_COMPR1;
							  NEXT_STATE = COMP;
						  end
			MUL_COMPR1:begin
			
						  if(q_out[0]) //???
								MUL_NEXT_STATE=MUL_ADD;
						  else
								MUL_NEXT_STATE=MUL_SHR;
								
							NEXT_STATE = COMP;
						  end
						  
			MUL_ADD:begin
							MUL_NEXT_STATE = MUL_SHR;
							NEXT_STATE = COMP;
							
					  end
					  
			MUL_SHR:begin
							if(SC == 1)
								MUL_NEXT_STATE = MUL_WRITE;
							else if(q_out[1])
								MUL_NEXT_STATE = MUL_ADD;
							else
								MUL_NEXT_STATE = MUL_SHR;
								
							NEXT_STATE = COMP;
							
					  end
					  
			END:begin  // only reason of having that state is to have one more shift after SC=0
					MUL_NEXT_STATE = MUL_WRITE;
					NEXT_STATE = COMP;
				 end
				 
				 
			MUL_WRITE:begin
					if(i_comp)
						NEXT_STATE = COMP;
					else if(i_clr)
						NEXT_STATE = CLR;
					else if(i_load)
						NEXT_STATE = LOAD;
					else 
						NEXT_STATE = STATE;
					
					    end
						 
		endcase
		
			
	end
		
	else
		begin
//			if(i_comp)
//				NEXT_STATE = COMP;
//			else if(i_clr)
//				NEXT_STATE = CLR;
//			else if(i_load)
//				NEXT_STATE = LOAD;
//			else 
//				NEXT_STATE = STATE;
//		SC = 0;
		end
	end
	
	
always @(*)
	begin
	//deaults for the controller signals
	alu_src_b_sel = 2'b00;
	alu_src_a_sel = 2'b00;
	R0_in_mux_sel = 2'b00;
	R1_in_mux_sel = 2'b00;
	Q_in_mux_sel = 2'b00;
	r0_en = 1'b0;
	r0_rst = 1'b0;
	r1_en = 1'b0;
	r1_rst = 1'b0;
	Q_rst = 1'b0;
	Q_par_ser = 1'b1;
	Q_shr_l = 1'b1;
	acc_shr_l = 1'b0;
	acc_rst = 1'b0;
	acc_par_ser = 1'b1;
	ovf_rst = 1'b0;
	SC_rst = 1'b1;
	SC_en = 1'b0;
	op_out = 3'b000;
	acc_en = 1'b1;
	q_en = 1'b0;
	
	case(STATE)
		default:begin
				  r1_en = 1'b0;
				  r0_en = 1'b0;
				  SC_rst = 1'b0;
				  q_en = 1'b0;
				  end
				  
		LOAD:begin
				  R0_in_mux_sel = 2'b00;
				  r0_en = 1'b1;
				  R1_in_mux_sel = 2'b00;
				  r1_en = 1'b1;
				  q_en = 1'b0;
			  end
		
		CLR:begin
			 r0_rst = 1'b1;
			 r1_rst = 1'b1;
			 acc_rst = 1'b1;
			 Q_rst = 1'b1;
			 ovf_rst = 1'b1;
			 q_en = 1'b1;
			 acc_en = 1'b1;
			 end
			 
	   COMP:begin
			  case(i_OP)
			      default:begin
								acc_en = 1'b1;
							  end
							  
					ADD:begin
						 op_out = 3'b000;
						 alu_src_a_sel = 2'b00;
						 alu_src_b_sel = 2'b01;
						 r1_rst = 1'b1;
						 R0_in_mux_sel = 2'b01;
						 r0_en = 1'b1;
						 r1_en = 1'b0;
						 q_en = 1'b0;
						 end
						 
					SUB:begin
						 op_out = 3'b001;
						 r1_rst = 1'b1;
						 R0_in_mux_sel = 2'b01;
						 r0_en = 1'b1;
						 alu_src_a_sel = 2'b00;
						 alu_src_b_sel = 2'b01;
						 
						 end
						 
						 
					AND:begin
						 op_out = 3'b100;
						 r1_rst = 1'b1;
						 R0_in_mux_sel = 2'b01;
						 r0_en = 1'b1;
						 alu_src_a_sel = 2'b00;
						 alu_src_b_sel = 2'b01;
						 end
						 
					OR:begin
						 op_out = 3'b101;
						 r1_rst = 1'b1;
						 R0_in_mux_sel = 2'b01;
						 r0_en = 1'b1;
						 alu_src_a_sel = 2'b00;
						 alu_src_b_sel = 2'b01;
						 end
					
					XOR:begin
						 op_out = 3'b110;
						 r1_rst = 1'b1;
						 R0_in_mux_sel = 2'b01;
						 r0_en = 1'b1;
						 alu_src_a_sel = 2'b00;
						 alu_src_b_sel = 2'b01;
						 end
						 
					BIC:begin
						 op_out = 3'b111;
						 r1_rst = 1'b1;
						 R0_in_mux_sel = 2'b01;
						 r0_en = 1'b1;
						 alu_src_a_sel = 2'b00;
						 alu_src_b_sel = 2'b01;
						 end
		
						 
					DIV:begin
						 //not implemented
						 end
						 
					MUL:begin
						 case(MUL_STATE)
							default:
								begin
									acc_en = 1'b1;
									Q_shr_l = 1'b1;
								end
							MUL_INIT:
								begin
								acc_rst = 1'b1; 
								SC_rst = 1'b1;
								ovf_rst = 1'b1;
								Q_par_ser = 1'b1;  //load R1 to Q irrespective of the sign.
								Q_in_mux_sel = 2'b00;
								q_en = 1'b1;
								acc_en = 1'b1;
								end
								
							MUL_COMPR0: // take 2's complement of R0, load back to R0
								begin
									R0_in_mux_sel = 2'b01;
									alu_src_a_sel = 2'b10;
									alu_src_b_sel = 2'b00;
									r0_en = 1'b1;
									op_out = 3'b001;
									q_en = 1'b0;
									acc_en = 1'b0;
								end
								
							MUL_COMPR1: // take 2's complement of R1, load to R1 and Q. Loading R1 is just for sake of completeness and illustration.
								begin
									R1_in_mux_sel = 2'b01;
									alu_src_a_sel = 2'b10;
									alu_src_b_sel = 2'b01;
									r1_en = 1'b1;
									op_out = 3'b001;
									Q_par_ser = 1'b1;
									Q_in_mux_sel = 2'b01;
									q_en = 1'b1;
									acc_rst = 1'b1; 
								end
							MUL_ADD:
								begin
									alu_src_a_sel = 2'b00;
									alu_src_b_sel = 2'b10;
									op_out = 3'b000;
									acc_par_ser = 1'b1;
									Q_par_ser = 1'b1;
									Q_in_mux_sel = 2'b10;
									Q_shr_l = 1'b1;
									q_en = 1'b0; // to prevent changing Q during addition
									acc_en = 1'b1;
									SC_rst = 1'b0;
									ovf_rst = 1'b0;
									//ovf is automatically loaded to corresponding register.
									
									if(SC==0)
										begin
											R0_in_mux_sel = 2'b10;
											r0_en = 1'b1;
											R1_in_mux_sel = 2'b10;
											r1_en = 1'b1;		
										end
								end
								
							MUL_SHR:
								begin
									if(PREV_STATE == MUL_SHR)
										ovf_rst = 1'b1;
									else
										ovf_rst = 1'b0;
										
									acc_par_ser = 1'b0;
									acc_shr_l = 1'b1;
									Q_par_ser = 1'b0;
									Q_shr_l = 1'b1;
									SC_en = 1'b1;
									
									if(SC==0)
										begin
											R0_in_mux_sel = 2'b10;
											r0_en = 1'b1;
											R1_in_mux_sel = 2'b10;
											r1_en = 1'b1;			
										
										end
									
								end
								
							MUL_WRITE: //R1 <- ACC, R0 <-Q
								begin
									R0_in_mux_sel = 2'b10;
									r0_en = 1'b1;
									R1_in_mux_sel = 2'b10;
									r1_en = 1'b1;					
								end
								
//							END:
//								begin
//								end
								
						 
					endcase		
						 
					end
						 
					
					endcase		  
					
						  
			  end  //comp's end
	
	
	
		endcase //outer case
	
	end//always
		
	
endmodule
