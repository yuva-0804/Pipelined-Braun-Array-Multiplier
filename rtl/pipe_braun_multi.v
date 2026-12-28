`timescale 1ns / 1ps


module pipe_braun_multi #(parameter N = 4)(
    input [N-1:0]a,
    input [N-1:0]b,
    input clk,
    input reset,
    output [2*N-1:0]sum
    );
    
    reg pt[N-1:0][N-1:0];
    reg ptt[N-3:0][N-3:0][N-1:0];
    reg [N-2:0]c_h[N-2:0];
    reg [2*N-1:0]s_h[N-1:0];
    wire [N-2:0]c_temp;

    integer i,j;
    always @(*) begin 
        for (i=0;i<N;i=i+1) begin
            for (j=0;j<N;j=j+1) begin 
                pt[i][j] = a[i]&b[j]; 
            end
        end
    end
    
    assign c_temp[0] = s_h[N-2][N] & c_h[N-2][0];

    genvar g;
    generate
        for (g = 0; g < N-2; g = g+1) begin
            assign c_temp[g+1] =
                (s_h[N-2][N+g+1] & c_h[N-2][g+1]) |
                (s_h[N-2][N+g+1] & c_temp[g]) |
                (c_h[N-2][g+1] & c_temp[g]);
        end
    endgenerate

    integer k,l,m,n,o,q,r;
    integer x,y,z;
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Reset sum pipeline registers
        for (x = 0; x < N; x = x+1) begin
            s_h[x] <= 0;
        end

        // Reset carry pipeline registers
        for (x = 0; x < N-1; x = x+1) begin
            c_h[x] <= 0;
        end

        // Reset 3D partial product pipeline registers
        for (x = 0; x < N-2; x = x+1) begin
            for (y = 0; y < N-2; y = y+1) begin
                for (z = 0; z < N; z = z+1) begin
                    ptt[x][y][z] <= 1'b0;
                end
            end
        end
        end
        
        else begin
            s_h[0][0] <= pt[0][0];
            s_h[0][N] <= pt[1][N-1];
            
            //half adder stage
            
            for (k=0;k<N-1;k=k+1) begin
                s_h[0][k+1]<= pt[0][k+1] ^ pt[1][k];
                c_h[0][k] <= pt[0][k+1] & pt[1][k];
            end
            
            //full adder stages
            
            for (l=0;l<N-2;l=l+1) begin
                s_h[l+1] <= s_h[l];
                s_h[l+1][l+N+1] <= ptt[l][l][N-1];
                for (m=0;m<N-1;m=m+1) begin
                    s_h[l+1][l+m+2] <= ptt[l][l][m]^s_h[l][l+m+2]^c_h[l][m];
                    c_h[l+1][m] <= (ptt[l][l][m]&s_h[l][l+m+2]) | (ptt[l][l][m]&c_h[l][m]) | (s_h[l][l+m+2]&c_h[l][m]);
                end
            end
            
        //last row
            //first half adder
             
            s_h[N-1] <= s_h[N-2];
            s_h[N-1][N] <= s_h[N-2][N]^c_h[N-2][0];
            
            //full adders
            
            for (n=0;n<N-2;n=n+1) begin
                s_h[N-1][N+n+1] <=
                    s_h[N-2][N+n+1] ^ c_h[N-2][n+1] ^ c_temp[n];
            end
            
            s_h[N-1][2*N-1] <= c_temp[N-2];
            
            // shifting ptt
            
            for (o = 0; o < N-2; o = o+1) begin
                for (q = 0; q < N; q = q+1) begin
                    ptt[0][o][q] <= pt[o+2][q];
                end
            end
            
            for (o = 0; o < N-3; o = o+1) begin
                for (q = 0; q < N-2; q = q+1) begin
                    for (r = 0; r < N; r = r+1) begin
                        ptt[o+1][q][r] <= ptt[o][q][r];
                    end
                end
            end
        end
    end
    
    assign sum[2*N-1:0] = s_h[N-1][2*N-1:0];
endmodule
