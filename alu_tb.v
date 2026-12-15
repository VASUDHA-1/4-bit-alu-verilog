module alu_tb;

reg [3:0] A, B;
reg [2:0] opcode;
wire [3:0] result;

alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result)
);

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    A = 4'b0101;
    B = 4'b0011;

    opcode = 3'b000; #10;
    opcode = 3'b001; #10;
    opcode = 3'b010; #10;
    opcode = 3'b011; #10;
    opcode = 3'b100; #10;
    opcode = 3'b101; #10;
    opcode = 3'b110; #10;
    opcode = 3'b111; #10;

    $finish;
end

initial begin
    $monitor("Time=%0t A=%b B=%b Opcode=%b Result=%b",
             $time, A, B, opcode, result);
end

endmodule
