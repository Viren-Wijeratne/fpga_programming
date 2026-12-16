module full_adder(
    input wire a,
    input wire b,
    input wire carry_in,
    output wire sum,
    output wire carry_out
);
    wire sum_ab;
    wire carry_ab;
    wire carry_extra;


half_adder first(
    .a     (a),
    .b     (b),
    .sum   (sum_ab),
    .carry (carry_ab)
);

half_adder second(
    .a     (sum_ab),
    .b     (carry_in),
    .sum   (sum),
    .carry (carry_extra)
);

assign carry_out = carry_ab | carry_extra;

endmodule

/*
                                    +------------+
carry_in--------------------------->|            |--sum---------------------------------->
                                    | half-adder |
                                +-->|            |--carry_extra--+
        +------------+          |   +------------+               |  +----+
    a-->|            |--sum_ab--+                                +->|    |
        | half-adder |                                              | OR |--carry_out---->
    b-->|            |--carry_ab----------------------------------->|    |
        +------------+                                              +----+
*/
