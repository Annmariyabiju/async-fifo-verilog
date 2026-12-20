`timescale 1ns/1ps

module tb_async_fifo;
    localparam DATA_WIDTH = 8;
    localparam ADDR_WIDTH = 4;

    reg                   wr_clk, wr_rst_n, wr_en;
    reg  [DATA_WIDTH-1:0] wr_data;
    wire                  full;

    reg                   rd_clk, rd_rst_n, rd_en;
    wire [DATA_WIDTH-1:0] rd_data;
    wire                  empty;

    integer i;

    async_fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) dut (
        .wr_clk   (wr_clk),
        .wr_rst_n (wr_rst_n),
        .wr_en    (wr_en),
        .wr_data  (wr_data),
        .full     (full),
        .rd_clk   (rd_clk),
        .rd_rst_n (rd_rst_n),
        .rd_en    (rd_en),
        .rd_data  (rd_data),
        .empty    (empty)
    );

    initial wr_clk = 0;
    always #5 wr_clk = ~wr_clk;

    initial rd_clk = 0;
    always #14 rd_clk = ~rd_clk;

    initial begin
        $dumpfile("async_fifo.vcd");
        $dumpvars(0, tb_async_fifo);
    end

    initial begin
        wr_rst_n = 0; rd_rst_n = 0;
        wr_en = 0; rd_en = 0;
        wr_data = 0;

        #40;
        wr_rst_n = 1;
        rd_rst_n = 1;

        for (i = 0; i < 20; i = i + 1) begin
            @(posedge wr_clk);
            if (!full) begin
                wr_en   <= 1'b1;
                wr_data <= i + 8'hA0;
            end else begin
                wr_en   <= 1'b0;
            end
        end
        @(posedge wr_clk);
        wr_en <= 1'b0;

        #100;

        for (i = 0; i < 20; i = i + 1) begin
            @(posedge rd_clk);
            if (!empty) begin
                rd_en <= 1'b1;
            end else begin
                rd_en <= 1'b0;
            end
        end
        @(posedge rd_clk);
        rd_en <= 1'b0;

        #100;
        $finish;
    end
endmodule
