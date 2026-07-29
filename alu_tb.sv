// Code your tesbench here
// or browse Examples


module testbench;
   parameter width = 8;
   logic clk;
localparam ADD        = 4'd0;
localparam SUB        = 4'd1;
localparam AND_OP     = 4'd2;
localparam OR_OP      = 4'd3;
localparam XOR_OP     = 4'd4;
localparam SHIFTLEFT  = 4'd5;
localparam SHIFTRIGHT = 4'd6;
localparam COMPARE    = 4'd7;
  
  
// LOOP VARIABLE
  integer i;
  
      //inputs to DUT
  
  logic [width-1:0] a;
  logic [width-1:0] b;
  logic [3:0] opcode;
  
      //outputs from DUT
  
  logic [width-1:0] result;
  logic carry;
  logic zero;
  logic sign;
  logic overflow;
  
  ////////TASK CALCULATED_EXPECTED
  task automatic calculate_expected( 
    input logic [width-1 :0] ref_a,
    input logic [width-1 :0] ref_b,
    input logic [3 :0] ref_opcode
     );
    begin

    expected_result = 0;
    expected_carry = 0;
    expected_zero = 0;
    expected_sign = 0;
    expected_overflow = 0;
      case(ref_opcode)
        //?
        ADD : begin
          
          logic [width:0]temp;
           temp = ref_a+ref_b;
          expected_result = temp[width-1:0];
          expected_carry =temp[width];
          expected_overflow = (ref_a[width-1] == ref_b[width-1]) && (expected_result[width-1] != ref_a[width-1]);
        end
        
        SUB : begin
              expected_result = ref_a -ref_b;
              expected_carry = 1'b0;
              expected_overflow =(ref_a[width-1] != ref_b[width-1]) && (expected_result[width-1] != ref_a[width-1]);
        end
        AND_OP:
           begin
               expected_result = ref_a & ref_b;
           end
        OR_OP:
           begin
             expected_result = ref_a | ref_b;
             end 
        XOR_OP:
           begin
              expected_result = ref_a ^ ref_b;
            end
        SHIFTLEFT:
            begin
               expected_result = ref_b << 1;
             end
        SHIFTRIGHT:
                 begin
                   expected_result = ref_b >> 1;
                 end
        COMPARE:
                  begin
                    expected_result = (ref_a == ref_b);
                          end
        default:
                      begin
                          expected_result = 0;
                      end
      endcase
         expected_zero = (expected_result == 0);
      expected_sign = expected_result[width-1:0];
    end
    
    
  endtask
 
  /////////TASK RUNTEST
  task automatic run_test( 
    input logic [width-1:0] test_a,
    input logic [width-1:0] test_b,
    input logic [3:0] test_opcode
    
  );
    begin
       a= test_a;
       b = test_b;
      opcode = test_opcode;
      calculate_expected(test_a,test_b,test_opcode);
      
      #10 
      
      /////ASSERTIONS
      assert(result == expected_result)
        else
          $error("result mismatch");
      assert(carry == expected_carry)
else
    $error("Carry mismatch");
      assert(zero == expected_zero)
else
    $error("Zero flag mismatch");
      assert(sign == expected_sign)
else
    $error("Sign flag mismatch");
      assert(overflow == expected_overflow)
else
    $error("Overflow mismatch");
      
      
      if( result == expected_result &&  carry == expected_carry && zero == expected_zero && sign == expected_sign && overflow == expected_overflow)
        begin
          pass_count ++;
          $display("------------------------------------------");
$display("PASS");
$display("A = %0d  B = %0d  OPCODE = %0d",
          test_a,test_b,test_opcode);

$display("Result = %0d",result);

$display("------------------------------------------");
          
        end
      else begin
         fail_count++;
        $display("------------------------------------------");
$display("FAIL");

$display("Inputs");

$display("A = %0d  B = %0d  OPCODE = %0d",
          test_a,test_b,test_opcode);

$display("");

$display("Expected");

$display("Result=%0d Carry=%0b Zero=%0b Sign=%0b Overflow=%0b",
          expected_result,
          expected_carry,
          expected_zero,
          expected_sign,
          expected_overflow);

$display("");

$display("Actual");

$display("Result=%0d Carry=%0b Zero=%0b Sign=%0b Overflow=%0b",
          result,
          carry,
          zero,
          sign,
          overflow);

$display("------------------------------------------");
      end
    end
  endtask
  
  //////task runtest ends here
  
  

   
  
 
      
      //DUT INSTANTIATION
  
  alu #(.width(width)) dut( 
    .a(a),
    .b(b),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .zero(zero),
    .sign(sign),
    .overflow(overflow)) ;
  logic [width-1:0] expected_result;
  logic expected_carry;
  logic expected_zero;
  logic expected_sign;
  logic expected_overflow;
  
  integer pass_count =0;
  integer fail_count =0;
  
  
       
      // CLOCK  GENERATION
  always #5 clk = ~clk;
 initial begin

    clk = 0;

    $dumpfile("alu.vcd");
    $dumpvars(0,testbench);
  // few directed test
    run_test(8,3,ADD);
    run_test(20,5,SUB);
   run_test(12,5,AND_OP);
 
   
   //randomistaion 
   for(i=0 ; i<10000 ; i++)
      begin 
        run_test($urandom,$urandom,$urandom%8);
      end
   

    $display("PASS = %0d", pass_count);
    $display("FAIL = %0d", fail_count);

    $finish;
   
   
   
   
   

end

      // TESTCASES  
      // SELF CHECKINFG LOGIC
      // ASSERTIONS
endmodule