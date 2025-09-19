// Testbench for 4-bit Adder Module

module tb_four_bit_adder;

    // Inputs
    reg [3:0] a;
    reg [3:0] b;
    reg cin;
    
    // Outputs
    wire [3:0] sum;
    wire cout;
    
    // Instantiate the Unit Under Test (UUT)
    four_bit_adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );
    
    // Test stimulus
    initial begin
        // Open dump file for waveform viewing
        $dumpfile("four_bit_adder.vcd");
        $dumpvars(0, tb_four_bit_adder);
        
        // Test case 1: 0 + 0 + 0
        a = 4'b0000;
        b = 4'b0000;
        cin = 1'b0;
        #10;
        $display("Test 1: a=%b, b=%b, cin=%b -> sum=%b, cout=%b", a, b, cin, sum, cout);
        
        // Test case 2: 1 + 0 + 0
        a = 4'b0001;
        b = 4'b0000;
        cin = 1'b0;
        #10;
        $display("Test 2: a=%b, b=%b, cin=%b -> sum=%b, cout=%b", a, b, cin, sum, cout);
        
        // Test case 3: 5 + 3 + 0
        a = 4'b0101;
        b = 4'b0011;
        cin = 1'b0;
        #10;
        $display("Test 3: a=%b, b=%b, cin=%b -> sum=%b, cout=%b", a, b, cin, sum, cout);
        
        // Test case 4: 15 + 1 + 0 (should cause carry out)
        a = 4'b1111;
        b = 4'b0001;
        cin = 1'b0;
        #10;
        $display("Test 4: a=%b, b=%b, cin=%b -> sum=%b, cout=%b", a, b, cin, sum, cout);
        
        // Test case 5: 7 + 8 + 1
        a = 4'b0111;
        b = 4'b1000;
        cin = 1'b1;
        #10;
        $display("Test 5: a=%b, b=%b, cin=%b -> sum=%b, cout=%b", a, b, cin, sum, cout);
        
        // Finish simulation
        #10;
        $finish;
    end
    
endmodule