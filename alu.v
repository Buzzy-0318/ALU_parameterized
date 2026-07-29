// Code your design here


module alu #(
       parameter width= 8 )( 
  input [width-1 :0] a,
  input [width-1 :0] b,
  input [3 :0] opcode,
  output reg [width-1 :0] result,
  output reg carry,
  output reg zero,
  output reg sign,
  output reg overflow);
 
 localparam ADD        = 4'd0;
localparam SUB        = 4'd1;
localparam AND     = 4'd2;
localparam OR     = 4'd3;
localparam XOR    = 4'd4;
localparam SHIFTLEFT  = 4'd5;
localparam SHIFTRIGHT = 4'd6;
localparam COMPARE    = 4'd7;
  
  reg [width :0]temp ;
  
  

  
   
  always @(*)
    begin
        carry =0;
        zero =0;
        sign =0;
        overflow =0;
      result = 0;
      
      case(opcode)
          ADD  : begin
                    temp = a + b;
                    result = temp[width-1 : 0];
                     carry = temp[width];
            overflow = (a[width-1] == b[width-1] && result[width-1]!= a[width-1]);
           end
          
          SUB  :  begin
                  result = a - b;
                  overflow = (a[width-1] != b[width-1] && result[width-1]!= a[width-1]);
                   carry = 1'b0;
               end
          
          AND  : 
                   result = a & b;
          
          OR   :
                  result = a | b;
          
          XOR  : 
                  result = a^b ;
           
          SHIFTLEFT : 
                  result = b <<1;
          
          SHIFTRIGHT : 
                  result = b >>1 ;
          
          COMPARE : 
                  result = (a==b);
          
          default:
                result = {width{1'b0}}; 
            
 
      endcase
      
      zero = (result == 0);
        
      sign = result[width-1];    
      
    end
 
endmodule
    
                                
                  
          
           
  
    
  