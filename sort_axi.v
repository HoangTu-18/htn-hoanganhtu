`timescale 1ns/1ps
module sort_axi(
 input wire s_axi_aclk, s_axi_aresetn,
 input wire [15:0] s_axi_awaddr,s_axi_araddr,
 input wire [2:0] s_axi_awprot,s_axi_arprot,
 input wire s_axi_awvalid,s_axi_wvalid,s_axi_bready,s_axi_arvalid,s_axi_rready,
 output wire s_axi_awready,s_axi_wready,s_axi_arready,
 input wire [31:0] s_axi_wdata,
 input wire [3:0] s_axi_wstrb,
 output reg [1:0] s_axi_bresp,s_axi_rresp,
 output reg s_axi_bvalid,s_axi_rvalid,
 output reg [31:0] s_axi_rdata);
 reg [31:0] ab,cd,wd;
 reg [15:0] wa;
 reg [3:0] st;
 reg have_a,have_w;
 wire [15:0] y0,y1,y2,y3;
 cmp_sort4_ip core(ab[15:0],ab[31:16],cd[15:0],cd[31:16],y0,y1,y2,y3);
 assign s_axi_awready=s_axi_aresetn && !have_a && !s_axi_bvalid;
 assign s_axi_wready=s_axi_aresetn && !have_w && !s_axi_bvalid;
 assign s_axi_arready=s_axi_aresetn && !s_axi_rvalid;
 integer i;
 always @(posedge s_axi_aclk) begin
 if(!s_axi_aresetn) begin
  ab<=0; cd<=0; have_a<=0; have_w<=0;
  s_axi_bvalid<=0; s_axi_rvalid<=0; s_axi_rdata<=0;
  s_axi_bresp<=0; s_axi_rresp<=0;
 end else begin
  if(s_axi_awvalid && s_axi_awready) begin wa<=s_axi_awaddr; have_a<=1; end
  if(s_axi_wvalid && s_axi_wready) begin wd<=s_axi_wdata; st<=s_axi_wstrb; have_w<=1; end
  if(s_axi_bready) s_axi_bvalid<=0;
  if(have_a && have_w) begin
   have_a<=0; have_w<=0; s_axi_bvalid<=1;
   s_axi_bresp<=(wa==0 || wa==4)?0:2;
   for(i=0;i<4;i=i+1) if(st[i]) begin
    if(wa==0) ab[i*8+:8]<=wd[i*8+:8];
    if(wa==4) cd[i*8+:8]<=wd[i*8+:8];
   end
  end
  if(s_axi_rready) s_axi_rvalid<=0;
  if(s_axi_arready && s_axi_arvalid) begin
   s_axi_rvalid<=1; s_axi_rresp<=0;
   case(s_axi_araddr)
    0:s_axi_rdata<=ab;
    4:s_axi_rdata<=cd;
    8:s_axi_rdata<={y1,y0};
    12:s_axi_rdata<={y3,y2};
    default:begin s_axi_rdata<=0; s_axi_rresp<=2; end
   endcase
  end
 end
 end
endmodule
