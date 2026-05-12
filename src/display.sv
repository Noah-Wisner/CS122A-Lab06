module display (
    input  wire        CLK,
    output wire        LCD_CLK,
    output wire        LCD_DEN,
    output reg  [4:0]  LCD_R,
    output reg  [5:0]  LCD_G,
    output reg  [4:0]  LCD_B
);

localparam H_ACTIVE  = 480;
localparam H_TOTAL   = 525;
localparam BAR_WIDTH = H_ACTIVE / 3;
localparam V_ACTIVE  = 272;
localparam V_TOTAL   = 285;

reg [9:0] x = 0;
reg [8:0] y = 0;
reg [1:0] counter = 0;
reg       clk_div = 0;


always @(posedge CLK)
    clk_div <= ~clk_div;

assign LCD_CLK = clk_div;
assign LCD_DEN = (x < H_ACTIVE) && (y < V_ACTIVE);

// Pixel counter
always @(posedge LCD_CLK) begin
    if (x == H_TOTAL - 1) begin
        x <= 0;
        if (y == V_TOTAL - 1)
            y <= 0;
        else
            y <= y + 1;
    end else
        x <= x + 1;
end

// Color bars
always @() begin
    LCD_R = 0; LCD_G = 0; LCD_B = 0;
    if (LCD_DEN) begin
        if (x < BAR_WIDTH)
            LCD_R = 5'd31;
        else if (x < 2 BAR_WIDTH)
            LCD_G = 6'd63;
        else
            LCD_B = 5'd31;
    end
end

endmodule