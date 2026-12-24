//testbench code 
module digital_controller_tb;
  reg a, b;
  reg enable , reset ;
  wire expected_output ;
  integer error; 
  parameter WIDTH =1;
  digital_controller dut(.a(a),.b(b),.enable(enable),
                         .reset(reset),
                         .expected_output(expected_output));
initial begin 
  $monitor("time=%0t a=%b b=%b reset=%b enable=%b", $time , a, b, reset, enable);  
  error=0;reset =0; enable =1;
  a=1'b1; b=1'b1;
  #10
  if(expected_output!==1) begin
    $display("test -failed ");
    error=error+1;
  end 
  a=1'bx; b=1'bx;
  #10
  if(expected_output!==0)begin 
    $display("test .failed ");
    error = error+1;
  end 
  if($bits(expected_output)!== WIDTH)begin
    $display("test _failed");
    error = error+1;
  end
    #100 $finish;
end
  initial begin 
    $dumpfile("digital_controller_tb.vcd");
    $dumpvars();
  end
endmodule 