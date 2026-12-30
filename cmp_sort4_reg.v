`timescale 1ns/1ps
module cmp_sort4_reg (
    input wire clk, rst, valid_in,
    input wire [15:0] x0,x1,x2,x3,
    output reg valid_out,
    output reg [15:0] y0,y1,y2,y3
);
    reg [15:0] q0,q1,q2,q3;
    reg v_q;
    wire [15:0] z0,z1,z2,z3;
    cmp_sort4_ip core (
        .x0(q0),.x1(q1),.x2(q2),.x3(q3),
        .y0(z0),.y1(z1),.y2(z2),.y3(z3)
    );
    always @(posedge clk) begin
        if (rst) begin
            q0<=0; q1<=0; q2<=0; q3<=0;
            y0<=0; y1<=0; y2<=0; y3<=0;
            v_q<=0; valid_out<=0;
        end else begin
            v_q<=valid_in;
            valid_out<=v_q;
            if (valid_in) begin
                q0<=x0; q1<=x1; q2<=x2; q3<=x3;
            end
            if (v_q) begin
                y0<=z0; y1<=z1; y2<=z2; y3<=z3;
            end
        end
    end
endmodule
