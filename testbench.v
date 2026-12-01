module cpu_v15_test;
    reg clk;
    reg reset;
    reg [7:0] instruction;
    reg [7:0] secret_key;
    wire [7:0] cpu_out;
    wire active_path;

    ghost_sec_cpu_v15 my_cpu (
        .clk(clk),
        .reset(reset),
        .instruction(instruction),
        .secret_key(secret_key),
        .cpu_out(cpu_out),
        .active_path(active_path)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        instruction = 8'd0;
        secret_key = 8'b11001010;

        @(negedge clk);
        reset = 0;
        $display("=== GHOST-SEC CPU v1.5 PROGRAM CALISIYOR ===");

        // 1. Komut: LOAD 20 (00_010100)
        instruction = 8'b00_010100;
        @(negedge clk);
        $display("Adim 1: LOAD 20 tamamlandi | Aktif Hayalet Yol: %b", active_path);

        // 2. Komut: ADD 15 (01_001111) -> Toplam 35 oldu
        instruction = 8'b01_001111;
        @(negedge clk);
        $display("Adim 2: ADD 15 tamamlandi  | Aktif Hayalet Yol: %b", active_path);

        // 3. Komut: GHOST-ENC (10_000000) -> 35 sayısını hayalet yoldan şifrele
        instruction = 8'b10_000000;
        @(negedge clk);
        $display("Adim 3: GHOST-ENC yapildi  | Secilen Yol: %b", active_path);

        // 4. Komut: OUT (11_000000) -> Sonucu dışarı ver
        instruction = 8'b11_000000;
        @(negedge clk);
        $display("Adim 4: OUT -> Islemci Ciktisi: %3d", cpu_out);

        $finish;
    end
endmodule
