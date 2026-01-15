
// alu_decoder.v - logic for ALU decoder

module alu_decoder (
    input            opb5,
    input [2:0]      funct3,
    input            funct7b5,
    input [1:0]      ALUOp,
    output reg [3:0] ALUControl
);

always @(*) begin
    case (ALUOp)
        2'b00: ALUControl = 4'b000;             // addition
        2'b01: ALUControl = 4'b001;             // subtraction
        // 2'b10: ALUControl = 3'b101;             //slti
        default:
            case (funct3) // R-type or I-type ALU
                3'b000: begin
                    // True for R-type subtract
                    if   (funct7b5 & opb5) ALUControl = 4'b001; //sub
                    else ALUControl = 4'b000; // add, addi
                end
                3'b001:  ALUControl = 4'b100; // sll
                3'b010:  ALUControl = 4'b101; // slt, slti
                3'b011:  ALUControl = 4'b110; // slt unsigned
                3'b100:  ALUControl = 4'b111; // xor
                3'b110:  ALUControl = 4'b011; // or, ori
                3'b111:  ALUControl = 4'b010; // and, andi
                3'b101: begin
                    if (funct7b5 & opb5) ALUControl = 4'b1000; //sra
                    if ((~opb5) & funct7b5) ALUControl = 4'b1001;//srai
                    else ALUControl = 4'b1010; //srl
                end   
                default: ALUControl = 4'bxxx; // ???
            endcase
    endcase
end

endmodule