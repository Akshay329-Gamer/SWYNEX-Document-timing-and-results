module controller_logic_tb;
reg clk,a,b,e,r;
wire out;
controller_logic x1(clk,a,b,e,out,r);
initial 
begin 
$dumpfile("wave.vcd");
$dumpvars(0,controller_logic_tb);
end
initial 
begin 
clk=1'b0;
end
always #3 clk=~clk;
initial 
begin
$display ("case_id | r e a b | exp obs | notes");
@(negedge clk);
r=0;e=0;a=0;b=0;
@(posedge clk);
#1;
$display ("T01	|%b %b %b %b    0   %b| normal inactive",r,e,a,b,out);

@(negedge clk);
r=0;e=0;a=0;b=1;
@(posedge clk);
#1;
$display ("T02	|%b %b %b %b    0   %b| normal inactive",r,e,a,b,out);

@(negedge clk);
r=0;e=0;a=1;b=0;
@(posedge clk);
#1;
$display ("T03	|%b %b %b %b    0   %b| normal inactive",r,e,a,b,out);

@(negedge clk);
r=0;e=0;a=1;b=1;
@(posedge clk);
#1;
$display ("T04	|%b %b %b %b    0   %b| normal inactive",r,e,a,b,out);

@(negedge clk);
r=0;e=1;a=0;b=0;
@(posedge clk);
#1;
$display ("T05	|%b %b %b %b    0   %b| normal active",r,e,a,b,out);

@(negedge clk);
r=0;e=1;a=0;b=1;
@(posedge clk);
#1;
$display ("T06	|%b %b %b %b    0   %b| normal active",r,e,a,b,out);

@(negedge clk);
r=0;e=1;a=1;b=0;
@(posedge clk);
#1;
$display ("T07	|%b %b %b %b    0   %b| normal active",r,e,a,b,out);

@(negedge clk);
r=0;e=1;a=1;b=1;
@(posedge clk);
#1;
$display ("T08	|%b %b %b %b    1   %b| normal active",r,e,a,b,out);

@(negedge clk);
r=1;e=0;a=0;b=0;
@(posedge clk);
#1;
$display ("T09	|%b %b %b %b    0   %b| reset",r,e,a,b,out);

@(negedge clk);
r=1;e=0;a=0;b=1;
@(posedge clk);
#1;
$display ("T10	|%b %b %b %b    0   %b| reset",r,e,a,b,out);

@(negedge clk);
r=1;e=0;a=1;b=0;
@(posedge clk);
#1; 
$display ("T11	|%b %b %b %b    0   %b| reset",r,e,a,b,out);

@(negedge clk);
r=1;e=0;a=1;b=1;
@(posedge clk);
#1;
$display ("T12	|%b %b %b %b    0   %b| reset",r,e,a,b,out);

@(negedge clk);
r=1;e=1;a=0;b=0;
@(posedge clk);
#1;
$display ("T13	|%b %b %b %b    0   %b| reset",r,e,a,b,out);

@(negedge clk);
r=1;e=1;a=0;b=1;
@(posedge clk);
#1;
$display ("T14	|%b %b %b %b    0   %b| reset",r,e,a,b,out);

@(negedge clk);
r=1;e=1;a=1;b=0;
@(posedge clk);
#1;
$display ("T15	|%b %b %b %b    0   %b| reset",r,e,a,b,out);

@(negedge clk);
r=1;e=1;a=1;b=1;
@(posedge clk);
#1;
$display ("T16	|%b %b %b %b   0   %b| reset",r,e,a,b,out);

@(negedge clk);
r=0;e=1;a=1;b=1'bx;
@(posedge clk);
#1;
$display ("T17	|%b %b %b %b   x   %b| Invalid or missing input",r,e,a,b,out);

$display ("T18_SYN	|0 1 2 1 ERR -| SYNTHETIC: Constraint violation (outside {0,1})");
$finish;
end
endmodule



