module mux4x1 
(input a,b,c,d,
input [1:0]sel,
output reg Y );

    always @(*) begin 
        case(sel) 
        2'b00: Y = a;
        2'b01: Y = b;
        2'b10: Y = c;
        2'b11: Y = d;
        default: Y = 1'b0;
        endcase
    end
    
endmodule 

