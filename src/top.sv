module top (
    input  wire CLK,

    output wire LCD_CLK,
    output wire LCD_DEN,
    output wire [4:0] LCD_R,
    output wire [5:0] LCD_G,
    output wire [4:0] LCD_B
);

    wire [7:0]  pixel_address;
    wire [15:0] pixel;

    // Display
    display display_inst (
        .CLK(CLK),

        .LCD_CLK(LCD_CLK),
        .LCD_DEN(LCD_DEN),
        .LCD_R(LCD_R),
        .LCD_G(LCD_G),
        .LCD_B(LCD_B),

        .pixel(pixel),
        .pixel_address(pixel_address)
    );

    // Sprite data
    dp_buffer sprite_mem (
        .clk(LCD_CLK),

        .raddr(pixel_address),
        .rdata(pixel)
    );

endmodule