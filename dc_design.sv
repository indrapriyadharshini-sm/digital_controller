//design code 
`default_nettype none 
module digital_controller(input wire a, input wire b,input wire enable , input wire reset , output reg  expected_output);
  always @( * )
    if (reset ==0 && enable ==1 && a ==1'b1 && b==1'b1)
      expected_output = 1'b1;
   else 
    expected_output = 1'b0;
  endmodule 