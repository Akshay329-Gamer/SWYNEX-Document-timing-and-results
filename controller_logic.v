module controller_logic(clk,a,b,e,out,r);
input wire clk,a,b,e,r;
output reg out;
always @(posedge clk)begin
if(r==1'b1)begin
out<=1'b0;
end
else if(r==1'b0)begin
out<=(~r)&e&a&b;
end
else begin
out<=1'bx;
end
end
endmodule
