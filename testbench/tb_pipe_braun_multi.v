`timescale 1ns/1ps

module tb_pipe_braun_multi;
    parameter N = 4;

    reg clk = 0;
    reg reset = 1;
    reg [N-1:0] a = 0;
    reg [N-1:0] b = 0;
    wire [2*N-1:0] sum;

    integer t;
    integer err = 0;
    reg [2*N-1:0] e [0:4999];

    pipe_braun_multi #(N) dut (
        .a(a),
        .b(b),
        .clk(clk),
        .reset(reset),
        .sum(sum)
    );

    always #5 clk = ~clk;

    initial begin
        for (t = 0; t < 5000; t = t + 1) begin
            e[t] = 0;
        end
        
        @(negedge clk);
        reset = 0;

        for (t = 0; t < 4000; t = t + 1) begin
            a = $random;
            b = $random;
            if (t == 0) begin
                a = -1;
                b = -1;
            end
            e[t] = a * b;

            @(negedge clk);
            if (t >= N - 1 && sum !== e[t - N + 1]) begin
                err = err + 1;
            end
        end

        $display("N=%0d errors=%0d", N, err);
        $finish;
    end
endmodule
