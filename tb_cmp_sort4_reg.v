`timescale 1ns/1ps
module tb_cmp_sort4_reg;
    reg clk=0, rst=1, valid_in=0;
    reg [15:0] x0=0,x1=0,x2=0,x3=0;
    wire valid_out;
    wire [15:0] y0,y1,y2,y3;
    integer n,i,j,tests=0,errors=0,seen=0;
    reg pending=0;
    reg [15:0] exp_data [0:3];
    reg [15:0] next_data [0:3];
    reg [15:0] temp;
    always #5 clk=~clk;
    cmp_sort4_reg dut (
        .clk(clk),.rst(rst),.valid_in(valid_in),
        .x0(x0),.x1(x1),.x2(x2),.x3(x3),
        .valid_out(valid_out),
        .y0(y0),.y1(y1),.y2(y2),.y3(y3)
    );
    initial begin
        repeat(2) @(negedge clk);
        rst=0;
        for(n=0;n<203;n=n+1) begin
            // Reset during traffic checks pipeline flushing.
            rst=(n==100);
            valid_in=(n<200 && n%5!=2);
            x0=$random; x1=$random;
            x2=$random; x3=$random;
            next_data[0]=x0; next_data[1]=x1;
            next_data[2]=x2; next_data[3]=x3;
            for(i=0;i<3;i=i+1)
              for(j=i+1;j<4;j=j+1)
                if(next_data[i]>next_data[j]) begin
                    temp=next_data[i];
                    next_data[i]=next_data[j];
                    next_data[j]=temp;
                end
            @(posedge clk); #1;
            tests=tests+1;
            if(rst) begin
                if(valid_out!==0 || {y0,y1,y2,y3}!==64'd0)
                    errors=errors+1;
                pending=0;
            end else begin
                if(valid_out!==pending) errors=errors+1;
                if(pending) begin
                    seen=seen+1;
                    if({y0,y1,y2,y3} !==
                       {exp_data[0],exp_data[1],exp_data[2],exp_data[3]})
                        errors=errors+1;
                end
                pending=valid_in;
                for(i=0;i<4;i=i+1) exp_data[i]=next_data[i];
            end
            @(negedge clk);
        end
        if(errors==0)
            $display("PASS_REG: %0d cycles, %0d valid outputs",tests,seen);
        else $display("FAIL_REG: %0d errors",errors);
        $finish;
    end
endmodule
