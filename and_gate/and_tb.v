module and_tb;
reg A;
reg B;
wire Y;
and_gate uut (.A(A), .B(B), .Y(Y));
initial begin
	//$display("time=%t A=%0b| B=%0b| Y=%b",$time,A,B,Y);
	$monitor("time=%t A=%0b| B=%0b| Y=%b",$time,A,B,Y);
	#10;
	A=1'b0;B=1'b0;#10;
	A=1'b0;B=1'b1;#10;
	A=1'b1;B=1'b0;#10;
	A=1'b1;B=1'b1;#10;
	$finish;
end
initial begin
	$dumpfile("and_dump.vcd");
	$dumpvars();
end
endmodule
