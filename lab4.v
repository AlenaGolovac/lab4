module logic_formulas (
    input wire x1,
    input wire x2,
    input wire x3,
    output wire y1, // ????
    output wire y2  // ????
);

// -------- ???? --------
// f = ~x1 | x2 | x3

wire m1 = ~x1 & ~x2 & ~x3;
wire m2 = ~x1 & ~x2 &  x3;
wire m3 = ~x1 &  x2 & ~x3;
wire m4 = ~x1 &  x2 &  x3;
wire m5 =  x1 &  x2 &  x3;

assign y1 = m1 | m2 | m3 | m4 | m5;


// -------- ???? --------

wire d1 = ( x1 |  x2 |  x3);
wire d2 = (~x1 |  x2 |  x3);
wire d3 = (~x1 |  x2 | ~x3);

assign y2 = d1 & d2 & d3;

endmodule
