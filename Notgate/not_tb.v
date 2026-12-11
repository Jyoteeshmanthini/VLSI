module not_tb;
reg A;
wire Y;
not_gate uut(.A(A), .Y(Y));
initial begin
	$display("time=%t A=%0b| Y=%b|",$time,A,Y);
	$monitor("time=%t A=%0b| Y=%b|",$time,A,Y);
	#10;
	A=1'b0;#10;
	A=1'b1;#10;
	$finish;
end
initial begin
	$dumpfile("not_dump.vcd");
	$dumpvars();
end
endmodule
