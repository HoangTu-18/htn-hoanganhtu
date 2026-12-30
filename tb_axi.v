`timescale 1ns/1ps
module tb_axi;
 reg clk=0,rstn=0,av=0,wv=0,br=0,rv=0,rr=0;
 reg [15:0] aw,ar;
 reg [31:0] wd;
 reg [3:0] st;
 wire aok,wok,rok,bv,v;
 wire [1:0] bresp,rresp;
 wire [31:0] rd;
 integer errors=0;
 always #10 clk=~clk;
 sort_axi dut(clk,rstn,aw,ar,3'b000,3'b000,av,wv,br,rv,rr,aok,wok,rok,wd,st,bresp,rresp,bv,v,rd);
 task addr;
 input [15:0] a;
 begin aw=a; av=1; @(posedge clk); while(!aok) @(posedge clk); @(negedge clk); av=0; end
 endtask
 task data;
 input [31:0] d;
 input [3:0] s;
 begin wd=d; st=s; wv=1; @(posedge clk); while(!wok) @(posedge clk); @(negedge clk); wv=0; end
 endtask
 task response;
 input [1:0] expected;
 begin
 while(!bv) @(negedge clk);
 repeat(2) begin @(negedge clk); if(!bv || bresp!==expected) errors=errors+1; end
 br=1; @(negedge clk); br=0;
 end
 endtask
 task check;
 input [15:0] a;
 input [31:0] expected;
 input [1:0] code;
 begin
 ar=a; rv=1; @(posedge clk); while(!rok) @(posedge clk); @(negedge clk); rv=0;
 while(!v) @(negedge clk);
 repeat(2) begin @(negedge clk); if(v!==1 || rd!==expected || rresp!==code) errors=errors+1; end
 rr=1; @(negedge clk); rr=0;
 end
 endtask
 initial begin #20000; $display("FAIL timeout"); $finish; end
 initial begin
 repeat(3) @(negedge clk); rstn=1;
 check(0,0,0); check(4,0,0);
 addr(0); data(32'h00080019,15); response(0);
 data(32'h000C0028,15); addr(4); response(0);
 check(8,32'h000C0008,0); check(12,32'h00280019,0);
 fork addr(0); data(32'hFFFFFFFF,1); join
 response(0); check(0,32'h000800FF,0);
 addr(8); data(0,15); response(2); check(16,0,2);
 check(12,32'h00FF0028,0);
 if(errors==0) $display("PASS AXI"); else $display("FAIL AXI errors=%d",errors);
 $finish;
 end
endmodule

