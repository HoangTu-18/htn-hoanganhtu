`timescale 1ns/1ps
module compare_swap16 (
    input wire [15:0] a, b,
    output wire [15:0] lo, hi
);
    wire a_le_b;
    assign a_le_b = (a <= b);
    assign lo = a_le_b ? a : b;
    assign hi = a_le_b ? b : a;
endmodule

module cmp_sort4_ip (
    input wire [15:0] x0, x1, x2, x3,
    output wire [15:0] y0, y1, y2, y3
);
    wire [15:0] s0, s1, s2, s3;
    wire [15:0] t0, t1, t2, t3;
    compare_swap16 u0 (.a(x0), .b(x1), .lo(s0), .hi(s1));
    compare_swap16 u1 (.a(x2), .b(x3), .lo(s2), .hi(s3));
    compare_swap16 u2 (.a(s0), .b(s2), .lo(t0), .hi(t2));
    compare_swap16 u3 (.a(s1), .b(s3), .lo(t1), .hi(t3));
    assign y0 = t0;
    assign y3 = t3;
    compare_swap16 u4 (.a(t1), .b(t2), .lo(y1), .hi(y2));
endmodule
