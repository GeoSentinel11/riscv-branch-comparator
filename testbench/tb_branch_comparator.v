`timescale 1ns/1ps
module tb_branch_comparator;

reg[31:0] operand_a;
reg[31:0] operand_b;
reg[2:0] branch_funct3;
wire branch_taken;

integer pass_count;
integer fail_count;

branch_comparator uut(
.operand_a(operand_a),.operand_b(operand_b),
.branch_funct3(branch_funct3),.branch_taken(branch_taken)
);

task check_result;
input expected;
input[8*20-1:1] test_name;
begin
#10;
if(branch_taken===expected) begin
$display("Pass: %s",test_name);
pass_count=pass_count+1;
end
else begin
$display("Fail: %s| Expected=%b Actual=%b",test_name,expected
,branch_taken);
fail_count=fail_count+1;
end
end
endtask

initial begin
$dumpfile("waveforms/branch_comparator.vcd");
$dumpvars(0,tb_branch_comparator);

pass_count=0;
fail_count=0;

//Test 1: BEQ
operand_a= 32'd10;
operand_b=32'd10;
branch_funct3= 3'b000;
check_result(1'b1,"BEQ equal");

//Test 2: BNE
operand_a= 32'd10;
operand_b=32'd20;
branch_funct3=3'b001;
check_result(1'b1,"BNE unequal");

//Test 3: BLT signed
operand_a = 32'hFFFFFFFF;
operand_b= 32'd1;
branch_funct3= 3'b100;
check_result(1'b1,"BLT -1<1");

//Test 4: BGE signed
operand_a= 32'd5;
operand_b =32'd3;
branch_funct3=3'b101;
check_result(1'b1,"BGE 5>=3");

//Test 5: BLTU unsigned
operand_a=32'd1;
operand_b=32'hFFFFFFFF;
branch_funct3=3'b110;
check_result(1'b1,"BLTU 1<max");

//Test 6: BGEU unsigned
operand_a=32'hFFFFFFFF;
operand_b=32'd1;
branch_funct3=3'b111;
check_result(1'b1,"BGEU max >=1");

//Test 7: Invalid funct3
operand_a=32'd10;
operand_b=32'd10;
branch_funct3=3'b010;
check_result(1'b0,"Invalid funct3");


$display("--------------------------------");
$display("Total Passed: %0d", pass_count);
$display("Total Failed: %0d", fail_count);
$display("--------------------------------");

$finish;
end

endmodule
