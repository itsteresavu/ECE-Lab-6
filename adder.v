module adder(
    input A,      // Declare your A/B inputs
    input B,
    output Y,     // Declare Y output
    output Carry  // Declare carry output
);

    // Enter logic equation here
    assign Y = A ^ B;
    assign Carry = A & B;

endmodule