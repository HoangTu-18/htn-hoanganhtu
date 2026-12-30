`timescale 1ns/1ps
module tb_cmp_sort4_ip;
    reg [15:0] x0, x1, x2, x3;
    wire [15:0] y0, y1, y2, y3;
    integer n, a, b, c, d, tests, errors;
    cmp_sort4_ip dut (
        .x0(x0), .x1(x1), .x2(x2), .x3(x3),
        .y0(y0), .y1(y1), .y2(y2), .y3(y3)
    );
    task check_case;
        input [15:0] a, b, c, d;
        reg [15:0] ref_data [0:3];
        reg [15:0] temp;
        integer i, j;
        begin
            x0=a; x1=b; x2=c; x3=d;
            ref_data[0]=a; ref_data[1]=b;
            ref_data[2]=c; ref_data[3]=d;
            for (i=0; i<3; i=i+1)
                for (j=i+1; j<4; j=j+1)
                    if (ref_data[i] > ref_data[j]) begin
                        temp=ref_data[i];
                        ref_data[i]=ref_data[j];
                        ref_data[j]=temp;
                    end
            #10;
            tests=tests+1;
            if ({y0,y1,y2,y3} !==
                {ref_data[0],ref_data[1],ref_data[2],ref_data[3]}) begin
                errors=errors+1;
                $display("FAIL in=%d,%d,%d,%d out=%d,%d,%d,%d",
                         a,b,c,d,y0,y1,y2,y3);
            end
        end
    endtask
    initial begin
        tests=0; errors=0;
        $dumpfile("cmp_sort4.vcd");
        $dumpvars(0,tb_cmp_sort4_ip);
        check_case(25,8,40,12);
        check_case(1,2,3,4);
        check_case(4,3,2,1);
        check_case(7,7,7,7);
        check_case(9,2,9,2);
        check_case(65535,0,32768,32767);
        for(n=0;n<16;n=n+1)
            check_case(n&1,(n>>1)&1,(n>>2)&1,(n>>3)&1);
        for(a=1;a<=4;a=a+1)
          for(b=1;b<=4;b=b+1)
            for(c=1;c<=4;c=c+1)
              for(d=1;d<=4;d=d+1)
                if(a!=b && a!=c && a!=d && b!=c && b!=d && c!=d)
                    check_case(a,b,c,d);
        for(a=0;a<8;a=a+1)
          for(b=0;b<8;b=b+1)
            for(c=0;c<8;c=c+1)
              for(d=0;d<8;d=d+1)
                check_case(a,b,c,d);
        for(n=0;n<1000;n=n+1)
            check_case($random,$random,$random,$random);
        if(errors==0) $display("PASS: %0d tests",tests);
        else $display("FAIL: %0d/%0d tests",errors,tests);
        $finish;
    end
endmodule
