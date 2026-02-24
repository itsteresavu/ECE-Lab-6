module light(
    input downstairs,   // Declare downstairs and upstairs input
    input upstairs,
    output stair_light  // Declare stair light output
);

    // Enter logic equation here
    assign stair_light = downstairs ^ upstairs;

endmodule