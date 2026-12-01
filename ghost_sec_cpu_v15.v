// Proje: GHOST-SEC CPU v1.5 (Tam Teşekküllü Hayalet Güvenlik İşlemcisi)
module ghost_sec_cpu_v15 (
    input wire clk,               // Saat sinyali
    input wire reset,             // Sıfırlama
    input wire [7:0] instruction, // İşlemciye gelen 8-bitlik komut
    input wire [7:0] secret_key,  // Gizli donanım anahtarı
    output reg [7:0] cpu_out,     // İşlemcinin dışarı verdiği sonuç
    output wire active_path       // O an kullanılan hayalet yol (0 veya 1)
);

    // 1. İÇ HAFIZA (AKÜMÜLATÖR YAZMACI)
    reg [7:0] acc_reg;

    // 2. KAOS MOTORU (İşlemci çalışırken arka planda sürekli yol değiştirir)
    reg [7:0] chaos_reg;
    wire b7 = (chaos_reg >> 7) & 8'd1;
    wire b5 = (chaos_reg >> 5) & 8'd1;
    wire b4 = (chaos_reg >> 4) & 8'd1;
    wire b3 = (chaos_reg >> 3) & 8'd1;
    wire feedback = b7 ^ b5 ^ b4 ^ b3;
    assign active_path = chaos_reg & 8'd1;

    // 3. KOMUT ÇÖZÜCÜ (INSTRUCTION DECODER)
    wire [1:0] opcode  = (instruction >> 6) & 8'd3; // İlk 2 bit: Komut türü
    wire [7:0] operand = instruction & 8'b00111111; // Son 6 bit: Sayı (0-63 arası)

    // 4. PARALEL HAYALET ŞİFRELEME YOLLARI
    wire [7:0] ghost_path_A = (acc_reg ^ secret_key) + 8'd73;
    wire [7:0] ghost_path_B = (~acc_reg) ^ (~secret_key);

    // 5. ANA İŞLEMCİ DÖNGÜSÜ
    always @(posedge clk) begin
        if (reset) begin
            chaos_reg <= 8'b10110101;
            acc_reg   <= 8'd0;
            cpu_out   <= 8'd0;
        end else begin
            // Kaos motoru her saat vuruşunda ilerler
            chaos_reg <= (chaos_reg << 1) | {7'd0, feedback};

            // Komuta göre işlem yap
            case (opcode)
                2'b00: acc_reg <= operand;                                           // LOAD: Yükle
                2'b01: acc_reg <= acc_reg + operand;                                 // ADD: Topla
                2'b10: acc_reg <= (active_path == 1'b0) ? ghost_path_A : ghost_path_B; // GHOST-ENC: Hayalet Şifrele
                2'b11: cpu_out <= acc_reg;                                           // OUT: Sonucu Dışarı Ver
            endcase
        end
    end

endmodule
