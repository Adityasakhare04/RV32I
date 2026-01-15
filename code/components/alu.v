
// alu.v - ALU module

module alu #(parameter WIDTH = 32) (
    input       [WIDTH-1:0] a, b,       // operands
    input       [3:0] alu_ctrl,         // ALU control
    output reg  [WIDTH-1:0] alu_out,    // ALU output
    output      zero                    // zero flag
);

always @(a, b, alu_ctrl) begin
    case (alu_ctrl)
        4'b000:  alu_out <= a + b;       // ADD
        4'b001:  alu_out <= a + ~b + 1;  // SUB
        4'b010:  alu_out <= a & b;       // AND
        4'b011:  alu_out <= a | b;       // OR
        4'b111:  alu_out <= a ^ b;       // Xor
        4'b100:  alu_out <= a << b[4:0]; // sll
        4'b101:  begin                   // SLT
                     if (a[31] != b[31]) alu_out <= a[31] ? 1 : 0;
                     else alu_out <= a < b ? 1 : 0;
                 end
        4'b110:  alu_out <= a < b ? 1 : 0;  
        4'b1000: alu_out <= a >>> b[4:0]; //sra
        4'b1001: alu_out <= $signed (a) >>> b;      //srai
        4'b1010: alu_out <= a >>  b[4:0]; //srl
        default: alu_out = 0;
    endcase
end

assign zero = (alu_out == 0) ? 1'b1 : 1'b0;

endmodule

