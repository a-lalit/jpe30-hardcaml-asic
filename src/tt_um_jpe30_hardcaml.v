/* verilator lint_off DECLFILENAME */
/* verilator lint_off UNUSEDSIGNAL */
/* verilator lint_off COMBDLY */
module jpe_crc (
    seed,
    poly,
    crc_width,
    crc_width_ext,
    crc_msb_first,
    stuff_len,
    rst_n,
    clk,
    bit_in,
    stuff_step,
    stuff_clr,
    stuff_en,
    stuff_mode_ext,
    crc_step,
    crc_init,
    crc_val,
    stuff_hit,
    stuff_bit
);

    input [31:0] seed;
    input [31:0] poly;
    input [1:0] crc_width;
    input [5:0] crc_width_ext;
    input crc_msb_first;
    input [2:0] stuff_len;
    input rst_n;
    input clk;
    input bit_in;
    input stuff_step;
    input stuff_clr;
    input stuff_en;
    input [1:0] stuff_mode_ext;
    input crc_step;
    input crc_init;
    output [31:0] crc_val;
    output stuff_hit;
    output stuff_bit;

    /* signal declarations */
    wire _50;
    wire [1:0] _43 = 2'b10;
    wire _44;
    wire _51;
    wire [31:0] _110 = 32'b00000000000000000000000000000000;
    wire [31:0] _109 = 32'b11111111111111111111111111111111;
    wire [31:0] _4;
    wire [31:0] _211;
    wire [31:0] _206;
    wire [31:0] _207;
    wire [30:0] _203;
    wire [31:0] _204;
    wire [31:0] _205;
    wire _200;
    wire _199;
    wire _198;
    wire _197;
    wire _196;
    wire _195;
    wire _194;
    wire _193;
    wire _192;
    wire _191;
    wire _190;
    wire _189;
    wire _188;
    wire _187;
    wire _186;
    wire _185;
    wire _184;
    wire _183;
    wire _182;
    wire _181;
    wire _180;
    wire _179;
    wire _178;
    wire _177;
    wire _176;
    wire _175;
    wire _174;
    wire _173;
    wire _172;
    wire _171;
    wire _170;
    wire _169;
    reg _201;
    wire _202;
    wire [31:0] _208;
    wire [31:0] _6;
    wire [31:0] _165;
    wire [31:0] _166;
    wire [31:0] _167;
    wire [30:0] _163;
    wire gnd = 1'b0;
    wire [31:0] _164;
    wire [31:0] _158 = 32'b11111111111111111111111111111111;
    wire [31:0] _157 = 32'b01111111111111111111111111111111;
    wire [31:0] _156 = 32'b00111111111111111111111111111111;
    wire [31:0] _155 = 32'b00011111111111111111111111111111;
    wire [31:0] _154 = 32'b00001111111111111111111111111111;
    wire [31:0] _153 = 32'b00000111111111111111111111111111;
    wire [31:0] _152 = 32'b00000011111111111111111111111111;
    wire [31:0] _151 = 32'b00000001111111111111111111111111;
    wire [31:0] _150 = 32'b00000000111111111111111111111111;
    wire [31:0] _149 = 32'b00000000011111111111111111111111;
    wire [31:0] _148 = 32'b00000000001111111111111111111111;
    wire [31:0] _147 = 32'b00000000000111111111111111111111;
    wire [31:0] _146 = 32'b00000000000011111111111111111111;
    wire [31:0] _145 = 32'b00000000000001111111111111111111;
    wire [31:0] _144 = 32'b00000000000000111111111111111111;
    wire [31:0] _143 = 32'b00000000000000011111111111111111;
    wire [31:0] _142 = 32'b00000000000000001111111111111111;
    wire [31:0] _141 = 32'b00000000000000000111111111111111;
    wire [31:0] _140 = 32'b00000000000000000011111111111111;
    wire [31:0] _139 = 32'b00000000000000000001111111111111;
    wire [31:0] _138 = 32'b00000000000000000000111111111111;
    wire [31:0] _137 = 32'b00000000000000000000011111111111;
    wire [31:0] _136 = 32'b00000000000000000000001111111111;
    wire [31:0] _135 = 32'b00000000000000000000000111111111;
    wire [31:0] _134 = 32'b00000000000000000000000011111111;
    wire [31:0] _133 = 32'b00000000000000000000000001111111;
    wire [31:0] _132 = 32'b00000000000000000000000000111111;
    wire [31:0] _131 = 32'b00000000000000000000000000011111;
    wire [31:0] _130 = 32'b00000000000000000000000000001111;
    wire [31:0] _129 = 32'b00000000000000000000000000000111;
    wire [31:0] _128 = 32'b00000000000000000000000000000011;
    wire [31:0] _127 = 32'b00000000000000000000000000000001;
    wire [5:0] _124 = 6'b000001;
    wire [5:0] _122 = 6'b100000;
    wire [5:0] _118 = 6'b100000;
    wire [5:0] _117 = 6'b000101;
    wire [5:0] _116 = 6'b010000;
    wire [5:0] _115 = 6'b100000;
    wire [1:0] _8;
    reg [5:0] _119;
    wire [5:0] _113 = 6'b000000;
    wire [5:0] _10;
    wire _114;
    wire [5:0] _120;
    wire [5:0] _112 = 6'b100000;
    wire _121;
    wire [5:0] _123;
    wire [5:0] _125;
    wire [4:0] _126;
    reg [31:0] _159;
    wire [31:0] _160;
    wire _161;
    wire _162;
    wire [31:0] _168;
    wire _12;
    wire [31:0] _209;
    wire [2:0] _64 = 3'b110;
    wire [2:0] _62 = 3'b101;
    wire [2:0] _60 = 3'b000;
    wire [2:0] _14;
    wire _61;
    wire [2:0] _63;
    wire [1:0] _58 = 2'b00;
    wire _59;
    wire [2:0] _65;
    wire [2:0] _56 = 3'b000;
    wire [2:0] _55 = 3'b000;
    wire [2:0] _105 = 3'b000;
    wire [2:0] _101 = 3'b001;
    wire [2:0] _100 = 3'b000;
    wire [2:0] _102;
    wire [2:0] _97 = 3'b001;
    wire [2:0] _94 = 3'b001;
    wire [2:0] _95;
    wire [2:0] _93 = 3'b001;
    wire vdd = 1'b1;
    wire _47 = 1'b0;
    wire _46 = 1'b0;
    wire _16;
    wire _18;
    wire _87 = 1'b0;
    wire _83;
    wire _82 = 1'b0;
    wire [1:0] _80 = 2'b10;
    wire _81;
    wire _84;
    wire _77;
    wire _78;
    wire _72 = 1'b1;
    wire _71 = 1'b0;
    wire _73;
    wire _79;
    wire _85;
    wire _86;
    wire _88;
    wire _19;
    reg _49;
    wire _76;
    wire [2:0] _96;
    wire [2:0] _74 = 3'b000;
    wire _75;
    wire [2:0] _98;
    wire [2:0] _90 = 3'b001;
    wire [2:0] _91;
    wire [2:0] _89 = 3'b000;
    wire _21;
    wire [2:0] _92;
    wire [1:0] _69 = 2'b10;
    wire _70;
    wire [2:0] _99;
    wire [2:0] _103;
    wire _23;
    wire [2:0] _104;
    wire _25;
    wire _68;
    wire [2:0] _106;
    wire [2:0] _26;
    reg [2:0] _57;
    wire _66;
    wire [1:0] _52 = 2'b00;
    wire [1:0] _40 = 2'b01;
    wire [1:0] _39 = 2'b00;
    wire _28;
    wire [1:0] _41;
    wire [1:0] _37 = 2'b00;
    wire [1:0] _30;
    wire _38;
    wire [1:0] _42;
    wire _53;
    wire _54;
    wire _67;
    wire _107;
    wire _32;
    wire _108;
    wire [31:0] _210;
    wire _34;
    wire [31:0] _212;
    wire [31:0] _35;
    reg [31:0] _111;

    /* logic */
    assign _50 = ~ _49;
    assign _44 = _42 == _43;
    assign _51 = _44 ? _50 : gnd;
    assign _4 = seed;
    assign _211 = _4 & _159;
    assign _206 = _205 ^ _165;
    assign _207 = _206 & _159;
    assign _203 = _160[30:0];
    assign _204 = { _203, gnd };
    assign _205 = _204 & _159;
    assign _200 = _160[31:31];
    assign _199 = _160[30:30];
    assign _198 = _160[29:29];
    assign _197 = _160[28:28];
    assign _196 = _160[27:27];
    assign _195 = _160[26:26];
    assign _194 = _160[25:25];
    assign _193 = _160[24:24];
    assign _192 = _160[23:23];
    assign _191 = _160[22:22];
    assign _190 = _160[21:21];
    assign _189 = _160[20:20];
    assign _188 = _160[19:19];
    assign _187 = _160[18:18];
    assign _186 = _160[17:17];
    assign _185 = _160[16:16];
    assign _184 = _160[15:15];
    assign _183 = _160[14:14];
    assign _182 = _160[13:13];
    assign _181 = _160[12:12];
    assign _180 = _160[11:11];
    assign _179 = _160[10:10];
    assign _178 = _160[9:9];
    assign _177 = _160[8:8];
    assign _176 = _160[7:7];
    assign _175 = _160[6:6];
    assign _174 = _160[5:5];
    assign _173 = _160[4:4];
    assign _172 = _160[3:3];
    assign _171 = _160[2:2];
    assign _170 = _160[1:1];
    assign _169 = _160[0:0];
    always @* begin
        case (_126)
        0: _201 <= _169;
        1: _201 <= _170;
        2: _201 <= _171;
        3: _201 <= _172;
        4: _201 <= _173;
        5: _201 <= _174;
        6: _201 <= _175;
        7: _201 <= _176;
        8: _201 <= _177;
        9: _201 <= _178;
        10: _201 <= _179;
        11: _201 <= _180;
        12: _201 <= _181;
        13: _201 <= _182;
        14: _201 <= _183;
        15: _201 <= _184;
        16: _201 <= _185;
        17: _201 <= _186;
        18: _201 <= _187;
        19: _201 <= _188;
        20: _201 <= _189;
        21: _201 <= _190;
        22: _201 <= _191;
        23: _201 <= _192;
        24: _201 <= _193;
        25: _201 <= _194;
        26: _201 <= _195;
        27: _201 <= _196;
        28: _201 <= _197;
        29: _201 <= _198;
        30: _201 <= _199;
        default: _201 <= _200;
        endcase
    end
    assign _202 = _201 ^ _21;
    assign _208 = _202 ? _207 : _205;
    assign _6 = poly;
    assign _165 = _6 & _159;
    assign _166 = _164 ^ _165;
    assign _167 = _166 & _159;
    assign _163 = _160[31:1];
    assign _164 = { gnd, _163 };
    assign _8 = crc_width;
    always @* begin
        case (_8)
        0: _119 <= _115;
        1: _119 <= _116;
        2: _119 <= _117;
        default: _119 <= _118;
        endcase
    end
    assign _10 = crc_width_ext;
    assign _114 = _10 == _113;
    assign _120 = _114 ? _119 : _10;
    assign _121 = _112 < _120;
    assign _123 = _121 ? _122 : _120;
    assign _125 = _123 - _124;
    assign _126 = _125[4:0];
    always @* begin
        case (_126)
        0: _159 <= _127;
        1: _159 <= _128;
        2: _159 <= _129;
        3: _159 <= _130;
        4: _159 <= _131;
        5: _159 <= _132;
        6: _159 <= _133;
        7: _159 <= _134;
        8: _159 <= _135;
        9: _159 <= _136;
        10: _159 <= _137;
        11: _159 <= _138;
        12: _159 <= _139;
        13: _159 <= _140;
        14: _159 <= _141;
        15: _159 <= _142;
        16: _159 <= _143;
        17: _159 <= _144;
        18: _159 <= _145;
        19: _159 <= _146;
        20: _159 <= _147;
        21: _159 <= _148;
        22: _159 <= _149;
        23: _159 <= _150;
        24: _159 <= _151;
        25: _159 <= _152;
        26: _159 <= _153;
        27: _159 <= _154;
        28: _159 <= _155;
        29: _159 <= _156;
        30: _159 <= _157;
        default: _159 <= _158;
        endcase
    end
    assign _160 = _111 & _159;
    assign _161 = _160[0:0];
    assign _162 = _161 ^ _21;
    assign _168 = _162 ? _167 : _164;
    assign _12 = crc_msb_first;
    assign _209 = _12 ? _208 : _168;
    assign _14 = stuff_len;
    assign _61 = _14 == _60;
    assign _63 = _61 ? _62 : _14;
    assign _59 = _30 == _58;
    assign _65 = _59 ? _64 : _63;
    assign _102 = _81 ? _101 : _100;
    assign _95 = _57 + _94;
    assign _16 = rst_n;
    assign _18 = clk;
    assign _83 = ~ _49;
    assign _81 = _42 == _80;
    assign _84 = _81 ? _83 : _82;
    assign _77 = _76 ? _49 : _21;
    assign _78 = _75 ? _21 : _77;
    assign _73 = _21 ? _72 : _71;
    assign _79 = _70 ? _78 : _73;
    assign _85 = _67 ? _84 : _79;
    assign _86 = _23 ? _85 : _49;
    assign _88 = _68 ? _87 : _86;
    assign _19 = _88;
    always @(posedge _18 or negedge _16) begin
        if (_16 == 0)
            _49 <= _46;
        else
            _49 <= _19;
    end
    assign _76 = _21 == _49;
    assign _96 = _76 ? _95 : _93;
    assign _75 = _57 == _74;
    assign _98 = _75 ? _97 : _96;
    assign _91 = _57 + _90;
    assign _21 = bit_in;
    assign _92 = _21 ? _91 : _89;
    assign _70 = _42 == _69;
    assign _99 = _70 ? _98 : _92;
    assign _103 = _67 ? _102 : _99;
    assign _23 = stuff_step;
    assign _104 = _23 ? _103 : _57;
    assign _25 = stuff_clr;
    assign _68 = _25 | _34;
    assign _106 = _68 ? _105 : _104;
    assign _26 = _106;
    always @(posedge _18 or negedge _16) begin
        if (_16 == 0)
            _57 <= _55;
        else
            _57 <= _26;
    end
    assign _66 = _57 == _65;
    assign _28 = stuff_en;
    assign _41 = _28 ? _40 : _39;
    assign _30 = stuff_mode_ext;
    assign _38 = _30 == _37;
    assign _42 = _38 ? _41 : _30;
    assign _53 = _42 == _52;
    assign _54 = ~ _53;
    assign _67 = _54 & _66;
    assign _107 = ~ _67;
    assign _32 = crc_step;
    assign _108 = _32 & _107;
    assign _210 = _108 ? _209 : _111;
    assign _34 = crc_init;
    assign _212 = _34 ? _211 : _210;
    assign _35 = _212;
    always @(posedge _18 or negedge _16) begin
        if (_16 == 0)
            _111 <= _109;
        else
            _111 <= _35;
    end

    /* aliases */

    /* output assignments */
    assign crc_val = _111;
    assign stuff_hit = _67;
    assign stuff_bit = _51;

endmodule
module jpe_pee (
    clkdiv_inc,
    bus_collision,
    rx_hist_pair,
    tx_fifo_dout,
    mbox_in,
    crc_seed,
    crc_poly,
    crc_width_ext,
    lut_cfg,
    codec_ext,
    tx_fifo_empty,
    rx_fifo_full,
    se0_detect,
    rst_n,
    clk,
    pins_in,
    sram_dout,
    cfg_reg,
    soft_rst,
    run_en,
    sram_ren,
    sram_addr,
    sram_data_req,
    sram_data_we,
    sram_data_addr,
    sram_data_wdata,
    pins_out,
    pins_oe,
    tx_fifo_pop,
    rx_fifo_din,
    rx_fifo_push,
    mbox_out,
    irq_out,
    stack_ovf,
    pc_dbg
);

    input [15:0] clkdiv_inc;
    input bus_collision;
    input [1:0] rx_hist_pair;
    input [7:0] tx_fifo_dout;
    input [7:0] mbox_in;
    input [31:0] crc_seed;
    input [31:0] crc_poly;
    input [7:0] crc_width_ext;
    input [7:0] lut_cfg;
    input [7:0] codec_ext;
    input tx_fifo_empty;
    input rx_fifo_full;
    input se0_detect;
    input rst_n;
    input clk;
    input [7:0] pins_in;
    input [15:0] sram_dout;
    input [15:0] cfg_reg;
    input soft_rst;
    input run_en;
    output sram_ren;
    output [8:0] sram_addr;
    output sram_data_req;
    output sram_data_we;
    output [8:0] sram_data_addr;
    output [15:0] sram_data_wdata;
    output [5:0] pins_out;
    output [1:0] pins_oe;
    output tx_fifo_pop;
    output [7:0] rx_fifo_din;
    output rx_fifo_push;
    output [7:0] mbox_out;
    output irq_out;
    output stack_ovf;
    output [8:0] pc_dbg;

    /* signal declarations */
    wire _193 = 1'b0;
    wire _192 = 1'b0;
    wire _231 = 1'b0;
    wire _222 = 1'b1;
    wire _223;
    wire _224;
    wire _191;
    wire _225;
    wire _226;
    wire _227;
    wire _228;
    wire _229;
    wire _230;
    wire _232;
    wire _2;
    reg _194;
    wire _236 = 1'b0;
    wire _235 = 1'b0;
    wire _249 = 1'b0;
    wire _241;
    wire [2:0] _239 = 3'b100;
    wire _240;
    wire _242;
    wire _234;
    wire _243;
    wire _244;
    wire _245;
    wire _246;
    wire _247;
    wire _248;
    wire _250;
    wire _4;
    reg _237;
    wire [7:0] _254 = 8'b00000000;
    wire [7:0] _253 = 8'b00000000;
    wire [2:0] _258 = 3'b001;
    wire [2:0] _257;
    wire _259;
    wire [7:0] _263;
    wire [7:0] _264;
    wire _252;
    wire [7:0] _265;
    wire [7:0] _266;
    wire [7:0] _267;
    wire [7:0] _268;
    wire [7:0] _269;
    wire [7:0] _270;
    wire [7:0] _271;
    wire [7:0] _6;
    reg [7:0] _255;
    wire _293;
    wire [2:0] _290 = 3'b000;
    wire [2:0] _289;
    wire _291;
    wire _286;
    wire _287;
    wire [2:0] _283 = 3'b100;
    wire _284;
    wire _285;
    wire _288;
    wire _292;
    wire _294;
    wire _304;
    wire [2:0] _301 = 3'b000;
    wire [2:0] _300;
    wire _302;
    wire _298;
    wire [2:0] _295 = 3'b100;
    wire _296;
    wire _297;
    wire _299;
    wire _303;
    wire _305;
    wire [1:0] _507 = 2'b00;
    wire [1:0] _505 = 2'b11;
    wire _310 = 1'b0;
    wire _309 = 1'b0;
    wire _471 = 1'b0;
    wire _462 = 1'b1;
    wire _463;
    wire _460;
    wire [2:0] _328 = 3'b001;
    wire _329;
    wire _461;
    wire _327;
    wire _464;
    wire _321 = 1'b1;
    wire _322;
    wire _317;
    wire _318;
    wire _315;
    wire _319;
    wire _313;
    wire _323;
    wire _308;
    wire _324;
    wire _307;
    wire _465;
    wire _466;
    wire _467;
    wire _468;
    wire _469;
    wire _470;
    wire _472;
    wire _11;
    reg _311;
    wire _476 = 1'b0;
    wire _475 = 1'b0;
    wire _498 = 1'b0;
    wire _489 = 1'b1;
    wire _490;
    wire _488;
    wire _491;
    wire _484 = 1'b1;
    wire _485;
    wire _481;
    wire _480;
    wire _316;
    wire _482;
    wire [2:0] _314 = 3'b001;
    wire _479;
    wire _483;
    wire _478;
    wire _486;
    wire _474;
    wire _487;
    wire _473;
    wire _492;
    wire _493;
    wire _494;
    wire _495;
    wire _496;
    wire _497;
    wire _499;
    wire _12;
    reg _477;
    wire [1:0] _504;
    wire [1:0] _506;
    wire _500;
    wire [1:0] _508;
    wire [3:0] _726;
    wire [1:0] _725 = 2'b00;
    wire [5:0] _727;
    wire _512 = 1'b0;
    wire _511 = 1'b0;
    wire _538 = 1'b0;
    wire _529;
    wire _527;
    wire _525;
    wire _524;
    wire _526;
    wire _522;
    wire _528;
    wire _520;
    wire _530;
    wire _518;
    wire _531;
    wire _515;
    wire _514;
    wire _516;
    wire _510;
    wire _517;
    wire _509;
    wire _532;
    wire _533;
    wire _534;
    wire _535;
    wire _536;
    wire _537;
    wire _539;
    wire _14;
    reg _513;
    wire _546 = 1'b0;
    wire _545 = 1'b0;
    wire _582 = 1'b0;
    wire _574;
    wire _572;
    wire _570;
    wire _569;
    wire _571;
    wire _568;
    wire _573;
    wire _567;
    wire _575;
    wire _564;
    wire _563;
    wire _565;
    wire _560;
    wire _558;
    wire _556;
    wire _554;
    wire _557;
    wire _552;
    wire _559;
    wire [1:0] _549 = 2'b01;
    wire _550;
    wire _561;
    wire _562;
    wire _541;
    wire _566;
    wire _540;
    wire _576;
    wire _577;
    wire _578;
    wire _579;
    wire _580;
    wire _581;
    wire _583;
    wire _15;
    reg _547;
    wire _587 = 1'b0;
    wire _586 = 1'b0;
    wire _615 = 1'b0;
    wire _607;
    wire _605;
    wire _603;
    wire _602;
    wire _604;
    wire _601;
    wire _606;
    wire _600;
    wire _608;
    wire _597;
    wire _596;
    wire _598;
    wire _593;
    wire _591;
    wire _590;
    wire _592;
    wire [1:0] _551 = 2'b10;
    wire _589;
    wire _594;
    wire _595;
    wire _585;
    wire _599;
    wire _584;
    wire _609;
    wire _610;
    wire _611;
    wire _612;
    wire _613;
    wire _614;
    wire _616;
    wire _16;
    reg _588;
    wire _620 = 1'b0;
    wire _619 = 1'b0;
    wire _645 = 1'b0;
    wire _637;
    wire _635;
    wire _633;
    wire _632;
    wire _634;
    wire _631;
    wire _636;
    wire _630;
    wire _638;
    wire _627;
    wire _626;
    wire _628;
    wire _623;
    wire [1:0] _553 = 2'b11;
    wire _622;
    wire _624;
    wire [2:0] _542 = 3'b000;
    wire _543;
    wire _544;
    wire _625;
    wire _618;
    wire _629;
    wire _617;
    wire _639;
    wire _640;
    wire _641;
    wire _642;
    wire _643;
    wire _644;
    wire _646;
    wire _17;
    reg _621;
    wire _650 = 1'b0;
    wire _649 = 1'b0;
    wire _685 = 1'b0;
    wire _677;
    wire _675;
    wire _673;
    wire _671;
    wire _670;
    wire _672;
    wire _669;
    wire _674;
    wire _668;
    wire _676;
    wire _667;
    wire _678;
    wire _662 = 1'b0;
    wire _661;
    wire _663;
    wire _657;
    wire _664;
    wire _655;
    wire _654;
    wire _656;
    wire _652;
    wire _665;
    wire _648;
    wire _666;
    wire _647;
    wire _679;
    wire _680;
    wire _681;
    wire _682;
    wire _683;
    wire _684;
    wire _686;
    wire _18;
    reg _651;
    wire _690 = 1'b0;
    wire _689 = 1'b0;
    wire _722 = 1'b0;
    wire _330;
    wire _459;
    wire _713;
    wire _714;
    wire _711;
    wire _709;
    wire _707;
    wire [2:0] _523 = 3'b111;
    wire _706;
    wire _708;
    wire [2:0] _521 = 3'b110;
    wire _705;
    wire _710;
    wire [2:0] _519 = 3'b101;
    wire _704;
    wire _712;
    wire [2:0] _326 = 3'b000;
    wire _703;
    wire _715;
    wire _698 = 1'b0;
    wire _696;
    wire _697;
    wire [4:0] _659 = 5'b00000;
    wire [4:0] _658;
    wire _660;
    wire _699;
    wire _700;
    wire _694;
    wire [2:0] _653 = 3'b101;
    wire _693;
    wire _695;
    wire [2:0] _312 = 3'b000;
    wire _692;
    wire _701;
    wire _688;
    wire _702;
    wire _687;
    wire _716;
    wire _717;
    wire _718;
    wire _719;
    wire _720;
    wire _721;
    wire _723;
    wire _19;
    reg _691;
    wire [5:0] _724;
    wire _502;
    wire _320;
    wire _501;
    wire _503;
    wire [5:0] _728;
    wire [7:0] _729 = 8'b00000000;
    wire [15:0] _730;
    wire [6:0] _735 = 7'b0000000;
    wire [6:0] _734 = 7'b0000000;
    wire [6:0] _758 = 7'b0000000;
    wire [6:0] _754 = 7'b0000001;
    wire [6:0] _755;
    wire [6:0] _746 = 7'b0000001;
    wire [6:0] _747;
    wire [6:0] _748;
    wire [6:0] _749;
    wire [6:0] _740;
    wire [2:0] _738 = 3'b101;
    wire _739;
    wire [6:0] _741;
    wire _733;
    wire [6:0] _742;
    wire _731;
    wire [6:0] _750;
    wire [6:0] _751;
    wire [6:0] _752;
    wire [6:0] _753;
    wire [6:0] _756;
    wire [6:0] _757;
    wire [6:0] _759;
    wire [6:0] _22;
    reg [6:0] _736;
    wire [1:0] _760 = 2'b11;
    wire [8:0] _761;
    wire [2:0] _778 = 3'b110;
    wire [2:0] _777;
    wire _779;
    wire _775;
    wire [2:0] _772 = 3'b100;
    wire _773;
    wire _774;
    wire _776;
    wire _780;
    wire [2:0] _769 = 3'b110;
    wire [2:0] _768;
    wire _770;
    wire _765;
    wire _766;
    wire [2:0] _762 = 3'b100;
    wire _763;
    wire _764;
    wire _767;
    wire _771;
    wire _781;
    wire [8:0] _87 = 9'b000000000;
    wire [8:0] _86 = 9'b000000000;
    wire [8:0] _890 = 9'b000000000;
    wire [8:0] _886 = 9'b000000000;
    wire [8:0] _884 = 9'b000000001;
    wire [8:0] _885;
    wire [8:0] _881 = 9'b101111111;
    wire _882;
    wire _883;
    wire [8:0] _887;
    wire [8:0] _877 = 9'b000000000;
    wire [8:0] _875 = 9'b000000001;
    wire [8:0] _876;
    wire [8:0] _872 = 9'b101111111;
    wire _873;
    wire _874;
    wire [8:0] _878;
    wire [8:0] _866 = 9'b000000000;
    wire [8:0] _865;
    wire [8:0] _862 = 9'b110000000;
    wire [8:0] _861;
    wire _863;
    wire _864;
    wire [8:0] _867;
    wire [8:0] _868;
    wire [8:0] _869;
    wire [8:0] _858;
    wire _856;
    wire [8:0] _859;
    wire _851;
    wire [8:0] _852;
    wire [8:0] _848;
    wire [8:0] _853;
    wire [8:0] _788 = 9'b000000000;
    wire [8:0] _787 = 9'b000000000;
    wire [8:0] _812;
    wire [8:0] _813;
    wire [8:0] _814;
    wire [8:0] _784 = 9'b000000000;
    wire [8:0] _783 = 9'b000000000;
    wire [8:0] _790;
    wire [8:0] _791;
    wire [8:0] _792;
    wire _782;
    wire [8:0] _793;
    wire [8:0] _794;
    wire [8:0] _795;
    wire [8:0] _796;
    wire [8:0] _797;
    wire [8:0] _798;
    wire [8:0] _799;
    wire [8:0] _26;
    reg [8:0] _785;
    wire [8:0] _809;
    wire _805;
    wire [8:0] _810;
    wire _802;
    wire [8:0] _811;
    wire _800;
    wire [8:0] _815;
    wire [8:0] _816;
    wire [8:0] _817;
    wire [8:0] _818;
    wire [8:0] _819;
    wire [8:0] _820;
    wire [8:0] _821;
    wire [8:0] _27;
    reg [8:0] _789;
    wire [8:0] _845;
    wire _844;
    wire [8:0] _846;
    wire [8:0] _841 = 9'b000000000;
    wire [8:0] _839 = 9'b000000001;
    wire [8:0] _840;
    wire [8:0] _836 = 9'b101111111;
    wire _837;
    wire _838;
    wire [8:0] _842;
    wire _835;
    wire [8:0] _843;
    wire _825;
    wire [8:0] _847;
    wire _824;
    wire [8:0] _854;
    wire _823;
    wire [8:0] _860;
    wire _822;
    wire [8:0] _870;
    wire [8:0] _871;
    wire [8:0] _879;
    wire [8:0] _880;
    wire [8:0] _888;
    wire [8:0] _889;
    wire [8:0] _891;
    wire [8:0] _28;
    reg [8:0] _89;
    wire _1296;
    wire [2:0] _275 = 3'b000;
    wire [2:0] _104 = 3'b000;
    wire [2:0] _103 = 3'b000;
    wire [2:0] _1292 = 3'b000;
    wire [2:0] _1287 = 3'b001;
    wire [2:0] _1288;
    wire [2:0] _1283 = 3'b000;
    wire [2:0] _1281 = 3'b000;
    wire _1279;
    wire [1:0] _1278 = 2'b00;
    wire [2:0] _1280;
    wire [1:0] _1276;
    wire [2:0] _1277;
    wire [2:0] _555;
    wire [1:0] _548;
    reg [2:0] _1282;
    wire [2:0] _1274 = 3'b000;
    wire _1275;
    wire [2:0] _1284;
    wire [2:0] _1285;
    wire [2:0] _1286;
    wire [2:0] _1289;
    wire [2:0] _1290;
    wire [16:0] _95 = 17'b00000000000000000;
    wire [16:0] _94 = 17'b00000000000000000;
    wire [16:0] _1272 = 17'b00000000000000000;
    wire [16:0] _1264 = 17'b01000000000000000;
    wire [2:0] _1262 = 3'b001;
    wire _1263;
    wire [16:0] _1265;
    wire [16:0] _1260 = 17'b01000000000000000;
    wire [15:0] _31;
    wire [16:0] _1258;
    wire [15:0] _1256;
    wire [16:0] _1257;
    wire [16:0] _1259;
    wire _1252;
    wire _1251;
    wire _1253;
    wire _1249;
    wire _1248;
    wire _1250;
    wire _1254;
    wire _1247;
    wire _1255;
    wire [16:0] _1261;
    wire _1246;
    wire [16:0] _1266;
    wire [16:0] _1267;
    wire [16:0] _1268;
    wire [16:0] _1269;
    wire _101 = 1'b0;
    wire _100 = 1'b0;
    wire _1244 = 1'b0;
    wire _1241 = 1'b0;
    wire _1234 = 1'b1;
    wire _1233;
    wire _1235;
    wire _1236;
    wire _1232;
    wire _1237;
    wire _1238;
    wire _110 = 1'b0;
    wire _109 = 1'b0;
    wire _1230 = 1'b0;
    wire _1227 = 1'b1;
    wire _1224 = 1'b1;
    wire _1219 = 1'b0;
    wire _1220;
    wire _1221;
    wire _1216 = 1'b0;
    wire [2:0] _855 = 3'b100;
    wire _1215;
    wire _1217;
    wire _1211 = 1'b0;
    wire [2:0] _850 = 3'b110;
    wire _1210;
    wire _1212;
    wire _1208 = 1'b0;
    wire [2:0] _744 = 3'b110;
    wire [2:0] _743;
    wire _745;
    wire _1209;
    wire _1213;
    wire _1204 = 1'b0;
    wire [1:0] _806 = 2'b00;
    wire [1:0] _217 = 2'b00;
    wire [1:0] _216 = 2'b00;
    wire [1:0] _1182 = 2'b00;
    wire [1:0] _1171 = 2'b01;
    wire [1:0] _1172;
    wire _786;
    wire [1:0] _1173;
    wire [1:0] _219 = 2'b10;
    wire _220;
    wire _215;
    wire _221;
    wire [1:0] _1174;
    wire _33;
    wire [2:0] _212;
    reg _213;
    wire [7:0] _209 = 8'b00000000;
    wire _210;
    wire _211;
    wire [7:0] _207 = 8'b00000000;
    wire _208;
    wire [7:0] _201 = 8'b00000000;
    wire _202;
    wire _203;
    wire [7:0] _199 = 8'b00000000;
    wire [7:0] _197 = 8'b00000000;
    wire [7:0] _196 = 8'b00000000;
    wire [7:0] _1153 = 8'b00000001;
    wire [7:0] _1154;
    wire [7:0] _1149 = 8'b00000000;
    wire _1150;
    wire _1151;
    wire [2:0] _1147 = 3'b010;
    wire _1148;
    wire _1152;
    wire [7:0] _1155;
    wire [2:0] _1143 = 3'b010;
    wire _1144;
    wire [7:0] _1145;
    wire _917;
    wire _916;
    wire _915;
    wire _914;
    wire _913;
    wire _912;
    wire _911;
    wire _910;
    wire [7:0] _918;
    wire [7:0] _908 = 8'b00000001;
    wire [7:0] _909;
    wire [7:0] _906 = 8'b00000001;
    wire [7:0] _907;
    wire [7:0] _905;
    wire [7:0] _904;
    wire [7:0] _903;
    wire [7:0] _901 = 8'b00000000;
    wire [7:0] _900;
    wire [7:0] _261 = 8'b00000000;
    wire [7:0] _260 = 8'b00000000;
    wire [6:0] _963;
    wire [7:0] _964;
    wire [6:0] _961;
    wire [7:0] _962;
    wire [7:0] _965;
    wire [7:0] _957;
    wire [1:0] _35;
    wire [5:0] _954;
    wire [7:0] _955;
    wire [6:0] _950;
    wire _949;
    wire [7:0] _951;
    wire _947;
    wire [6:0] _946;
    wire [7:0] _948;
    wire [7:0] _952;
    wire [2:0] _942 = 3'b111;
    wire _943;
    wire [7:0] _944;
    wire [2:0] _940 = 3'b110;
    wire _941;
    wire [7:0] _945;
    wire [2:0] _938 = 3'b101;
    wire _939;
    wire [7:0] _953;
    wire [2:0] _936 = 3'b100;
    wire _937;
    wire [7:0] _956;
    wire [2:0] _934 = 3'b011;
    wire _935;
    wire [7:0] _958;
    wire [2:0] _932 = 3'b010;
    wire _933;
    wire [7:0] _959;
    wire [2:0] _930 = 3'b001;
    wire _931;
    wire [7:0] _960;
    wire [2:0] _928 = 3'b000;
    wire [2:0] _927;
    wire _929;
    wire [7:0] _966;
    wire _923;
    wire _922;
    wire _924;
    wire _925;
    wire _926;
    wire [7:0] _967;
    wire [2:0] _895 = 3'b010;
    wire _896;
    wire [7:0] _920;
    wire _894;
    wire [7:0] _921;
    wire _893;
    wire [7:0] _968;
    wire [7:0] _969;
    wire [7:0] _970;
    wire [7:0] _971;
    wire [7:0] _972;
    wire [7:0] _973;
    wire [7:0] _974;
    wire [7:0] _36;
    reg [7:0] _262;
    wire [7:0] _205 = 8'b00000000;
    wire [7:0] _204 = 8'b00000000;
    wire [7:0] _1118 = 8'b00000001;
    wire [7:0] _1119;
    wire [7:0] _1114 = 8'b00000000;
    wire _1115;
    wire _1116;
    wire [2:0] _1112 = 3'b100;
    wire _1113;
    wire _1117;
    wire [7:0] _1120;
    wire [7:0] _333 = 8'b00000000;
    wire [7:0] _332 = 8'b00000000;
    wire [7:0] _1089;
    wire [6:0] _1081;
    wire [7:0] _1082;
    wire gnd = 1'b0;
    wire [6:0] _1079;
    wire [7:0] _1080;
    wire [7:0] _1083;
    wire _1075;
    wire _1073;
    wire _1074;
    wire _1076;
    wire _833;
    wire _831;
    wire [2:0] _826 = 3'b011;
    wire _827;
    wire _828;
    wire _829;
    wire _830;
    wire _832;
    wire _834;
    wire _1077;
    wire _1078;
    wire [7:0] _1084;
    wire [7:0] _38;
    wire _1068;
    wire [7:0] _1069;
    wire [7:0] _40;
    wire [7:0] _1065;
    wire [7:0] _1063;
    wire [7:0] _1061;
    wire [31:0] _42;
    wire [31:0] _44;
    wire [2:0] _434;
    wire _433;
    wire [7:0] _46;
    wire [5:0] _432;
    wire [1:0] _431;
    wire [2:0] _428 = 3'b010;
    wire [2:0] _427;
    wire _429;
    wire _430;
    wire [1:0] _418 = 2'b11;
    wire [2:0] _419;
    reg _420;
    wire _421;
    wire _415 = 1'b0;
    wire _414 = 1'b0;
    wire _987 = 1'b0;
    wire _978;
    wire _979;
    wire _980;
    wire _975;
    wire _981;
    wire _982;
    wire _983;
    wire _984;
    wire _985;
    wire _986;
    wire _988;
    wire _47;
    reg _416;
    wire _417;
    wire _422;
    wire _411;
    wire _410;
    wire _409;
    wire _408;
    wire _407;
    wire _406;
    wire _405;
    wire _404;
    wire [1:0] _402 = 2'b10;
    wire [2:0] _403;
    reg _412;
    wire _413;
    wire _423;
    wire _399;
    wire _400;
    wire _395 = 1'b0;
    wire _394 = 1'b0;
    wire _1011 = 1'b0;
    wire _977;
    wire _1002;
    wire _1003;
    wire _1004;
    wire _998;
    wire _456;
    wire _455;
    wire _454;
    wire _453;
    wire _452;
    wire _451;
    wire _450;
    wire [7:0] _49;
    wire _449;
    wire [2:0] _448;
    reg _457;
    wire _445;
    wire _446;
    wire _443;
    wire _441;
    wire _439;
    wire _437;
    wire _438;
    wire _440;
    wire _442;
    wire _444;
    wire _447;
    wire _458;
    wire _999;
    wire _1000;
    wire _994;
    wire [2:0] _992 = 3'b011;
    wire _993;
    wire _995;
    wire _991;
    wire _996;
    wire _990;
    wire _1001;
    wire _989;
    wire _1005;
    wire _1006;
    wire _1007;
    wire _1008;
    wire _1009;
    wire _1010;
    wire _1012;
    wire _50;
    reg _396;
    wire _397;
    wire _398;
    wire _401;
    wire _424;
    wire _393;
    wire _392;
    wire _425;
    wire _336;
    wire _335;
    wire _331;
    wire _337;
    wire _426;
    wire _388;
    wire _386;
    wire _387;
    wire _389;
    wire _390;
    wire [1:0] _342 = 2'b00;
    wire [1:0] _341;
    wire _343;
    wire _344;
    wire _340;
    wire _345;
    wire _383;
    wire _381;
    wire _382;
    wire _384;
    wire _385;
    wire _391;
    wire _376;
    wire _374;
    wire _375;
    wire _377;
    wire _378;
    wire _372;
    wire [2:0] _369 = 3'b010;
    wire _370;
    wire _371;
    wire _373;
    wire _379;
    wire _365 = 1'b0;
    wire _364 = 1'b0;
    wire _1034 = 1'b0;
    wire _1025;
    wire _1026;
    wire _976;
    wire _1027;
    wire _1021;
    wire _1022;
    wire _997;
    wire _1023;
    wire _1018;
    wire [2:0] _1016 = 3'b100;
    wire [2:0] _737;
    wire _1017;
    wire _1019;
    wire [2:0] _732 = 3'b111;
    wire _1015;
    wire _1020;
    wire _1014;
    wire _1024;
    wire [2:0] _892 = 3'b010;
    wire _1013;
    wire _1028;
    wire _1029;
    wire _1030;
    wire _1031;
    wire _1032;
    wire _1033;
    wire _1035;
    wire _51;
    reg _366;
    wire _360;
    wire _339;
    wire [7:0] _53;
    wire _338;
    wire _361;
    wire _362;
    wire _358;
    wire _359;
    wire _363;
    wire _367;
    wire _356;
    wire [2:0] _353 = 3'b011;
    wire _354;
    wire _355;
    wire _357;
    wire _368;
    wire _380;
    wire [2:0] _350 = 3'b000;
    wire [2:0] _349;
    wire _351;
    wire [2:0] _346 = 3'b111;
    wire _347;
    wire _281;
    wire _272;
    wire _273;
    wire _274;
    wire _282;
    wire _348;
    wire _352;
    wire [33:0] _436;
    wire [31:0] _899;
    wire [7:0] _1059;
    wire [7:0] _1057 = 8'b00000000;
    wire [2:0] _1055 = 3'b111;
    wire _1056;
    wire [7:0] _1058;
    wire [2:0] _1053 = 3'b101;
    wire _1054;
    wire [7:0] _1060;
    wire [2:0] _1051 = 3'b100;
    wire _1052;
    wire [7:0] _1062;
    wire [2:0] _1049 = 3'b011;
    wire _1050;
    wire [7:0] _1064;
    wire [2:0] _1047 = 3'b010;
    wire _1048;
    wire [7:0] _1066;
    wire [2:0] _1045 = 3'b001;
    wire _1046;
    wire [7:0] _1067;
    wire [2:0] _1043 = 3'b000;
    wire [2:0] _849;
    wire _1044;
    wire [7:0] _1070;
    wire _256;
    wire [7:0] _1071;
    wire [2:0] _1039 = 3'b011;
    wire _1040;
    wire [7:0] _1041;
    wire _1038;
    wire [7:0] _1042;
    wire _1037;
    wire [7:0] _1072;
    wire _1036;
    wire [7:0] _1085;
    wire [7:0] _1086;
    wire [7:0] _1087;
    wire [7:0] _1088;
    wire [7:0] _1090;
    wire [7:0] _1091;
    wire [7:0] _1092;
    wire [7:0] _54;
    reg [7:0] _334;
    wire [2:0] _1108 = 3'b011;
    wire [2:0] _325;
    wire _1109;
    wire [7:0] _1110;
    wire [2:0] _1104 = 3'b001;
    wire _1105;
    wire [7:0] _1106;
    wire [4:0] _1100;
    wire [2:0] _1099 = 3'b000;
    wire [7:0] _1101;
    wire [2:0] _1097 = 3'b011;
    wire _1098;
    wire [7:0] _1102;
    wire _1096;
    wire [7:0] _1103;
    wire _1095;
    wire [7:0] _1107;
    wire _1094;
    wire [7:0] _1111;
    wire _1093;
    wire [7:0] _1121;
    wire [7:0] _1122;
    wire [7:0] _1123;
    wire [7:0] _1124;
    wire [7:0] _1125;
    wire [7:0] _1126;
    wire [7:0] _1127;
    wire [7:0] _55;
    reg [7:0] _206;
    wire [2:0] _898;
    reg [7:0] _902;
    wire [2:0] _897;
    reg [7:0] _919;
    wire [2:0] _1139 = 3'b000;
    wire _1140;
    wire [7:0] _1141;
    wire [4:0] _1135;
    wire [2:0] _1134 = 3'b000;
    wire [7:0] _1136;
    wire [2:0] _1132 = 3'b010;
    wire [2:0] _238;
    wire _1133;
    wire [7:0] _1137;
    wire [2:0] _233 = 3'b110;
    wire _1131;
    wire [7:0] _1138;
    wire _1130;
    wire [7:0] _1142;
    wire _1129;
    wire [7:0] _1146;
    wire _1128;
    wire [7:0] _1156;
    wire [7:0] _1157;
    wire [7:0] _1158;
    wire [7:0] _1159;
    wire [7:0] _1160;
    wire [7:0] _1161;
    wire [7:0] _1162;
    wire [7:0] _56;
    reg [7:0] _198;
    wire _200;
    wire [2:0] _195;
    reg _214;
    wire [1:0] _1175;
    wire [1:0] _1166 = 2'b01;
    wire [1:0] _1167;
    wire [1:0] _1168;
    wire _1165;
    wire [1:0] _1169;
    wire _1164;
    wire [1:0] _1170;
    wire _1163;
    wire [1:0] _1176;
    wire [1:0] _1177;
    wire [1:0] _1178;
    wire [1:0] _1179;
    wire [1:0] _1180;
    wire [1:0] _1181;
    wire [1:0] _1183;
    wire [1:0] _57;
    reg [1:0] _218;
    wire _807;
    wire _808;
    wire _1205;
    wire [2:0] _804 = 3'b100;
    wire [2:0] _803;
    wire _1203;
    wire _1206;
    wire [2:0] _801 = 3'b101;
    wire _1202;
    wire _1207;
    wire [2:0] _251 = 3'b100;
    wire _1201;
    wire _1214;
    wire [2:0] _306 = 3'b011;
    wire _1200;
    wire _1218;
    wire [2:0] _190 = 3'b000;
    wire _1199;
    wire _1222;
    wire _59;
    wire _61;
    wire _186;
    wire _187;
    wire [2:0] _183 = 3'b000;
    wire [2:0] _182;
    wire _184;
    wire _180;
    wire [2:0] _177 = 3'b100;
    wire _178;
    wire _179;
    wire _181;
    wire _185;
    wire _188;
    wire _63;
    wire _173;
    wire _169;
    wire _168;
    wire _167;
    wire _166;
    wire _165;
    wire _164;
    wire _163;
    wire [7:0] _160 = 8'b00000000;
    wire [7:0] _159 = 8'b00000000;
    wire [7:0] _1189 = 8'b00000000;
    wire [7:0] _1185;
    wire [7:0] _1186;
    wire [7:0] _1187;
    wire [7:0] _1184 = 8'b00000000;
    wire [7:0] _1188;
    wire [7:0] _1190;
    wire [7:0] _64;
    reg [7:0] _161;
    wire _162;
    reg _170;
    wire _157;
    wire _158;
    wire _171;
    wire _154;
    wire _153;
    wire _152;
    wire _151;
    wire _150;
    wire _149;
    wire _148;
    wire [7:0] _145 = 8'b00000000;
    wire [7:0] _144 = 8'b00000000;
    wire [7:0] _1196 = 8'b00000000;
    wire [7:0] _1192;
    wire [7:0] _1193;
    wire [7:0] _1194;
    wire [7:0] _1191 = 8'b00000000;
    wire [7:0] _1195;
    wire [7:0] _1197;
    wire [7:0] _65;
    reg [7:0] _146;
    wire _147;
    reg _155;
    wire _141;
    wire _140;
    wire _139;
    wire _138;
    wire _137;
    wire _136;
    wire _135;
    wire vdd = 1'b1;
    wire [7:0] _132 = 8'b00000000;
    wire [7:0] _131 = 8'b00000000;
    wire _67;
    wire _69;
    wire [7:0] _1198;
    wire [7:0] _70;
    reg [7:0] _133;
    wire _134;
    reg _142;
    wire _130;
    wire _143;
    wire _156;
    wire _172;
    wire _128;
    wire _126;
    wire _125;
    wire _124;
    wire _123;
    wire _122;
    wire _121;
    wire _120;
    wire [7:0] _72;
    wire _119;
    wire [2:0] _118;
    reg _127;
    wire _129;
    wire [1:0] _117;
    reg _174;
    wire _175;
    wire [2:0] _114 = 3'b001;
    wire [15:0] _74;
    wire [2:0] _113;
    wire _115;
    wire _116;
    wire _176;
    wire _189;
    wire _1223;
    wire _1225;
    wire _1226;
    wire _1228;
    wire _1229;
    wire _1231;
    wire _75;
    reg _111;
    wire _112;
    wire _1239;
    wire [2:0] _106 = 3'b000;
    wire _107;
    wire _108;
    wire _1240;
    wire _1242;
    wire _1243;
    wire _1245;
    wire _76;
    reg _102;
    wire [16:0] _1270;
    wire [16:0] _1271;
    wire [16:0] _1273;
    wire [16:0] _77;
    reg [16:0] _96;
    wire _97;
    wire _98;
    wire [15:0] _79;
    wire _93;
    wire _99;
    wire [2:0] _1291;
    wire _92;
    wire [2:0] _1293;
    wire [2:0] _80;
    reg [2:0] _105;
    wire _276;
    wire _277;
    wire _278;
    wire _279;
    wire _280;
    wire _1294;
    wire _82;
    wire _90;
    wire _84;
    wire _91;
    wire _1295;
    wire _1297;

    /* logic */
    assign _223 = _221 ? _222 : _194;
    assign _224 = _214 ? _223 : _194;
    assign _191 = _113 == _190;
    assign _225 = _191 ? _224 : _194;
    assign _226 = _189 ? _194 : _225;
    assign _227 = _112 ? _194 : _226;
    assign _228 = _108 ? _194 : _227;
    assign _229 = _102 ? _194 : _228;
    assign _230 = _99 ? _194 : _229;
    assign _232 = _92 ? _231 : _230;
    assign _2 = _232;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _194 <= _192;
        else
            _194 <= _2;
    end
    assign _241 = _74[2:2];
    assign _240 = _238 == _239;
    assign _242 = _240 ? _241 : _237;
    assign _234 = _113 == _233;
    assign _243 = _234 ? _242 : _237;
    assign _244 = _189 ? _237 : _243;
    assign _245 = _112 ? _237 : _244;
    assign _246 = _108 ? _237 : _245;
    assign _247 = _102 ? _237 : _246;
    assign _248 = _99 ? _237 : _247;
    assign _250 = _92 ? _249 : _248;
    assign _4 = _250;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _237 <= _235;
        else
            _237 <= _4;
    end
    assign _257 = _74[6:4];
    assign _259 = _257 == _258;
    assign _263 = _259 ? _262 : _255;
    assign _264 = _256 ? _255 : _263;
    assign _252 = _113 == _251;
    assign _265 = _252 ? _264 : _255;
    assign _266 = _189 ? _255 : _265;
    assign _267 = _112 ? _255 : _266;
    assign _268 = _108 ? _255 : _267;
    assign _269 = _102 ? _255 : _268;
    assign _270 = _99 ? _255 : _269;
    assign _271 = _92 ? _255 : _270;
    assign _6 = _271;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _255 <= _253;
        else
            _255 <= _6;
    end
    assign _293 = ~ _61;
    assign _289 = _74[6:4];
    assign _291 = _289 == _290;
    assign _286 = _74[9:9];
    assign _287 = ~ _286;
    assign _284 = _113 == _283;
    assign _285 = _282 & _284;
    assign _288 = _285 & _287;
    assign _292 = _288 & _291;
    assign _294 = _292 & _293;
    assign _304 = ~ _59;
    assign _300 = _74[6:4];
    assign _302 = _300 == _301;
    assign _298 = _74[9:9];
    assign _296 = _113 == _295;
    assign _297 = _282 & _296;
    assign _299 = _297 & _298;
    assign _303 = _299 & _302;
    assign _305 = _303 & _304;
    assign _463 = _320 ? _462 : _311;
    assign _460 = ~ _459;
    assign _329 = _325 == _328;
    assign _461 = _329 ? _460 : _311;
    assign _327 = _325 == _326;
    assign _464 = _327 ? _463 : _461;
    assign _322 = _320 ? _321 : _311;
    assign _317 = _74[2:2];
    assign _318 = _316 ? _311 : _317;
    assign _315 = _238 == _314;
    assign _319 = _315 ? _318 : _311;
    assign _313 = _238 == _312;
    assign _323 = _313 ? _322 : _319;
    assign _308 = _113 == _233;
    assign _324 = _308 ? _323 : _311;
    assign _307 = _113 == _306;
    assign _465 = _307 ? _464 : _324;
    assign _466 = _189 ? _311 : _465;
    assign _467 = _112 ? _311 : _466;
    assign _468 = _108 ? _311 : _467;
    assign _469 = _102 ? _311 : _468;
    assign _470 = _99 ? _311 : _469;
    assign _472 = _92 ? _471 : _470;
    assign _11 = _472;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _311 <= _309;
        else
            _311 <= _11;
    end
    assign _490 = _320 ? _489 : _477;
    assign _488 = _325 == _326;
    assign _491 = _488 ? _490 : _477;
    assign _485 = _320 ? _484 : _477;
    assign _481 = _74[3:3];
    assign _480 = _74[3:3];
    assign _316 = _74[4:4];
    assign _482 = _316 ? _481 : _480;
    assign _479 = _238 == _314;
    assign _483 = _479 ? _482 : _477;
    assign _478 = _238 == _312;
    assign _486 = _478 ? _485 : _483;
    assign _474 = _113 == _233;
    assign _487 = _474 ? _486 : _477;
    assign _473 = _113 == _306;
    assign _492 = _473 ? _491 : _487;
    assign _493 = _189 ? _477 : _492;
    assign _494 = _112 ? _477 : _493;
    assign _495 = _108 ? _477 : _494;
    assign _496 = _102 ? _477 : _495;
    assign _497 = _99 ? _477 : _496;
    assign _499 = _92 ? _498 : _497;
    assign _12 = _499;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _477 <= _475;
        else
            _477 <= _12;
    end
    assign _504 = { _477, _311 };
    assign _506 = _503 ? _505 : _504;
    assign _500 = ~ _91;
    assign _508 = _500 ? _507 : _506;
    assign _726 = _724[3:0];
    assign _727 = { _725, _726 };
    assign _529 = _334[0:0];
    assign _527 = _334[0:0];
    assign _525 = _334[0:0];
    assign _524 = _325 == _523;
    assign _526 = _524 ? _525 : _513;
    assign _522 = _325 == _521;
    assign _528 = _522 ? _527 : _526;
    assign _520 = _325 == _519;
    assign _530 = _520 ? _529 : _528;
    assign _518 = _325 == _326;
    assign _531 = _518 ? _459 : _530;
    assign _515 = _74[2:2];
    assign _514 = _238 == _312;
    assign _516 = _514 ? _515 : _513;
    assign _510 = _113 == _233;
    assign _517 = _510 ? _516 : _513;
    assign _509 = _113 == _306;
    assign _532 = _509 ? _531 : _517;
    assign _533 = _189 ? _513 : _532;
    assign _534 = _112 ? _513 : _533;
    assign _535 = _108 ? _513 : _534;
    assign _536 = _102 ? _513 : _535;
    assign _537 = _99 ? _513 : _536;
    assign _539 = _92 ? _538 : _537;
    assign _14 = _539;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _513 <= _511;
        else
            _513 <= _14;
    end
    assign _574 = _334[1:1];
    assign _572 = _334[1:1];
    assign _570 = _334[1:1];
    assign _569 = _325 == _523;
    assign _571 = _569 ? _570 : _562;
    assign _568 = _325 == _521;
    assign _573 = _568 ? _572 : _571;
    assign _567 = _325 == _519;
    assign _575 = _567 ? _574 : _573;
    assign _564 = _74[3:3];
    assign _563 = _238 == _312;
    assign _565 = _563 ? _564 : _562;
    assign _560 = _555[2:2];
    assign _558 = _555[1:1];
    assign _556 = _555[0:0];
    assign _554 = _548 == _553;
    assign _557 = _554 ? _556 : _547;
    assign _552 = _548 == _551;
    assign _559 = _552 ? _558 : _557;
    assign _550 = _548 == _549;
    assign _561 = _550 ? _560 : _559;
    assign _562 = _544 ? _561 : _547;
    assign _541 = _113 == _233;
    assign _566 = _541 ? _565 : _562;
    assign _540 = _113 == _306;
    assign _576 = _540 ? _575 : _566;
    assign _577 = _189 ? _547 : _576;
    assign _578 = _112 ? _547 : _577;
    assign _579 = _108 ? _547 : _578;
    assign _580 = _102 ? _547 : _579;
    assign _581 = _99 ? _547 : _580;
    assign _583 = _92 ? _582 : _581;
    assign _15 = _583;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _547 <= _545;
        else
            _547 <= _15;
    end
    assign _607 = _334[2:2];
    assign _605 = _334[2:2];
    assign _603 = _334[2:2];
    assign _602 = _325 == _523;
    assign _604 = _602 ? _603 : _595;
    assign _601 = _325 == _521;
    assign _606 = _601 ? _605 : _604;
    assign _600 = _325 == _519;
    assign _608 = _600 ? _607 : _606;
    assign _597 = _74[4:4];
    assign _596 = _238 == _312;
    assign _598 = _596 ? _597 : _595;
    assign _593 = _555[2:2];
    assign _591 = _555[1:1];
    assign _590 = _548 == _553;
    assign _592 = _590 ? _591 : _588;
    assign _589 = _548 == _551;
    assign _594 = _589 ? _593 : _592;
    assign _595 = _544 ? _594 : _588;
    assign _585 = _113 == _233;
    assign _599 = _585 ? _598 : _595;
    assign _584 = _113 == _306;
    assign _609 = _584 ? _608 : _599;
    assign _610 = _189 ? _588 : _609;
    assign _611 = _112 ? _588 : _610;
    assign _612 = _108 ? _588 : _611;
    assign _613 = _102 ? _588 : _612;
    assign _614 = _99 ? _588 : _613;
    assign _616 = _92 ? _615 : _614;
    assign _16 = _616;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _588 <= _586;
        else
            _588 <= _16;
    end
    assign _637 = _334[3:3];
    assign _635 = _334[3:3];
    assign _633 = _334[3:3];
    assign _632 = _325 == _523;
    assign _634 = _632 ? _633 : _625;
    assign _631 = _325 == _521;
    assign _636 = _631 ? _635 : _634;
    assign _630 = _325 == _519;
    assign _638 = _630 ? _637 : _636;
    assign _627 = _74[5:5];
    assign _626 = _238 == _312;
    assign _628 = _626 ? _627 : _625;
    assign _623 = _555[2:2];
    assign _622 = _548 == _553;
    assign _624 = _622 ? _623 : _621;
    assign _543 = _113 == _542;
    assign _544 = ~ _543;
    assign _625 = _544 ? _624 : _621;
    assign _618 = _113 == _233;
    assign _629 = _618 ? _628 : _625;
    assign _617 = _113 == _306;
    assign _639 = _617 ? _638 : _629;
    assign _640 = _189 ? _621 : _639;
    assign _641 = _112 ? _621 : _640;
    assign _642 = _108 ? _621 : _641;
    assign _643 = _102 ? _621 : _642;
    assign _644 = _99 ? _621 : _643;
    assign _646 = _92 ? _645 : _644;
    assign _17 = _646;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _621 <= _619;
        else
            _621 <= _17;
    end
    assign _677 = _320 ? _459 : _651;
    assign _675 = _334[4:4];
    assign _673 = _334[4:4];
    assign _671 = _334[4:4];
    assign _670 = _325 == _523;
    assign _672 = _670 ? _671 : _651;
    assign _669 = _325 == _521;
    assign _674 = _669 ? _673 : _672;
    assign _668 = _325 == _519;
    assign _676 = _668 ? _675 : _674;
    assign _667 = _325 == _326;
    assign _678 = _667 ? _677 : _676;
    assign _661 = _74[2:2];
    assign _663 = _660 ? _662 : _661;
    assign _657 = _74[6:6];
    assign _664 = _320 ? _663 : _657;
    assign _655 = _74[2:2];
    assign _654 = _238 == _653;
    assign _656 = _654 ? _655 : _651;
    assign _652 = _238 == _312;
    assign _665 = _652 ? _664 : _656;
    assign _648 = _113 == _233;
    assign _666 = _648 ? _665 : _651;
    assign _647 = _113 == _306;
    assign _679 = _647 ? _678 : _666;
    assign _680 = _189 ? _651 : _679;
    assign _681 = _112 ? _651 : _680;
    assign _682 = _108 ? _651 : _681;
    assign _683 = _102 ? _651 : _682;
    assign _684 = _99 ? _651 : _683;
    assign _686 = _92 ? _685 : _684;
    assign _18 = _686;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _651 <= _649;
        else
            _651 <= _18;
    end
    assign _330 = _74[0:0];
    assign _459 = _330 ? _458 : _337;
    assign _713 = ~ _459;
    assign _714 = _320 ? _713 : _691;
    assign _711 = _334[5:5];
    assign _709 = _334[5:5];
    assign _707 = _334[5:5];
    assign _706 = _325 == _523;
    assign _708 = _706 ? _707 : _691;
    assign _705 = _325 == _521;
    assign _710 = _705 ? _709 : _708;
    assign _704 = _325 == _519;
    assign _712 = _704 ? _711 : _710;
    assign _703 = _325 == _326;
    assign _715 = _703 ? _714 : _712;
    assign _696 = _74[2:2];
    assign _697 = ~ _696;
    assign _658 = _74[6:2];
    assign _660 = _658 == _659;
    assign _699 = _660 ? _698 : _697;
    assign _700 = _320 ? _699 : _691;
    assign _694 = _74[3:3];
    assign _693 = _238 == _653;
    assign _695 = _693 ? _694 : _691;
    assign _692 = _238 == _312;
    assign _701 = _692 ? _700 : _695;
    assign _688 = _113 == _233;
    assign _702 = _688 ? _701 : _691;
    assign _687 = _113 == _306;
    assign _716 = _687 ? _715 : _702;
    assign _717 = _189 ? _691 : _716;
    assign _718 = _112 ? _691 : _717;
    assign _719 = _108 ? _691 : _718;
    assign _720 = _102 ? _691 : _719;
    assign _721 = _99 ? _691 : _720;
    assign _723 = _92 ? _722 : _721;
    assign _19 = _723;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _691 <= _689;
        else
            _691 <= _19;
    end
    assign _724 = { _691, _651, _621, _588, _547, _513 };
    assign _502 = _79[10:10];
    assign _320 = _79[9:9];
    assign _501 = _91 & _320;
    assign _503 = _501 & _502;
    assign _728 = _503 ? _727 : _724;
    assign _730 = { _729, _262 };
    assign _755 = _736 + _754;
    assign _747 = _736 + _746;
    assign _748 = _745 ? _747 : _736;
    assign _749 = _256 ? _736 : _748;
    assign _740 = _74[6:0];
    assign _739 = _737 == _738;
    assign _741 = _739 ? _740 : _736;
    assign _733 = _113 == _732;
    assign _742 = _733 ? _741 : _736;
    assign _731 = _113 == _251;
    assign _750 = _731 ? _749 : _742;
    assign _751 = _189 ? _736 : _750;
    assign _752 = _112 ? _736 : _751;
    assign _753 = _108 ? _736 : _752;
    assign _756 = _102 ? _755 : _753;
    assign _757 = _99 ? _736 : _756;
    assign _759 = _92 ? _758 : _757;
    assign _22 = _759;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _736 <= _734;
        else
            _736 <= _22;
    end
    assign _761 = { _760, _736 };
    assign _777 = _74[6:4];
    assign _779 = _777 == _778;
    assign _775 = _74[9:9];
    assign _773 = _113 == _772;
    assign _774 = _282 & _773;
    assign _776 = _774 & _775;
    assign _780 = _776 & _779;
    assign _768 = _74[6:4];
    assign _770 = _768 == _769;
    assign _765 = _74[9:9];
    assign _766 = ~ _765;
    assign _763 = _113 == _762;
    assign _764 = _282 & _763;
    assign _767 = _764 & _766;
    assign _771 = _767 & _770;
    assign _781 = _771 | _780;
    assign _885 = _89 + _884;
    assign _882 = _89 < _881;
    assign _883 = ~ _882;
    assign _887 = _883 ? _886 : _885;
    assign _876 = _89 + _875;
    assign _873 = _89 < _872;
    assign _874 = ~ _873;
    assign _878 = _874 ? _877 : _876;
    assign _865 = _74[8:0];
    assign _861 = _74[8:0];
    assign _863 = _861 < _862;
    assign _864 = ~ _863;
    assign _867 = _864 ? _866 : _865;
    assign _868 = _221 ? _843 : _867;
    assign _869 = _214 ? _868 : _843;
    assign _858 = { gnd, _334 };
    assign _856 = _325 == _855;
    assign _859 = _856 ? _858 : _843;
    assign _851 = _849 == _850;
    assign _852 = _851 ? _89 : _843;
    assign _848 = _745 ? _89 : _843;
    assign _853 = _256 ? _852 : _848;
    assign _812 = _786 ? _89 : _789;
    assign _813 = _221 ? _789 : _812;
    assign _814 = _214 ? _813 : _789;
    assign _790 = _786 ? _789 : _785;
    assign _791 = _221 ? _785 : _790;
    assign _792 = _214 ? _791 : _785;
    assign _782 = _113 == _190;
    assign _793 = _782 ? _792 : _785;
    assign _794 = _189 ? _785 : _793;
    assign _795 = _112 ? _785 : _794;
    assign _796 = _108 ? _785 : _795;
    assign _797 = _102 ? _785 : _796;
    assign _798 = _99 ? _785 : _797;
    assign _799 = _92 ? _785 : _798;
    assign _26 = _799;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _785 <= _783;
        else
            _785 <= _26;
    end
    assign _809 = _808 ? _785 : _789;
    assign _805 = _803 == _804;
    assign _810 = _805 ? _809 : _789;
    assign _802 = _113 == _801;
    assign _811 = _802 ? _810 : _789;
    assign _800 = _113 == _190;
    assign _815 = _800 ? _814 : _811;
    assign _816 = _189 ? _789 : _815;
    assign _817 = _112 ? _789 : _816;
    assign _818 = _108 ? _789 : _817;
    assign _819 = _102 ? _789 : _818;
    assign _820 = _99 ? _789 : _819;
    assign _821 = _92 ? _789 : _820;
    assign _27 = _821;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _789 <= _787;
        else
            _789 <= _27;
    end
    assign _845 = _808 ? _789 : _843;
    assign _844 = _803 == _804;
    assign _846 = _844 ? _845 : _843;
    assign _840 = _89 + _839;
    assign _837 = _89 < _836;
    assign _838 = ~ _837;
    assign _842 = _838 ? _841 : _840;
    assign _835 = ~ _834;
    assign _843 = _835 ? _842 : _89;
    assign _825 = _113 == _801;
    assign _847 = _825 ? _846 : _843;
    assign _824 = _113 == _251;
    assign _854 = _824 ? _853 : _847;
    assign _823 = _113 == _306;
    assign _860 = _823 ? _859 : _854;
    assign _822 = _113 == _190;
    assign _870 = _822 ? _869 : _860;
    assign _871 = _189 ? _89 : _870;
    assign _879 = _112 ? _878 : _871;
    assign _880 = _108 ? _89 : _879;
    assign _888 = _102 ? _887 : _880;
    assign _889 = _99 ? _89 : _888;
    assign _891 = _92 ? _890 : _889;
    assign _28 = _891;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _89 <= _86;
        else
            _89 <= _28;
    end
    assign _1296 = ~ _834;
    assign _1288 = _105 - _1287;
    assign _1279 = _555[0:0];
    assign _1280 = { _1278, _1279 };
    assign _1276 = _555[1:0];
    assign _1277 = { gnd, _1276 };
    assign _555 = _74[12:10];
    assign _548 = _79[1:0];
    always @* begin
        case (_548)
        0: _1282 <= _555;
        1: _1282 <= _1277;
        2: _1282 <= _1280;
        default: _1282 <= _1281;
        endcase
    end
    assign _1275 = _113 == _1274;
    assign _1284 = _1275 ? _1283 : _1282;
    assign _1285 = _189 ? _105 : _1284;
    assign _1286 = _112 ? _105 : _1285;
    assign _1289 = _108 ? _1288 : _1286;
    assign _1290 = _102 ? _105 : _1289;
    assign _1263 = _737 == _1262;
    assign _1265 = _1263 ? _1264 : _1261;
    assign _31 = clkdiv_inc;
    assign _1258 = { gnd, _31 };
    assign _1256 = _96[15:0];
    assign _1257 = { gnd, _1256 };
    assign _1259 = _1257 + _1258;
    assign _1252 = _35[1:1];
    assign _1251 = _35[0:0];
    assign _1253 = _1251 ^ _1252;
    assign _1249 = _133[0:0];
    assign _1248 = _72[0:0];
    assign _1250 = _1248 ^ _1249;
    assign _1254 = _1250 | _1253;
    assign _1247 = _79[5:5];
    assign _1255 = _1247 & _1254;
    assign _1261 = _1255 ? _1260 : _1259;
    assign _1246 = _113 == _732;
    assign _1266 = _1246 ? _1265 : _1261;
    assign _1267 = _189 ? _1261 : _1266;
    assign _1268 = _112 ? _1261 : _1267;
    assign _1269 = _108 ? _1261 : _1268;
    assign _1233 = _849 == _850;
    assign _1235 = _1233 ? _1234 : _102;
    assign _1236 = _256 ? _1235 : _102;
    assign _1232 = _113 == _251;
    assign _1237 = _1232 ? _1236 : _102;
    assign _1238 = _189 ? _102 : _1237;
    assign _1220 = _221 ? _111 : _1219;
    assign _1221 = _214 ? _1220 : _111;
    assign _1215 = _325 == _855;
    assign _1217 = _1215 ? _1216 : _111;
    assign _1210 = _849 == _850;
    assign _1212 = _1210 ? _1211 : _111;
    assign _743 = _74[6:4];
    assign _745 = _743 == _744;
    assign _1209 = _745 ? _1208 : _111;
    assign _1213 = _256 ? _1212 : _1209;
    assign _1172 = _218 + _1171;
    assign _786 = _74[12:12];
    assign _1173 = _786 ? _1172 : _218;
    assign _220 = _218 == _219;
    assign _215 = _74[12:12];
    assign _221 = _215 & _220;
    assign _1174 = _221 ? _218 : _1173;
    assign _33 = bus_collision;
    assign _212 = _79[8:6];
    always @* begin
        case (_212)
        0: _213 <= _119;
        1: _213 <= _120;
        2: _213 <= _121;
        3: _213 <= _122;
        4: _213 <= _123;
        5: _213 <= _124;
        6: _213 <= _125;
        default: _213 <= _126;
        endcase
    end
    assign _210 = _206 == _209;
    assign _211 = ~ _210;
    assign _208 = _206 == _207;
    assign _202 = _198 == _201;
    assign _203 = ~ _202;
    assign _1154 = _198 - _1153;
    assign _1150 = _198 == _1149;
    assign _1151 = ~ _1150;
    assign _1148 = _195 == _1147;
    assign _1152 = _1148 & _1151;
    assign _1155 = _1152 ? _1154 : _198;
    assign _1144 = _325 == _1143;
    assign _1145 = _1144 ? _334 : _198;
    assign _917 = _902[7:7];
    assign _916 = _902[6:6];
    assign _915 = _902[5:5];
    assign _914 = _902[4:4];
    assign _913 = _902[3:3];
    assign _912 = _902[2:2];
    assign _911 = _902[1:1];
    assign _910 = _902[0:0];
    assign _918 = { _910, _911, _912, _913, _914, _915, _916, _917 };
    assign _909 = _902 - _908;
    assign _907 = _902 + _906;
    assign _905 = _198 & _902;
    assign _904 = _198 ^ _902;
    assign _903 = ~ _902;
    assign _900 = _899[7:0];
    assign _963 = _262[7:1];
    assign _964 = { _425, _963 };
    assign _961 = _262[6:0];
    assign _962 = { _961, _425 };
    assign _965 = _331 ? _964 : _962;
    assign _957 = _899[7:0];
    assign _35 = rx_hist_pair;
    assign _954 = _262[5:0];
    assign _955 = { _954, _35 };
    assign _950 = _262[7:1];
    assign _949 = _72[6:6];
    assign _951 = { _949, _950 };
    assign _947 = _72[6:6];
    assign _946 = _262[6:0];
    assign _948 = { _946, _947 };
    assign _952 = _331 ? _951 : _948;
    assign _943 = _927 == _942;
    assign _944 = _943 ? _72 : _262;
    assign _941 = _927 == _940;
    assign _945 = _941 ? _72 : _944;
    assign _939 = _927 == _938;
    assign _953 = _939 ? _952 : _945;
    assign _937 = _927 == _936;
    assign _956 = _937 ? _955 : _953;
    assign _935 = _927 == _934;
    assign _958 = _935 ? _957 : _956;
    assign _933 = _927 == _932;
    assign _959 = _933 ? _206 : _958;
    assign _931 = _927 == _930;
    assign _960 = _931 ? _198 : _959;
    assign _927 = _74[9:7];
    assign _929 = _927 == _928;
    assign _966 = _929 ? _965 : _960;
    assign _923 = _74[0:0];
    assign _922 = _345 & _437;
    assign _924 = _922 & _923;
    assign _925 = ~ _924;
    assign _926 = _378 & _925;
    assign _967 = _926 ? _966 : _262;
    assign _896 = _803 == _895;
    assign _920 = _896 ? _919 : _262;
    assign _894 = _113 == _801;
    assign _921 = _894 ? _920 : _262;
    assign _893 = _113 == _892;
    assign _968 = _893 ? _967 : _921;
    assign _969 = _189 ? _262 : _968;
    assign _970 = _112 ? _262 : _969;
    assign _971 = _108 ? _262 : _970;
    assign _972 = _102 ? _262 : _971;
    assign _973 = _99 ? _262 : _972;
    assign _974 = _92 ? _262 : _973;
    assign _36 = _974;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _262 <= _260;
        else
            _262 <= _36;
    end
    assign _1119 = _206 - _1118;
    assign _1115 = _206 == _1114;
    assign _1116 = ~ _1115;
    assign _1113 = _195 == _1112;
    assign _1117 = _1113 & _1116;
    assign _1120 = _1117 ? _1119 : _206;
    assign _1089 = _74[7:0];
    assign _1081 = _334[7:1];
    assign _1082 = { gnd, _1081 };
    assign _1079 = _334[6:0];
    assign _1080 = { _1079, gnd };
    assign _1083 = _331 ? _1082 : _1080;
    assign _1075 = ~ _366;
    assign _1073 = _74[0:0];
    assign _1074 = _1073 & _361;
    assign _1076 = _1074 & _1075;
    assign _833 = ~ _361;
    assign _831 = _74[0:0];
    assign _827 = _113 == _826;
    assign _828 = _111 & _827;
    assign _829 = _828 & _345;
    assign _830 = _829 & _437;
    assign _832 = _830 & _831;
    assign _834 = _832 & _833;
    assign _1077 = _834 | _1076;
    assign _1078 = ~ _1077;
    assign _1084 = _1078 ? _1083 : _334;
    assign _38 = tx_fifo_dout;
    assign _1068 = ~ _59;
    assign _1069 = _1068 ? _38 : _334;
    assign _40 = mbox_in;
    assign _1065 = _899[7:0];
    assign _1063 = _899[15:8];
    assign _1061 = _899[23:16];
    assign _42 = crc_seed;
    assign _44 = crc_poly;
    assign _434 = _53[6:4];
    assign _433 = _53[7:7];
    assign _46 = crc_width_ext;
    assign _432 = _46[5:0];
    assign _431 = _79[12:11];
    assign _427 = _74[9:7];
    assign _429 = _427 == _428;
    assign _430 = _348 & _429;
    assign _419 = { _396, _418 };
    always @* begin
        case (_419)
        0: _420 <= _404;
        1: _420 <= _405;
        2: _420 <= _406;
        3: _420 <= _407;
        4: _420 <= _408;
        5: _420 <= _409;
        6: _420 <= _410;
        default: _420 <= _411;
        endcase
    end
    assign _421 = _393 == _420;
    assign _978 = _977 ? _393 : _416;
    assign _979 = _361 ? _978 : _416;
    assign _980 = _976 ? _979 : _416;
    assign _975 = _113 == _892;
    assign _981 = _975 ? _980 : _416;
    assign _982 = _189 ? _416 : _981;
    assign _983 = _112 ? _416 : _982;
    assign _984 = _108 ? _416 : _983;
    assign _985 = _102 ? _416 : _984;
    assign _986 = _99 ? _416 : _985;
    assign _988 = _92 ? _987 : _986;
    assign _47 = _988;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _416 <= _414;
        else
            _416 <= _47;
    end
    assign _417 = _416 == _412;
    assign _422 = _417 & _421;
    assign _411 = _49[7:7];
    assign _410 = _49[6:6];
    assign _409 = _49[5:5];
    assign _408 = _49[4:4];
    assign _407 = _49[3:3];
    assign _406 = _49[2:2];
    assign _405 = _49[1:1];
    assign _404 = _49[0:0];
    assign _403 = { _396, _402 };
    always @* begin
        case (_403)
        0: _412 <= _404;
        1: _412 <= _405;
        2: _412 <= _406;
        3: _412 <= _407;
        4: _412 <= _408;
        5: _412 <= _409;
        6: _412 <= _410;
        default: _412 <= _411;
        endcase
    end
    assign _413 = _393 == _412;
    assign _423 = _361 ? _422 : _413;
    assign _399 = ~ _366;
    assign _400 = _393 ^ _399;
    assign _977 = ~ _366;
    assign _1002 = _977 ? _396 : _393;
    assign _1003 = _361 ? _1002 : _393;
    assign _1004 = _976 ? _1003 : _396;
    assign _998 = _366 ? _458 : _396;
    assign _456 = _49[7:7];
    assign _455 = _49[6:6];
    assign _454 = _49[5:5];
    assign _453 = _49[4:4];
    assign _452 = _49[3:3];
    assign _451 = _49[2:2];
    assign _450 = _49[1:1];
    assign _49 = lut_cfg;
    assign _449 = _49[0:0];
    assign _448 = { _396, _442, _366 };
    always @* begin
        case (_448)
        0: _457 <= _449;
        1: _457 <= _450;
        2: _457 <= _451;
        3: _457 <= _452;
        4: _457 <= _453;
        5: _457 <= _454;
        6: _457 <= _455;
        default: _457 <= _456;
        endcase
    end
    assign _445 = ~ _366;
    assign _446 = _337 ^ _445;
    assign _443 = ~ _396;
    assign _441 = _436[33:33];
    assign _439 = ~ _361;
    assign _437 = _436[32:32];
    assign _438 = _345 & _437;
    assign _440 = _438 & _439;
    assign _442 = _440 ? _441 : _337;
    assign _444 = _442 ? _396 : _443;
    assign _447 = _339 ? _446 : _444;
    assign _458 = _338 ? _457 : _447;
    assign _999 = _361 ? _998 : _458;
    assign _1000 = _997 ? _999 : _396;
    assign _994 = _74[0:0];
    assign _993 = _737 == _992;
    assign _995 = _993 ? _994 : _396;
    assign _991 = _113 == _732;
    assign _996 = _991 ? _995 : _396;
    assign _990 = _113 == _306;
    assign _1001 = _990 ? _1000 : _996;
    assign _989 = _113 == _892;
    assign _1005 = _989 ? _1004 : _1001;
    assign _1006 = _189 ? _396 : _1005;
    assign _1007 = _112 ? _396 : _1006;
    assign _1008 = _108 ? _396 : _1007;
    assign _1009 = _102 ? _396 : _1008;
    assign _1010 = _99 ? _396 : _1009;
    assign _1012 = _92 ? _1011 : _1010;
    assign _50 = _1012;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _396 <= _394;
        else
            _396 <= _50;
    end
    assign _397 = _393 ^ _396;
    assign _398 = ~ _397;
    assign _401 = _361 ? _400 : _398;
    assign _424 = _338 ? _423 : _401;
    assign _393 = _72[0:0];
    assign _392 = _74[0:0];
    assign _425 = _392 ? _424 : _393;
    assign _336 = _334[0:0];
    assign _335 = _334[7:7];
    assign _331 = _79[2:2];
    assign _337 = _331 ? _336 : _335;
    assign _426 = _371 ? _425 : _337;
    assign _388 = ~ _361;
    assign _386 = _74[0:0];
    assign _387 = _371 & _386;
    assign _389 = _387 & _388;
    assign _390 = _389 & _345;
    assign _341 = _53[3:2];
    assign _343 = _341 == _342;
    assign _344 = ~ _343;
    assign _340 = _79[4:4];
    assign _345 = _340 | _344;
    assign _383 = ~ _361;
    assign _381 = _74[0:0];
    assign _382 = _355 & _381;
    assign _384 = _382 & _383;
    assign _385 = _384 & _345;
    assign _391 = _385 | _390;
    assign _376 = ~ _361;
    assign _374 = _74[0:0];
    assign _375 = ~ _374;
    assign _377 = _375 | _376;
    assign _378 = _377 | _366;
    assign _372 = _74[1:1];
    assign _370 = _113 == _369;
    assign _371 = _282 & _370;
    assign _373 = _371 & _372;
    assign _379 = _373 & _378;
    assign _1025 = ~ _366;
    assign _1026 = _361 ? _1025 : _366;
    assign _976 = _74[0:0];
    assign _1027 = _976 ? _1026 : _366;
    assign _1021 = ~ _366;
    assign _1022 = _361 ? _1021 : _366;
    assign _997 = _74[0:0];
    assign _1023 = _997 ? _1022 : _366;
    assign _1018 = _74[0:0];
    assign _737 = _74[9:7];
    assign _1017 = _737 == _1016;
    assign _1019 = _1017 ? _1018 : _366;
    assign _1015 = _113 == _732;
    assign _1020 = _1015 ? _1019 : _366;
    assign _1014 = _113 == _306;
    assign _1024 = _1014 ? _1023 : _1020;
    assign _1013 = _113 == _892;
    assign _1028 = _1013 ? _1027 : _1024;
    assign _1029 = _189 ? _366 : _1028;
    assign _1030 = _112 ? _366 : _1029;
    assign _1031 = _108 ? _366 : _1030;
    assign _1032 = _102 ? _366 : _1031;
    assign _1033 = _99 ? _366 : _1032;
    assign _1035 = _92 ? _1034 : _1033;
    assign _51 = _1035;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _366 <= _364;
        else
            _366 <= _51;
    end
    assign _360 = _53[1:1];
    assign _339 = _79[3:3];
    assign _53 = codec_ext;
    assign _338 = _53[0:0];
    assign _361 = _338 ? _360 : _339;
    assign _362 = ~ _361;
    assign _358 = _74[0:0];
    assign _359 = ~ _358;
    assign _363 = _359 | _362;
    assign _367 = _363 | _366;
    assign _356 = _74[1:1];
    assign _354 = _113 == _353;
    assign _355 = _282 & _354;
    assign _357 = _355 & _356;
    assign _368 = _357 & _367;
    assign _380 = _368 | _379;
    assign _349 = _74[9:7];
    assign _351 = _349 == _350;
    assign _347 = _113 == _346;
    assign _281 = ~ _280;
    assign _272 = ~ _102;
    assign _273 = _91 & _272;
    assign _274 = _273 & _111;
    assign _282 = _274 & _281;
    assign _348 = _282 & _347;
    assign _352 = _348 & _351;
    jpe_crc
        jpe_crc
        ( .clk(_69), .rst_n(_67), .crc_init(_352), .crc_step(_380), .stuff_step(_391), .bit_in(_426), .stuff_en(_340), .stuff_clr(_430), .crc_width(_431), .crc_width_ext(_432), .crc_msb_first(_433), .stuff_mode_ext(_341), .stuff_len(_434), .poly(_44), .seed(_42), .stuff_bit(_436[33:33]), .stuff_hit(_436[32:32]), .crc_val(_436[31:0]) );
    assign _899 = _436[31:0];
    assign _1059 = _899[31:24];
    assign _1056 = _849 == _1055;
    assign _1058 = _1056 ? _1057 : _334;
    assign _1054 = _849 == _1053;
    assign _1060 = _1054 ? _1059 : _1058;
    assign _1052 = _849 == _1051;
    assign _1062 = _1052 ? _1061 : _1060;
    assign _1050 = _849 == _1049;
    assign _1064 = _1050 ? _1063 : _1062;
    assign _1048 = _849 == _1047;
    assign _1066 = _1048 ? _1065 : _1064;
    assign _1046 = _849 == _1045;
    assign _1067 = _1046 ? _40 : _1066;
    assign _849 = _74[6:4];
    assign _1044 = _849 == _1043;
    assign _1070 = _1044 ? _1069 : _1067;
    assign _256 = _74[9:9];
    assign _1071 = _256 ? _1070 : _334;
    assign _1040 = _803 == _1039;
    assign _1041 = _1040 ? _919 : _334;
    assign _1038 = _113 == _801;
    assign _1042 = _1038 ? _1041 : _334;
    assign _1037 = _113 == _251;
    assign _1072 = _1037 ? _1071 : _1042;
    assign _1036 = _113 == _306;
    assign _1085 = _1036 ? _1084 : _1072;
    assign _1086 = _189 ? _334 : _1085;
    assign _1087 = _112 ? _334 : _1086;
    assign _1088 = _108 ? _334 : _1087;
    assign _1090 = _102 ? _1089 : _1088;
    assign _1091 = _99 ? _334 : _1090;
    assign _1092 = _92 ? _334 : _1091;
    assign _54 = _1092;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _334 <= _332;
        else
            _334 <= _54;
    end
    assign _325 = _74[9:7];
    assign _1109 = _325 == _1108;
    assign _1110 = _1109 ? _334 : _206;
    assign _1105 = _803 == _1104;
    assign _1106 = _1105 ? _919 : _206;
    assign _1100 = _74[6:2];
    assign _1101 = { _1099, _1100 };
    assign _1098 = _238 == _1097;
    assign _1102 = _1098 ? _1101 : _206;
    assign _1096 = _113 == _233;
    assign _1103 = _1096 ? _1102 : _206;
    assign _1095 = _113 == _801;
    assign _1107 = _1095 ? _1106 : _1103;
    assign _1094 = _113 == _306;
    assign _1111 = _1094 ? _1110 : _1107;
    assign _1093 = _113 == _190;
    assign _1121 = _1093 ? _1120 : _1111;
    assign _1122 = _189 ? _206 : _1121;
    assign _1123 = _112 ? _206 : _1122;
    assign _1124 = _108 ? _206 : _1123;
    assign _1125 = _102 ? _206 : _1124;
    assign _1126 = _99 ? _206 : _1125;
    assign _1127 = _92 ? _206 : _1126;
    assign _55 = _1127;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _206 <= _204;
        else
            _206 <= _55;
    end
    assign _898 = _74[3:1];
    always @* begin
        case (_898)
        0: _902 <= _198;
        1: _902 <= _206;
        2: _902 <= _262;
        3: _902 <= _334;
        4: _902 <= _72;
        5: _902 <= _900;
        6: _902 <= _40;
        default: _902 <= _901;
        endcase
    end
    assign _897 = _74[6:4];
    always @* begin
        case (_897)
        0: _919 <= _902;
        1: _919 <= _903;
        2: _919 <= _904;
        3: _919 <= _905;
        4: _919 <= _907;
        5: _919 <= _909;
        6: _919 <= _918;
        default: _919 <= _902;
        endcase
    end
    assign _1140 = _803 == _1139;
    assign _1141 = _1140 ? _919 : _198;
    assign _1135 = _74[6:2];
    assign _1136 = { _1134, _1135 };
    assign _238 = _74[9:7];
    assign _1133 = _238 == _1132;
    assign _1137 = _1133 ? _1136 : _198;
    assign _1131 = _113 == _233;
    assign _1138 = _1131 ? _1137 : _198;
    assign _1130 = _113 == _801;
    assign _1142 = _1130 ? _1141 : _1138;
    assign _1129 = _113 == _306;
    assign _1146 = _1129 ? _1145 : _1142;
    assign _1128 = _113 == _190;
    assign _1156 = _1128 ? _1155 : _1146;
    assign _1157 = _189 ? _198 : _1156;
    assign _1158 = _112 ? _198 : _1157;
    assign _1159 = _108 ? _198 : _1158;
    assign _1160 = _102 ? _198 : _1159;
    assign _1161 = _99 ? _198 : _1160;
    assign _1162 = _92 ? _198 : _1161;
    assign _56 = _1162;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _198 <= _196;
        else
            _198 <= _56;
    end
    assign _200 = _198 == _199;
    assign _195 = _74[11:9];
    always @* begin
        case (_195)
        0: _214 <= vdd;
        1: _214 <= _200;
        2: _214 <= _203;
        3: _214 <= _208;
        4: _214 <= _211;
        5: _214 <= _213;
        6: _214 <= _63;
        default: _214 <= _33;
        endcase
    end
    assign _1175 = _214 ? _1174 : _218;
    assign _1167 = _218 - _1166;
    assign _1168 = _808 ? _1167 : _218;
    assign _1165 = _803 == _804;
    assign _1169 = _1165 ? _1168 : _218;
    assign _1164 = _113 == _801;
    assign _1170 = _1164 ? _1169 : _218;
    assign _1163 = _113 == _190;
    assign _1176 = _1163 ? _1175 : _1170;
    assign _1177 = _189 ? _218 : _1176;
    assign _1178 = _112 ? _218 : _1177;
    assign _1179 = _108 ? _218 : _1178;
    assign _1180 = _102 ? _218 : _1179;
    assign _1181 = _99 ? _218 : _1180;
    assign _1183 = _92 ? _1182 : _1181;
    assign _57 = _1183;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _218 <= _216;
        else
            _218 <= _57;
    end
    assign _807 = _218 == _806;
    assign _808 = ~ _807;
    assign _1205 = _808 ? _1204 : _111;
    assign _803 = _74[9:7];
    assign _1203 = _803 == _804;
    assign _1206 = _1203 ? _1205 : _111;
    assign _1202 = _113 == _801;
    assign _1207 = _1202 ? _1206 : _111;
    assign _1201 = _113 == _251;
    assign _1214 = _1201 ? _1213 : _1207;
    assign _1200 = _113 == _306;
    assign _1218 = _1200 ? _1217 : _1214;
    assign _1199 = _113 == _190;
    assign _1222 = _1199 ? _1221 : _1218;
    assign _59 = tx_fifo_empty;
    assign _61 = rx_fifo_full;
    assign _186 = _74[9:9];
    assign _187 = _186 ? _59 : _61;
    assign _182 = _74[6:4];
    assign _184 = _182 == _183;
    assign _180 = _74[8:8];
    assign _178 = _113 == _177;
    assign _179 = _111 & _178;
    assign _181 = _179 & _180;
    assign _185 = _181 & _184;
    assign _188 = _185 & _187;
    assign _63 = se0_detect;
    assign _173 = _63 == _128;
    assign _169 = _161[7:7];
    assign _168 = _161[6:6];
    assign _167 = _161[5:5];
    assign _166 = _161[4:4];
    assign _165 = _161[3:3];
    assign _164 = _161[2:2];
    assign _163 = _161[1:1];
    assign _1185 = ~ _133;
    assign _1186 = _72 & _1185;
    assign _1187 = _161 | _1186;
    assign _1188 = _99 ? _1187 : _1184;
    assign _1190 = _92 ? _1189 : _1188;
    assign _64 = _1190;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _161 <= _159;
        else
            _161 <= _64;
    end
    assign _162 = _161[0:0];
    always @* begin
        case (_118)
        0: _170 <= _162;
        1: _170 <= _163;
        2: _170 <= _164;
        3: _170 <= _165;
        4: _170 <= _166;
        5: _170 <= _167;
        6: _170 <= _168;
        default: _170 <= _169;
        endcase
    end
    assign _157 = ~ _142;
    assign _158 = _127 & _157;
    assign _171 = _158 | _170;
    assign _154 = _146[7:7];
    assign _153 = _146[6:6];
    assign _152 = _146[5:5];
    assign _151 = _146[4:4];
    assign _150 = _146[3:3];
    assign _149 = _146[2:2];
    assign _148 = _146[1:1];
    assign _1192 = ~ _72;
    assign _1193 = _1192 & _133;
    assign _1194 = _146 | _1193;
    assign _1195 = _99 ? _1194 : _1191;
    assign _1197 = _92 ? _1196 : _1195;
    assign _65 = _1197;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _146 <= _144;
        else
            _146 <= _65;
    end
    assign _147 = _146[0:0];
    always @* begin
        case (_118)
        0: _155 <= _147;
        1: _155 <= _148;
        2: _155 <= _149;
        3: _155 <= _150;
        4: _155 <= _151;
        5: _155 <= _152;
        6: _155 <= _153;
        default: _155 <= _154;
        endcase
    end
    assign _141 = _133[7:7];
    assign _140 = _133[6:6];
    assign _139 = _133[5:5];
    assign _138 = _133[4:4];
    assign _137 = _133[3:3];
    assign _136 = _133[2:2];
    assign _135 = _133[1:1];
    assign _67 = rst_n;
    assign _69 = clk;
    assign _1198 = _92 ? _72 : _72;
    assign _70 = _1198;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _133 <= _131;
        else
            _133 <= _70;
    end
    assign _134 = _133[0:0];
    always @* begin
        case (_118)
        0: _142 <= _134;
        1: _142 <= _135;
        2: _142 <= _136;
        3: _142 <= _137;
        4: _142 <= _138;
        5: _142 <= _139;
        6: _142 <= _140;
        default: _142 <= _141;
        endcase
    end
    assign _130 = ~ _127;
    assign _143 = _130 & _142;
    assign _156 = _143 | _155;
    assign _172 = _128 ? _171 : _156;
    assign _128 = _74[9:9];
    assign _126 = _72[7:7];
    assign _125 = _72[6:6];
    assign _124 = _72[5:5];
    assign _123 = _72[4:4];
    assign _122 = _72[3:3];
    assign _121 = _72[2:2];
    assign _120 = _72[1:1];
    assign _72 = pins_in;
    assign _119 = _72[0:0];
    assign _118 = _74[6:4];
    always @* begin
        case (_118)
        0: _127 <= _119;
        1: _127 <= _120;
        2: _127 <= _121;
        3: _127 <= _122;
        4: _127 <= _123;
        5: _127 <= _124;
        6: _127 <= _125;
        default: _127 <= _126;
        endcase
    end
    assign _129 = _127 == _128;
    assign _117 = _74[8:7];
    always @* begin
        case (_117)
        0: _174 <= _129;
        1: _174 <= _172;
        2: _174 <= _97;
        default: _174 <= _173;
        endcase
    end
    assign _175 = ~ _174;
    assign _74 = sram_dout;
    assign _113 = _74[15:13];
    assign _115 = _113 == _114;
    assign _116 = _111 & _115;
    assign _176 = _116 & _175;
    assign _189 = _176 | _188;
    assign _1223 = _189 ? _111 : _1222;
    assign _1225 = _112 ? _1224 : _1223;
    assign _1226 = _108 ? _111 : _1225;
    assign _1228 = _102 ? _1227 : _1226;
    assign _1229 = _99 ? _111 : _1228;
    assign _1231 = _92 ? _1230 : _1229;
    assign _75 = _1231;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _111 <= _109;
        else
            _111 <= _75;
    end
    assign _112 = ~ _111;
    assign _1239 = _112 ? _102 : _1238;
    assign _107 = _105 == _106;
    assign _108 = ~ _107;
    assign _1240 = _108 ? _102 : _1239;
    assign _1242 = _102 ? _1241 : _1240;
    assign _1243 = _99 ? _102 : _1242;
    assign _1245 = _92 ? _1244 : _1243;
    assign _76 = _1245;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _102 <= _100;
        else
            _102 <= _76;
    end
    assign _1270 = _102 ? _1261 : _1269;
    assign _1271 = _99 ? _1261 : _1270;
    assign _1273 = _92 ? _1272 : _1271;
    assign _77 = _1273;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _96 <= _94;
        else
            _96 <= _77;
    end
    assign _97 = _96[16:16];
    assign _98 = ~ _97;
    assign _79 = cfg_reg;
    assign _93 = _79[13:13];
    assign _99 = _93 & _98;
    assign _1291 = _99 ? _105 : _1290;
    assign _92 = ~ _91;
    assign _1293 = _92 ? _1292 : _1291;
    assign _80 = _1293;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _105 <= _103;
        else
            _105 <= _80;
    end
    assign _276 = _105 == _275;
    assign _277 = ~ _276;
    assign _278 = _277 | _176;
    assign _279 = _278 | _188;
    assign _280 = _279 | _99;
    assign _1294 = ~ _280;
    assign _82 = soft_rst;
    assign _90 = ~ _82;
    assign _84 = run_en;
    assign _91 = _84 & _90;
    assign _1295 = _91 & _1294;
    assign _1297 = _1295 & _1296;

    /* aliases */

    /* output assignments */
    assign sram_ren = _1297;
    assign sram_addr = _89;
    assign sram_data_req = _781;
    assign sram_data_we = _771;
    assign sram_data_addr = _761;
    assign sram_data_wdata = _730;
    assign pins_out = _728;
    assign pins_oe = _508;
    assign tx_fifo_pop = _305;
    assign rx_fifo_din = _262;
    assign rx_fifo_push = _294;
    assign mbox_out = _255;
    assign irq_out = _237;
    assign stack_ovf = _194;
    assign pc_dbg = _89;

endmodule
module jpe_host (
    sys_status,
    sram1_rdata,
    sram0_rdata,
    pee0_pc,
    pee1_pc,
    pee0_rx_dout,
    pee1_rx_dout,
    host_io_in,
    host_sclk,
    rst_n,
    clk,
    host_cs_n,
    host_io_out,
    host_io_oe,
    sys_ctrl,
    sram_addr,
    sram_wdata,
    sram0_we,
    sram1_we,
    sram0_re,
    sram1_re,
    pee0_cfg,
    pee0_clkdiv,
    pee0_lut_cfg,
    pee0_codec_ext,
    pee0_crc_width_ext,
    pee0_crc_poly,
    pee0_crc_seed,
    pee0_tx_din,
    pee0_tx_push,
    pee0_rx_pop,
    pee1_cfg,
    pee1_clkdiv,
    pee1_lut_cfg,
    pee1_codec_ext,
    pee1_crc_width_ext,
    pee1_crc_poly,
    pee1_crc_seed,
    pee1_tx_din,
    pee1_tx_push,
    pee1_rx_pop
);

    input [7:0] sys_status;
    input [15:0] sram1_rdata;
    input [15:0] sram0_rdata;
    input [8:0] pee0_pc;
    input [8:0] pee1_pc;
    input [7:0] pee0_rx_dout;
    input [7:0] pee1_rx_dout;
    input [3:0] host_io_in;
    input host_sclk;
    input rst_n;
    input clk;
    input host_cs_n;
    output [3:0] host_io_out;
    output [3:0] host_io_oe;
    output [7:0] sys_ctrl;
    output [8:0] sram_addr;
    output [15:0] sram_wdata;
    output sram0_we;
    output sram1_we;
    output sram0_re;
    output sram1_re;
    output [15:0] pee0_cfg;
    output [15:0] pee0_clkdiv;
    output [7:0] pee0_lut_cfg;
    output [7:0] pee0_codec_ext;
    output [7:0] pee0_crc_width_ext;
    output [31:0] pee0_crc_poly;
    output [31:0] pee0_crc_seed;
    output [7:0] pee0_tx_din;
    output pee0_tx_push;
    output pee0_rx_pop;
    output [15:0] pee1_cfg;
    output [15:0] pee1_clkdiv;
    output [7:0] pee1_lut_cfg;
    output [7:0] pee1_codec_ext;
    output [7:0] pee1_crc_width_ext;
    output [31:0] pee1_crc_poly;
    output [31:0] pee1_crc_seed;
    output [7:0] pee1_tx_din;
    output pee1_tx_push;
    output pee1_rx_pop;

    /* signal declarations */
    wire _148 = 1'b0;
    wire _147 = 1'b0;
    wire _140 = 1'b1;
    wire [6:0] _138 = 7'b1000100;
    wire _139;
    wire _141;
    wire _142;
    wire _143;
    wire _144;
    wire _115 = 1'b0;
    wire _145;
    wire _146;
    wire _1;
    reg _149;
    wire _161 = 1'b0;
    wire _160 = 1'b0;
    wire _153 = 1'b1;
    wire _152;
    wire _154;
    wire _155;
    wire _156;
    wire _157;
    wire _150 = 1'b0;
    wire _158;
    wire _159;
    wire _3;
    reg _162;
    wire [7:0] _164 = 8'b00000000;
    wire [7:0] _163 = 8'b00000000;
    wire [6:0] _151 = 7'b1000000;
    wire _166;
    wire [7:0] _179;
    wire [7:0] _180;
    wire [7:0] _181;
    wire [7:0] _182;
    wire [7:0] _183;
    wire [7:0] _184;
    wire [7:0] _5;
    reg [7:0] _165;
    wire [31:0] _186 = 32'b00000000000000000000000000000000;
    wire [7:0] _213;
    wire [7:0] _212;
    wire [7:0] _211;
    wire [31:0] _214;
    wire [7:0] _208;
    wire [7:0] _207;
    wire [7:0] _206;
    wire [31:0] _209;
    wire [7:0] _203;
    wire [7:0] _202;
    wire [7:0] _201;
    wire [31:0] _204;
    wire [7:0] _198;
    wire [7:0] _197;
    wire [7:0] _196;
    wire [31:0] _199;
    wire [6:0] _194 = 7'b0111111;
    wire _195;
    wire [31:0] _200;
    wire [6:0] _192 = 7'b0111110;
    wire _193;
    wire [31:0] _205;
    wire [6:0] _190 = 7'b0111101;
    wire _191;
    wire [31:0] _210;
    wire [6:0] _188 = 7'b0111100;
    wire _189;
    wire [31:0] _215;
    wire [31:0] _216;
    wire [31:0] _217;
    wire [31:0] _218;
    wire [31:0] _219;
    wire [31:0] _220;
    wire [31:0] _7;
    reg [31:0] _187;
    wire [31:0] _222 = 32'b00000000000000000000000000000000;
    wire [7:0] _249;
    wire [7:0] _248;
    wire [7:0] _247;
    wire [31:0] _250;
    wire [7:0] _244;
    wire [7:0] _243;
    wire [7:0] _242;
    wire [31:0] _245;
    wire [7:0] _239;
    wire [7:0] _238;
    wire [7:0] _237;
    wire [31:0] _240;
    wire [7:0] _234;
    wire [7:0] _233;
    wire [7:0] _232;
    wire [31:0] _235;
    wire [6:0] _230 = 7'b0111011;
    wire _231;
    wire [31:0] _236;
    wire [6:0] _228 = 7'b0111010;
    wire _229;
    wire [31:0] _241;
    wire [6:0] _226 = 7'b0111001;
    wire _227;
    wire [31:0] _246;
    wire [6:0] _224 = 7'b0111000;
    wire _225;
    wire [31:0] _251;
    wire [31:0] _252;
    wire [31:0] _253;
    wire [31:0] _254;
    wire [31:0] _255;
    wire [31:0] _256;
    wire [31:0] _9;
    reg [31:0] _223;
    wire [7:0] _258 = 8'b00000000;
    wire [7:0] _257 = 8'b00000000;
    wire [6:0] _260 = 7'b0110110;
    wire _261;
    wire [7:0] _262;
    wire [7:0] _263;
    wire [7:0] _264;
    wire [7:0] _265;
    wire [7:0] _266;
    wire [7:0] _267;
    wire [7:0] _11;
    reg [7:0] _259;
    wire [7:0] _269 = 8'b00000000;
    wire [7:0] _268 = 8'b00000000;
    wire [6:0] _271 = 7'b0110011;
    wire _272;
    wire [7:0] _273;
    wire [7:0] _274;
    wire [7:0] _275;
    wire [7:0] _276;
    wire [7:0] _277;
    wire [7:0] _278;
    wire [7:0] _13;
    reg [7:0] _270;
    wire [7:0] _280 = 8'b00000000;
    wire [7:0] _279 = 8'b00000000;
    wire [6:0] _282 = 7'b0110010;
    wire _283;
    wire [7:0] _284;
    wire [7:0] _285;
    wire [7:0] _286;
    wire [7:0] _287;
    wire [7:0] _288;
    wire [7:0] _289;
    wire [7:0] _15;
    reg [7:0] _281;
    wire [15:0] _291 = 16'b0000000000000000;
    wire [7:0] _300;
    wire [15:0] _301;
    wire [7:0] _297;
    wire [15:0] _298;
    wire [6:0] _295 = 7'b0110101;
    wire _296;
    wire [15:0] _299;
    wire [6:0] _293 = 7'b0110100;
    wire _294;
    wire [15:0] _302;
    wire [15:0] _303;
    wire [15:0] _304;
    wire [15:0] _305;
    wire [15:0] _306;
    wire [15:0] _307;
    wire [15:0] _17;
    reg [15:0] _292;
    wire [15:0] _309 = 16'b0000000000000000;
    wire [15:0] _308 = 16'b0000000000000000;
    wire [7:0] _318;
    wire [15:0] _319;
    wire [7:0] _315;
    wire [15:0] _316;
    wire [6:0] _313 = 7'b0110001;
    wire _314;
    wire [15:0] _317;
    wire [6:0] _311 = 7'b0110000;
    wire _312;
    wire [15:0] _320;
    wire [15:0] _321;
    wire [15:0] _322;
    wire [15:0] _323;
    wire [15:0] _324;
    wire [15:0] _325;
    wire [15:0] _19;
    reg [15:0] _310;
    wire _337 = 1'b0;
    wire _336 = 1'b0;
    wire _329 = 1'b1;
    wire [6:0] _327 = 7'b0100100;
    wire _328;
    wire _330;
    wire _331;
    wire _332;
    wire _333;
    wire _326 = 1'b0;
    wire _334;
    wire _335;
    wire _21;
    reg _338;
    wire _350 = 1'b0;
    wire _349 = 1'b0;
    wire _342 = 1'b1;
    wire _341;
    wire _343;
    wire _344;
    wire _345;
    wire _346;
    wire _339 = 1'b0;
    wire _347;
    wire _348;
    wire _23;
    reg _351;
    wire [7:0] _353 = 8'b00000000;
    wire [7:0] _352 = 8'b00000000;
    wire [6:0] _340 = 7'b0100000;
    wire _355;
    wire [7:0] _356;
    wire [7:0] _357;
    wire [7:0] _358;
    wire [7:0] _359;
    wire [7:0] _360;
    wire [7:0] _361;
    wire [7:0] _25;
    reg [7:0] _354;
    wire [31:0] _362 = 32'b00000000000000000000000000000000;
    wire [31:0] _185 = 32'b11111111111111111111111111111111;
    wire [7:0] _389;
    wire [7:0] _388;
    wire [7:0] _387;
    wire [31:0] _390;
    wire [7:0] _384;
    wire [7:0] _383;
    wire [7:0] _382;
    wire [31:0] _385;
    wire [7:0] _379;
    wire [7:0] _378;
    wire [7:0] _377;
    wire [31:0] _380;
    wire [7:0] _374;
    wire [7:0] _373;
    wire [7:0] _372;
    wire [31:0] _375;
    wire [6:0] _370 = 7'b0011111;
    wire _371;
    wire [31:0] _376;
    wire [6:0] _368 = 7'b0011110;
    wire _369;
    wire [31:0] _381;
    wire [6:0] _366 = 7'b0011101;
    wire _367;
    wire [31:0] _386;
    wire [6:0] _364 = 7'b0011100;
    wire _365;
    wire [31:0] _391;
    wire [31:0] _392;
    wire [31:0] _393;
    wire [31:0] _394;
    wire [31:0] _395;
    wire [31:0] _396;
    wire [31:0] _27;
    reg [31:0] _363;
    wire [31:0] _397 = 32'b00000000000000000000000000000000;
    wire [31:0] _221 = 32'b11101101101110001000001100100000;
    wire [7:0] _424;
    wire [7:0] _423;
    wire [7:0] _422;
    wire [31:0] _425;
    wire [7:0] _419;
    wire [7:0] _418;
    wire [7:0] _417;
    wire [31:0] _420;
    wire [7:0] _414;
    wire [7:0] _413;
    wire [7:0] _412;
    wire [31:0] _415;
    wire [7:0] _409;
    wire [7:0] _408;
    wire [7:0] _407;
    wire [31:0] _410;
    wire [6:0] _405 = 7'b0011011;
    wire _406;
    wire [31:0] _411;
    wire [6:0] _403 = 7'b0011010;
    wire _404;
    wire [31:0] _416;
    wire [6:0] _401 = 7'b0011001;
    wire _402;
    wire [31:0] _421;
    wire [6:0] _399 = 7'b0011000;
    wire _400;
    wire [31:0] _426;
    wire [31:0] _427;
    wire [31:0] _428;
    wire [31:0] _429;
    wire [31:0] _430;
    wire [31:0] _431;
    wire [31:0] _29;
    reg [31:0] _398;
    wire [7:0] _433 = 8'b00000000;
    wire [7:0] _432 = 8'b00000000;
    wire [6:0] _435 = 7'b0010110;
    wire _436;
    wire [7:0] _437;
    wire [7:0] _438;
    wire [7:0] _439;
    wire [7:0] _440;
    wire [7:0] _441;
    wire [7:0] _442;
    wire [7:0] _31;
    reg [7:0] _434;
    wire [7:0] _444 = 8'b00000000;
    wire [7:0] _443 = 8'b00000000;
    wire [6:0] _446 = 7'b0010011;
    wire _447;
    wire [7:0] _448;
    wire [7:0] _449;
    wire [7:0] _450;
    wire [7:0] _451;
    wire [7:0] _452;
    wire [7:0] _453;
    wire [7:0] _33;
    reg [7:0] _445;
    wire [7:0] _455 = 8'b00000000;
    wire [7:0] _454 = 8'b00000000;
    wire [6:0] _457 = 7'b0010010;
    wire _458;
    wire [7:0] _459;
    wire [7:0] _460;
    wire [7:0] _461;
    wire [7:0] _462;
    wire [7:0] _463;
    wire [7:0] _464;
    wire [7:0] _35;
    reg [7:0] _456;
    wire [15:0] _465 = 16'b0000000000000000;
    wire [15:0] _290 = 16'b0000000100000000;
    wire [7:0] _474;
    wire [15:0] _475;
    wire [7:0] _471;
    wire [15:0] _472;
    wire [6:0] _469 = 7'b0010101;
    wire _470;
    wire [15:0] _473;
    wire [6:0] _467 = 7'b0010100;
    wire _468;
    wire [15:0] _476;
    wire [15:0] _477;
    wire [15:0] _478;
    wire [15:0] _479;
    wire [15:0] _480;
    wire [15:0] _481;
    wire [15:0] _37;
    reg [15:0] _466;
    wire [15:0] _483 = 16'b0000000000000000;
    wire [15:0] _482 = 16'b0000000000000000;
    wire [7:0] _492;
    wire [15:0] _493;
    wire [7:0] _489;
    wire [15:0] _490;
    wire [6:0] _487 = 7'b0010001;
    wire _488;
    wire [15:0] _491;
    wire [6:0] _485 = 7'b0010000;
    wire _486;
    wire [15:0] _494;
    wire [15:0] _495;
    wire [15:0] _496;
    wire [15:0] _497;
    wire [15:0] _498;
    wire [15:0] _499;
    wire [15:0] _39;
    reg [15:0] _484;
    wire [15:0] _529 = 16'b0000000000000000;
    wire [15:0] _528 = 16'b0000000000000000;
    wire [7:0] _513 = 8'b00000000;
    wire [7:0] _512 = 8'b00000000;
    wire [7:0] _521;
    wire _516;
    wire [7:0] _522;
    wire [7:0] _523;
    wire [7:0] _524;
    wire [7:0] _525;
    wire [7:0] _526;
    wire [7:0] _527;
    wire [7:0] _45;
    reg [7:0] _514;
    wire [15:0] _532;
    wire [15:0] _533;
    wire _531;
    wire [15:0] _534;
    wire [15:0] _535;
    wire [15:0] _536;
    wire [15:0] _537;
    wire [15:0] _538;
    wire [15:0] _539;
    wire [15:0] _46;
    reg [15:0] _530;
    wire [8:0] _583 = 9'b000000000;
    wire [8:0] _582 = 9'b000000000;
    wire _594;
    wire [8:0] _595;
    wire [7:0] _591;
    wire _590;
    wire [8:0] _592;
    wire _589;
    wire [8:0] _593;
    wire _588;
    wire [8:0] _596;
    wire [8:0] _597;
    wire [8:0] _598;
    wire [8:0] _599;
    wire [8:0] _585 = 9'b000000001;
    wire [8:0] _586;
    wire _507 = 1'b0;
    wire _506 = 1'b0;
    wire _545;
    wire _541;
    wire _546;
    wire _547;
    wire _548;
    wire _549;
    wire _540 = 1'b0;
    wire _550;
    wire _551;
    wire _48;
    reg _508;
    wire _510 = 1'b0;
    wire _509 = 1'b0;
    wire _573;
    wire _518 = 1'b0;
    wire _517 = 1'b0;
    wire _569 = 1'b0;
    wire _563 = 1'b0;
    wire _561 = 1'b0;
    wire _558 = 1'b1;
    wire _557 = 1'b0;
    wire _559;
    wire _556;
    wire _560;
    wire _555;
    wire _562;
    wire [6:0] _552 = 7'b0001000;
    wire _553;
    wire _564;
    wire _565;
    wire _566;
    wire _567;
    wire _568;
    wire _570;
    wire _49;
    reg _519;
    wire _520;
    wire _574;
    wire [6:0] _515 = 7'b0001100;
    wire _572;
    wire _575;
    wire _576;
    wire _577;
    wire _578;
    wire _571 = 1'b0;
    wire _579;
    wire _580;
    wire _50;
    reg _511;
    wire _581;
    wire [8:0] _587;
    wire [8:0] _600;
    wire [8:0] _601;
    wire [8:0] _51;
    reg [8:0] _584;
    wire [3:0] _628 = 4'b0000;
    wire [3:0] _627 = 4'b0000;
    wire [3:0] _642 = 4'b0000;
    wire [3:0] _638 = 4'b1111;
    wire _609 = 1'b0;
    wire _608 = 1'b0;
    wire _625 = 1'b0;
    wire _621 = 1'b0;
    wire _622;
    wire _623;
    wire _615 = 1'b1;
    wire _614 = 1'b0;
    wire _616;
    wire _613 = 1'b0;
    wire _617;
    wire _618;
    wire _619;
    wire _620;
    wire _624;
    wire _626;
    wire _54;
    reg _610;
    wire [3:0] _639;
    wire [3:0] _640;
    wire [3:0] _632 = 4'b0000;
    wire [3:0] _631 = 4'b0010;
    wire [3:0] _633;
    wire [3:0] _630 = 4'b0000;
    wire [3:0] _634;
    wire [3:0] _635;
    wire [3:0] _636;
    wire [3:0] _637;
    wire [3:0] _641;
    wire [3:0] _643;
    wire [3:0] _55;
    reg [3:0] _629;
    wire [3:0] _802 = 4'b0000;
    wire [3:0] _801 = 4'b0000;
    wire [3:0] _807;
    wire [7:0] _743 = 8'b00000000;
    wire [7:0] _742 = 8'b00000000;
    wire [3:0] _754 = 4'b0000;
    wire [3:0] _753;
    wire [7:0] _755;
    wire gnd = 1'b0;
    wire [6:0] _750;
    wire [7:0] _752;
    wire [7:0] _756;
    wire [7:0] _673;
    wire [7:0] _671;
    wire [7:0] _666;
    wire [7:0] _664;
    wire [7:0] _661 = 8'b10100101;
    wire [6:0] _659 = 7'b1000100;
    wire _660;
    wire [7:0] _662;
    wire [6:0] _657 = 7'b0100100;
    wire _658;
    wire [7:0] _663;
    wire [6:0] _655 = 7'b0001111;
    wire _656;
    wire [7:0] _665;
    wire [6:0] _653 = 7'b0001110;
    wire _654;
    wire [7:0] _667;
    wire [6:0] _651 = 7'b0001011;
    wire _652;
    wire [7:0] _672;
    wire [6:0] _649 = 7'b0001010;
    wire _650;
    wire [7:0] _674;
    wire [6:0] _647 = 7'b0000100;
    wire _648;
    wire [7:0] _675;
    wire [6:0] _645 = 7'b0000000;
    wire _646;
    wire [7:0] _676;
    wire [7:0] _57;
    wire _611;
    wire _612;
    wire [7:0] _746;
    wire [7:0] _59;
    wire [7:0] _738;
    wire [15:0] _669 = 16'b0000000000000000;
    wire [15:0] _668 = 16'b0000000000000000;
    wire [15:0] _61;
    wire [15:0] _63;
    wire _543 = 1'b0;
    wire _542 = 1'b0;
    wire _678;
    wire _677;
    wire _679;
    wire _680;
    wire _681;
    wire _682;
    wire _683;
    wire _684;
    wire _64;
    reg _544;
    wire [15:0] _711;
    wire _709 = 1'b0;
    wire _708 = 1'b0;
    wire _501 = 1'b0;
    wire _500 = 1'b0;
    wire _688;
    wire _689;
    wire _686;
    wire _690;
    wire _691;
    wire _692;
    wire _693;
    wire _685 = 1'b0;
    wire _694;
    wire _695;
    wire _65;
    reg _502;
    wire _504 = 1'b0;
    wire _503 = 1'b0;
    wire _698;
    wire _699;
    wire _687;
    wire _700;
    wire [6:0] _554 = 7'b0001001;
    wire _697;
    wire _701;
    wire _702;
    wire _703;
    wire _704;
    wire _696 = 1'b0;
    wire _705;
    wire _706;
    wire _66;
    reg _505;
    wire _707;
    wire _67;
    reg _710;
    wire [15:0] _712;
    wire [15:0] _68;
    reg [15:0] _670;
    wire [7:0] _736;
    wire [8:0] _70;
    wire [7:0] _734;
    wire [8:0] _72;
    wire [7:0] _732;
    wire [7:0] _74;
    wire [7:0] _76;
    wire [7:0] _729 = 8'b10100101;
    wire [6:0] _727 = 7'b1000100;
    wire _728;
    wire [7:0] _730;
    wire [6:0] _725 = 7'b0100100;
    wire _726;
    wire [7:0] _731;
    wire [6:0] _723 = 7'b0001111;
    wire _724;
    wire [7:0] _733;
    wire [6:0] _721 = 7'b0001110;
    wire _722;
    wire [7:0] _735;
    wire [6:0] _719 = 7'b0001011;
    wire _720;
    wire [7:0] _737;
    wire [6:0] _717 = 7'b0001010;
    wire _718;
    wire [7:0] _739;
    wire [6:0] _715 = 7'b0000100;
    wire _716;
    wire [7:0] _740;
    wire [6:0] _713 = 7'b0000000;
    wire _714;
    wire [7:0] _741;
    wire [7:0] _77;
    wire [7:0] _745;
    wire [7:0] _747;
    wire [7:0] _748;
    wire [7:0] _749;
    wire [7:0] _757;
    wire [7:0] _758;
    wire [7:0] _78;
    reg [7:0] _744;
    wire _805;
    wire [1:0] _804 = 2'b00;
    wire [3:0] _806;
    wire [3:0] _808;
    wire _606;
    wire _129 = 1'b0;
    wire _128 = 1'b0;
    wire _795 = 1'b0;
    wire _791 = 1'b1;
    wire _792;
    wire [2:0] _125 = 3'b001;
    wire _126;
    wire [2:0] _123 = 3'b111;
    wire [2:0] _121 = 3'b000;
    wire [2:0] _120 = 3'b000;
    wire [2:0] _764 = 3'b000;
    wire [2:0] _761 = 3'b000;
    wire [2:0] _759 = 3'b001;
    wire [2:0] _760;
    wire [2:0] _762;
    wire [2:0] _763;
    wire [2:0] _765;
    wire [2:0] _79;
    reg [2:0] _122;
    wire _124;
    wire [7:0] _117 = 8'b00000000;
    wire [7:0] _116 = 8'b00000000;
    wire [6:0] _783 = 7'b0000000;
    wire [6:0] _136 = 7'b0000000;
    wire [6:0] _135 = 7'b0000000;
    wire [6:0] _644;
    wire [6:0] _766;
    wire [6:0] _767;
    wire [6:0] _768;
    wire [6:0] _769;
    wire [6:0] _80;
    reg [6:0] _137;
    wire _784;
    wire [7:0] _785;
    wire _133 = 1'b0;
    wire _132 = 1'b0;
    wire [3:0] _176;
    wire [7:0] _177;
    wire [3:0] _172 = 4'b0000;
    wire [3:0] _171 = 4'b0000;
    wire [3:0] _774 = 4'b0000;
    wire [3:0] _773 = 4'b0000;
    wire [3:0] _771 = 4'b0000;
    wire [3:0] _770 = 4'b0000;
    wire [3:0] _82;
    wire [3:0] _83;
    reg [3:0] _772;
    wire [3:0] _84;
    reg [3:0] _775;
    wire [3:0] _85;
    reg [3:0] _173;
    wire _174;
    wire [7:0] _168 = 8'b00000000;
    wire [7:0] _167 = 8'b00000000;
    wire [7:0] _776;
    wire [7:0] _777;
    wire [7:0] _86;
    reg [7:0] _169;
    wire [6:0] _170;
    wire [7:0] _175;
    wire [7:0] _178;
    wire _778;
    wire _779;
    wire _780;
    wire _781;
    wire _782;
    wire _87;
    reg _134;
    wire [7:0] _786;
    wire _131;
    wire [7:0] _787;
    wire [7:0] _788;
    wire [7:0] _789;
    wire [7:0] _790;
    wire [7:0] _88;
    reg [7:0] _118;
    wire _119;
    wire _127;
    wire _793;
    wire [1:0] _113 = 2'b01;
    wire [1:0] _112;
    wire _114;
    wire _794;
    wire _796;
    wire _89;
    reg _130;
    wire [1:0] _603 = 2'b10;
    wire [2:0] _110 = 3'b000;
    wire [2:0] _109 = 3'b000;
    wire _91;
    wire [1:0] _797;
    wire [2:0] _798;
    wire [2:0] _92;
    reg [2:0] _111;
    wire [1:0] _602;
    wire _604;
    wire _605;
    wire _607;
    wire [3:0] _809;
    wire vdd = 1'b1;
    wire [2:0] _103 = 3'b000;
    wire [2:0] _102 = 3'b111;
    wire _94;
    wire _96;
    wire _98;
    wire [1:0] _799;
    wire [2:0] _800;
    wire [2:0] _99;
    reg [2:0] _105;
    wire _106;
    wire _107;
    wire _108;
    wire [3:0] _810;
    wire [3:0] _100;
    reg [3:0] _803;

    /* logic */
    assign _139 = _137 == _138;
    assign _141 = _139 ? _140 : _115;
    assign _142 = _134 ? _115 : _141;
    assign _143 = _131 ? _115 : _142;
    assign _144 = _127 ? _143 : _115;
    assign _145 = _114 ? _144 : _115;
    assign _146 = _108 ? _115 : _145;
    assign _1 = _146;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _149 <= _147;
        else
            _149 <= _1;
    end
    assign _152 = _137 == _151;
    assign _154 = _152 ? _153 : _150;
    assign _155 = _134 ? _154 : _150;
    assign _156 = _131 ? _150 : _155;
    assign _157 = _127 ? _156 : _150;
    assign _158 = _114 ? _157 : _150;
    assign _159 = _108 ? _150 : _158;
    assign _3 = _159;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _162 <= _160;
        else
            _162 <= _3;
    end
    assign _166 = _137 == _151;
    assign _179 = _166 ? _178 : _165;
    assign _180 = _134 ? _179 : _165;
    assign _181 = _131 ? _165 : _180;
    assign _182 = _127 ? _181 : _165;
    assign _183 = _114 ? _182 : _165;
    assign _184 = _108 ? _165 : _183;
    assign _5 = _184;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _165 <= _163;
        else
            _165 <= _5;
    end
    assign _213 = _187[15:8];
    assign _212 = _187[23:16];
    assign _211 = _187[31:24];
    assign _214 = { _211, _212, _213, _178 };
    assign _208 = _187[7:0];
    assign _207 = _187[23:16];
    assign _206 = _187[31:24];
    assign _209 = { _206, _207, _178, _208 };
    assign _203 = _187[7:0];
    assign _202 = _187[15:8];
    assign _201 = _187[31:24];
    assign _204 = { _201, _178, _202, _203 };
    assign _198 = _187[7:0];
    assign _197 = _187[15:8];
    assign _196 = _187[23:16];
    assign _199 = { _178, _196, _197, _198 };
    assign _195 = _137 == _194;
    assign _200 = _195 ? _199 : _187;
    assign _193 = _137 == _192;
    assign _205 = _193 ? _204 : _200;
    assign _191 = _137 == _190;
    assign _210 = _191 ? _209 : _205;
    assign _189 = _137 == _188;
    assign _215 = _189 ? _214 : _210;
    assign _216 = _134 ? _215 : _187;
    assign _217 = _131 ? _187 : _216;
    assign _218 = _127 ? _217 : _187;
    assign _219 = _114 ? _218 : _187;
    assign _220 = _108 ? _187 : _219;
    assign _7 = _220;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _187 <= _185;
        else
            _187 <= _7;
    end
    assign _249 = _223[15:8];
    assign _248 = _223[23:16];
    assign _247 = _223[31:24];
    assign _250 = { _247, _248, _249, _178 };
    assign _244 = _223[7:0];
    assign _243 = _223[23:16];
    assign _242 = _223[31:24];
    assign _245 = { _242, _243, _178, _244 };
    assign _239 = _223[7:0];
    assign _238 = _223[15:8];
    assign _237 = _223[31:24];
    assign _240 = { _237, _178, _238, _239 };
    assign _234 = _223[7:0];
    assign _233 = _223[15:8];
    assign _232 = _223[23:16];
    assign _235 = { _178, _232, _233, _234 };
    assign _231 = _137 == _230;
    assign _236 = _231 ? _235 : _223;
    assign _229 = _137 == _228;
    assign _241 = _229 ? _240 : _236;
    assign _227 = _137 == _226;
    assign _246 = _227 ? _245 : _241;
    assign _225 = _137 == _224;
    assign _251 = _225 ? _250 : _246;
    assign _252 = _134 ? _251 : _223;
    assign _253 = _131 ? _223 : _252;
    assign _254 = _127 ? _253 : _223;
    assign _255 = _114 ? _254 : _223;
    assign _256 = _108 ? _223 : _255;
    assign _9 = _256;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _223 <= _221;
        else
            _223 <= _9;
    end
    assign _261 = _137 == _260;
    assign _262 = _261 ? _178 : _259;
    assign _263 = _134 ? _262 : _259;
    assign _264 = _131 ? _259 : _263;
    assign _265 = _127 ? _264 : _259;
    assign _266 = _114 ? _265 : _259;
    assign _267 = _108 ? _259 : _266;
    assign _11 = _267;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _259 <= _257;
        else
            _259 <= _11;
    end
    assign _272 = _137 == _271;
    assign _273 = _272 ? _178 : _270;
    assign _274 = _134 ? _273 : _270;
    assign _275 = _131 ? _270 : _274;
    assign _276 = _127 ? _275 : _270;
    assign _277 = _114 ? _276 : _270;
    assign _278 = _108 ? _270 : _277;
    assign _13 = _278;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _270 <= _268;
        else
            _270 <= _13;
    end
    assign _283 = _137 == _282;
    assign _284 = _283 ? _178 : _281;
    assign _285 = _134 ? _284 : _281;
    assign _286 = _131 ? _281 : _285;
    assign _287 = _127 ? _286 : _281;
    assign _288 = _114 ? _287 : _281;
    assign _289 = _108 ? _281 : _288;
    assign _15 = _289;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _281 <= _279;
        else
            _281 <= _15;
    end
    assign _300 = _292[15:8];
    assign _301 = { _300, _178 };
    assign _297 = _292[7:0];
    assign _298 = { _178, _297 };
    assign _296 = _137 == _295;
    assign _299 = _296 ? _298 : _292;
    assign _294 = _137 == _293;
    assign _302 = _294 ? _301 : _299;
    assign _303 = _134 ? _302 : _292;
    assign _304 = _131 ? _292 : _303;
    assign _305 = _127 ? _304 : _292;
    assign _306 = _114 ? _305 : _292;
    assign _307 = _108 ? _292 : _306;
    assign _17 = _307;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _292 <= _290;
        else
            _292 <= _17;
    end
    assign _318 = _310[15:8];
    assign _319 = { _318, _178 };
    assign _315 = _310[7:0];
    assign _316 = { _178, _315 };
    assign _314 = _137 == _313;
    assign _317 = _314 ? _316 : _310;
    assign _312 = _137 == _311;
    assign _320 = _312 ? _319 : _317;
    assign _321 = _134 ? _320 : _310;
    assign _322 = _131 ? _310 : _321;
    assign _323 = _127 ? _322 : _310;
    assign _324 = _114 ? _323 : _310;
    assign _325 = _108 ? _310 : _324;
    assign _19 = _325;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _310 <= _308;
        else
            _310 <= _19;
    end
    assign _328 = _137 == _327;
    assign _330 = _328 ? _329 : _326;
    assign _331 = _134 ? _326 : _330;
    assign _332 = _131 ? _326 : _331;
    assign _333 = _127 ? _332 : _326;
    assign _334 = _114 ? _333 : _326;
    assign _335 = _108 ? _326 : _334;
    assign _21 = _335;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _338 <= _336;
        else
            _338 <= _21;
    end
    assign _341 = _137 == _340;
    assign _343 = _341 ? _342 : _339;
    assign _344 = _134 ? _343 : _339;
    assign _345 = _131 ? _339 : _344;
    assign _346 = _127 ? _345 : _339;
    assign _347 = _114 ? _346 : _339;
    assign _348 = _108 ? _339 : _347;
    assign _23 = _348;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _351 <= _349;
        else
            _351 <= _23;
    end
    assign _355 = _137 == _340;
    assign _356 = _355 ? _178 : _354;
    assign _357 = _134 ? _356 : _354;
    assign _358 = _131 ? _354 : _357;
    assign _359 = _127 ? _358 : _354;
    assign _360 = _114 ? _359 : _354;
    assign _361 = _108 ? _354 : _360;
    assign _25 = _361;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _354 <= _352;
        else
            _354 <= _25;
    end
    assign _389 = _363[15:8];
    assign _388 = _363[23:16];
    assign _387 = _363[31:24];
    assign _390 = { _387, _388, _389, _178 };
    assign _384 = _363[7:0];
    assign _383 = _363[23:16];
    assign _382 = _363[31:24];
    assign _385 = { _382, _383, _178, _384 };
    assign _379 = _363[7:0];
    assign _378 = _363[15:8];
    assign _377 = _363[31:24];
    assign _380 = { _377, _178, _378, _379 };
    assign _374 = _363[7:0];
    assign _373 = _363[15:8];
    assign _372 = _363[23:16];
    assign _375 = { _178, _372, _373, _374 };
    assign _371 = _137 == _370;
    assign _376 = _371 ? _375 : _363;
    assign _369 = _137 == _368;
    assign _381 = _369 ? _380 : _376;
    assign _367 = _137 == _366;
    assign _386 = _367 ? _385 : _381;
    assign _365 = _137 == _364;
    assign _391 = _365 ? _390 : _386;
    assign _392 = _134 ? _391 : _363;
    assign _393 = _131 ? _363 : _392;
    assign _394 = _127 ? _393 : _363;
    assign _395 = _114 ? _394 : _363;
    assign _396 = _108 ? _363 : _395;
    assign _27 = _396;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _363 <= _185;
        else
            _363 <= _27;
    end
    assign _424 = _398[15:8];
    assign _423 = _398[23:16];
    assign _422 = _398[31:24];
    assign _425 = { _422, _423, _424, _178 };
    assign _419 = _398[7:0];
    assign _418 = _398[23:16];
    assign _417 = _398[31:24];
    assign _420 = { _417, _418, _178, _419 };
    assign _414 = _398[7:0];
    assign _413 = _398[15:8];
    assign _412 = _398[31:24];
    assign _415 = { _412, _178, _413, _414 };
    assign _409 = _398[7:0];
    assign _408 = _398[15:8];
    assign _407 = _398[23:16];
    assign _410 = { _178, _407, _408, _409 };
    assign _406 = _137 == _405;
    assign _411 = _406 ? _410 : _398;
    assign _404 = _137 == _403;
    assign _416 = _404 ? _415 : _411;
    assign _402 = _137 == _401;
    assign _421 = _402 ? _420 : _416;
    assign _400 = _137 == _399;
    assign _426 = _400 ? _425 : _421;
    assign _427 = _134 ? _426 : _398;
    assign _428 = _131 ? _398 : _427;
    assign _429 = _127 ? _428 : _398;
    assign _430 = _114 ? _429 : _398;
    assign _431 = _108 ? _398 : _430;
    assign _29 = _431;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _398 <= _221;
        else
            _398 <= _29;
    end
    assign _436 = _137 == _435;
    assign _437 = _436 ? _178 : _434;
    assign _438 = _134 ? _437 : _434;
    assign _439 = _131 ? _434 : _438;
    assign _440 = _127 ? _439 : _434;
    assign _441 = _114 ? _440 : _434;
    assign _442 = _108 ? _434 : _441;
    assign _31 = _442;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _434 <= _432;
        else
            _434 <= _31;
    end
    assign _447 = _137 == _446;
    assign _448 = _447 ? _178 : _445;
    assign _449 = _134 ? _448 : _445;
    assign _450 = _131 ? _445 : _449;
    assign _451 = _127 ? _450 : _445;
    assign _452 = _114 ? _451 : _445;
    assign _453 = _108 ? _445 : _452;
    assign _33 = _453;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _445 <= _443;
        else
            _445 <= _33;
    end
    assign _458 = _137 == _457;
    assign _459 = _458 ? _178 : _456;
    assign _460 = _134 ? _459 : _456;
    assign _461 = _131 ? _456 : _460;
    assign _462 = _127 ? _461 : _456;
    assign _463 = _114 ? _462 : _456;
    assign _464 = _108 ? _456 : _463;
    assign _35 = _464;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _456 <= _454;
        else
            _456 <= _35;
    end
    assign _474 = _466[15:8];
    assign _475 = { _474, _178 };
    assign _471 = _466[7:0];
    assign _472 = { _178, _471 };
    assign _470 = _137 == _469;
    assign _473 = _470 ? _472 : _466;
    assign _468 = _137 == _467;
    assign _476 = _468 ? _475 : _473;
    assign _477 = _134 ? _476 : _466;
    assign _478 = _131 ? _466 : _477;
    assign _479 = _127 ? _478 : _466;
    assign _480 = _114 ? _479 : _466;
    assign _481 = _108 ? _466 : _480;
    assign _37 = _481;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _466 <= _290;
        else
            _466 <= _37;
    end
    assign _492 = _484[15:8];
    assign _493 = { _492, _178 };
    assign _489 = _484[7:0];
    assign _490 = { _178, _489 };
    assign _488 = _137 == _487;
    assign _491 = _488 ? _490 : _484;
    assign _486 = _137 == _485;
    assign _494 = _486 ? _493 : _491;
    assign _495 = _134 ? _494 : _484;
    assign _496 = _131 ? _484 : _495;
    assign _497 = _127 ? _496 : _484;
    assign _498 = _114 ? _497 : _484;
    assign _499 = _108 ? _484 : _498;
    assign _39 = _499;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _484 <= _482;
        else
            _484 <= _39;
    end
    assign _521 = _520 ? _178 : _514;
    assign _516 = _137 == _515;
    assign _522 = _516 ? _521 : _514;
    assign _523 = _134 ? _522 : _514;
    assign _524 = _131 ? _514 : _523;
    assign _525 = _127 ? _524 : _514;
    assign _526 = _114 ? _525 : _514;
    assign _527 = _108 ? _514 : _526;
    assign _45 = _527;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _514 <= _512;
        else
            _514 <= _45;
    end
    assign _532 = { _178, _514 };
    assign _533 = _520 ? _530 : _532;
    assign _531 = _137 == _515;
    assign _534 = _531 ? _533 : _530;
    assign _535 = _134 ? _534 : _530;
    assign _536 = _131 ? _530 : _535;
    assign _537 = _127 ? _536 : _530;
    assign _538 = _114 ? _537 : _530;
    assign _539 = _108 ? _530 : _538;
    assign _46 = _539;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _530 <= _528;
        else
            _530 <= _46;
    end
    assign _594 = _584[8:8];
    assign _595 = { _594, _178 };
    assign _591 = _584[7:0];
    assign _590 = _178[0:0];
    assign _592 = { _590, _591 };
    assign _589 = _137 == _554;
    assign _593 = _589 ? _592 : _587;
    assign _588 = _137 == _552;
    assign _596 = _588 ? _595 : _593;
    assign _597 = _134 ? _596 : _587;
    assign _598 = _131 ? _587 : _597;
    assign _599 = _127 ? _598 : _587;
    assign _586 = _584 + _585;
    assign _545 = _520 ? _540 : _544;
    assign _541 = _137 == _515;
    assign _546 = _541 ? _545 : _540;
    assign _547 = _134 ? _546 : _540;
    assign _548 = _131 ? _540 : _547;
    assign _549 = _127 ? _548 : _540;
    assign _550 = _114 ? _549 : _540;
    assign _551 = _108 ? _540 : _550;
    assign _48 = _551;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _508 <= _506;
        else
            _508 <= _48;
    end
    assign _573 = ~ _544;
    assign _559 = _520 ? _558 : _557;
    assign _556 = _137 == _515;
    assign _560 = _556 ? _559 : _519;
    assign _555 = _137 == _554;
    assign _562 = _555 ? _561 : _560;
    assign _553 = _137 == _552;
    assign _564 = _553 ? _563 : _562;
    assign _565 = _134 ? _564 : _519;
    assign _566 = _131 ? _519 : _565;
    assign _567 = _127 ? _566 : _519;
    assign _568 = _114 ? _567 : _519;
    assign _570 = _108 ? _569 : _568;
    assign _49 = _570;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _519 <= _517;
        else
            _519 <= _49;
    end
    assign _520 = ~ _519;
    assign _574 = _520 ? _571 : _573;
    assign _572 = _137 == _515;
    assign _575 = _572 ? _574 : _571;
    assign _576 = _134 ? _575 : _571;
    assign _577 = _131 ? _571 : _576;
    assign _578 = _127 ? _577 : _571;
    assign _579 = _114 ? _578 : _571;
    assign _580 = _108 ? _571 : _579;
    assign _50 = _580;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _511 <= _509;
        else
            _511 <= _50;
    end
    assign _581 = _511 | _508;
    assign _587 = _581 ? _586 : _584;
    assign _600 = _114 ? _599 : _587;
    assign _601 = _108 ? _587 : _600;
    assign _51 = _601;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _584 <= _582;
        else
            _584 <= _51;
    end
    assign _622 = _610 ? _621 : _620;
    assign _623 = _119 ? _622 : _620;
    assign _616 = _119 ? _615 : _614;
    assign _617 = _612 ? _616 : _613;
    assign _618 = _131 ? _617 : _610;
    assign _619 = _127 ? _618 : _610;
    assign _620 = _114 ? _619 : _610;
    assign _624 = _607 ? _623 : _620;
    assign _626 = _108 ? _625 : _624;
    assign _54 = _626;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _610 <= _608;
        else
            _610 <= _54;
    end
    assign _639 = _610 ? _638 : _637;
    assign _640 = _119 ? _639 : _637;
    assign _633 = _119 ? _632 : _631;
    assign _634 = _612 ? _633 : _630;
    assign _635 = _131 ? _634 : _629;
    assign _636 = _127 ? _635 : _629;
    assign _637 = _114 ? _636 : _629;
    assign _641 = _607 ? _640 : _637;
    assign _643 = _108 ? _642 : _641;
    assign _55 = _643;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _629 <= _627;
        else
            _629 <= _55;
    end
    assign _807 = _744[7:4];
    assign _753 = _744[3:0];
    assign _755 = { _753, _754 };
    assign _750 = _744[6:0];
    assign _752 = { _750, gnd };
    assign _756 = _119 ? _755 : _752;
    assign _673 = _670[7:0];
    assign _671 = _670[15:8];
    assign _666 = _70[7:0];
    assign _664 = _72[7:0];
    assign _660 = _644 == _659;
    assign _662 = _660 ? _76 : _661;
    assign _658 = _644 == _657;
    assign _663 = _658 ? _74 : _662;
    assign _656 = _644 == _655;
    assign _665 = _656 ? _664 : _663;
    assign _654 = _644 == _653;
    assign _667 = _654 ? _666 : _665;
    assign _652 = _644 == _651;
    assign _672 = _652 ? _671 : _667;
    assign _650 = _644 == _649;
    assign _674 = _650 ? _673 : _672;
    assign _648 = _644 == _647;
    assign _675 = _648 ? _59 : _674;
    assign _646 = _644 == _645;
    assign _676 = _646 ? _118 : _675;
    assign _57 = _676;
    assign _611 = _178[7:7];
    assign _612 = ~ _611;
    assign _746 = _612 ? _57 : _744;
    assign _59 = sys_status;
    assign _738 = _670[7:0];
    assign _61 = sram1_rdata;
    assign _63 = sram0_rdata;
    assign _678 = _178[1:1];
    assign _677 = _137 == _554;
    assign _679 = _677 ? _678 : _544;
    assign _680 = _134 ? _679 : _544;
    assign _681 = _131 ? _544 : _680;
    assign _682 = _127 ? _681 : _544;
    assign _683 = _114 ? _682 : _544;
    assign _684 = _108 ? _544 : _683;
    assign _64 = _684;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _544 <= _542;
        else
            _544 <= _64;
    end
    assign _711 = _544 ? _61 : _63;
    assign _688 = _178[1:1];
    assign _689 = _687 ? _688 : _685;
    assign _686 = _137 == _554;
    assign _690 = _686 ? _689 : _685;
    assign _691 = _134 ? _690 : _685;
    assign _692 = _131 ? _685 : _691;
    assign _693 = _127 ? _692 : _685;
    assign _694 = _114 ? _693 : _685;
    assign _695 = _108 ? _685 : _694;
    assign _65 = _695;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _502 <= _500;
        else
            _502 <= _65;
    end
    assign _698 = _178[1:1];
    assign _699 = ~ _698;
    assign _687 = _178[7:7];
    assign _700 = _687 ? _699 : _696;
    assign _697 = _137 == _554;
    assign _701 = _697 ? _700 : _696;
    assign _702 = _134 ? _701 : _696;
    assign _703 = _131 ? _696 : _702;
    assign _704 = _127 ? _703 : _696;
    assign _705 = _114 ? _704 : _696;
    assign _706 = _108 ? _696 : _705;
    assign _66 = _706;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _505 <= _503;
        else
            _505 <= _66;
    end
    assign _707 = _505 | _502;
    assign _67 = _707;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _710 <= _708;
        else
            _710 <= _67;
    end
    assign _712 = _710 ? _711 : _670;
    assign _68 = _712;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _670 <= _668;
        else
            _670 <= _68;
    end
    assign _736 = _670[15:8];
    assign _70 = pee0_pc;
    assign _734 = _70[7:0];
    assign _72 = pee1_pc;
    assign _732 = _72[7:0];
    assign _74 = pee0_rx_dout;
    assign _76 = pee1_rx_dout;
    assign _728 = _137 == _727;
    assign _730 = _728 ? _76 : _729;
    assign _726 = _137 == _725;
    assign _731 = _726 ? _74 : _730;
    assign _724 = _137 == _723;
    assign _733 = _724 ? _732 : _731;
    assign _722 = _137 == _721;
    assign _735 = _722 ? _734 : _733;
    assign _720 = _137 == _719;
    assign _737 = _720 ? _736 : _735;
    assign _718 = _137 == _717;
    assign _739 = _718 ? _738 : _737;
    assign _716 = _137 == _715;
    assign _740 = _716 ? _59 : _739;
    assign _714 = _137 == _713;
    assign _741 = _714 ? _118 : _740;
    assign _77 = _741;
    assign _745 = _134 ? _744 : _77;
    assign _747 = _131 ? _746 : _745;
    assign _748 = _127 ? _747 : _744;
    assign _749 = _114 ? _748 : _744;
    assign _757 = _607 ? _756 : _749;
    assign _758 = _108 ? _744 : _757;
    assign _78 = _758;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _744 <= _742;
        else
            _744 <= _78;
    end
    assign _805 = _744[7:7];
    assign _806 = { _804, _805, gnd };
    assign _808 = _119 ? _807 : _806;
    assign _606 = ~ _134;
    assign _792 = _131 ? _791 : _130;
    assign _126 = _122 == _125;
    assign _760 = _122 + _759;
    assign _762 = _127 ? _761 : _760;
    assign _763 = _114 ? _762 : _122;
    assign _765 = _108 ? _764 : _763;
    assign _79 = _765;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _122 <= _120;
        else
            _122 <= _79;
    end
    assign _124 = _122 == _123;
    assign _644 = _178[6:0];
    assign _766 = _131 ? _644 : _137;
    assign _767 = _127 ? _766 : _137;
    assign _768 = _114 ? _767 : _137;
    assign _769 = _108 ? _137 : _768;
    assign _80 = _769;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _137 <= _135;
        else
            _137 <= _80;
    end
    assign _784 = _137 == _783;
    assign _785 = _784 ? _178 : _118;
    assign _176 = _169[3:0];
    assign _177 = { _176, _173 };
    assign _82 = host_io_in;
    assign _83 = _82;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _772 <= _770;
        else
            _772 <= _83;
    end
    assign _84 = _772;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _775 <= _773;
        else
            _775 <= _84;
    end
    assign _85 = _775;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _173 <= _171;
        else
            _173 <= _85;
    end
    assign _174 = _173[0:0];
    assign _776 = _114 ? _178 : _169;
    assign _777 = _108 ? _169 : _776;
    assign _86 = _777;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _169 <= _167;
        else
            _169 <= _86;
    end
    assign _170 = _169[6:0];
    assign _175 = { _170, _174 };
    assign _178 = _119 ? _177 : _175;
    assign _778 = _178[7:7];
    assign _779 = _131 ? _778 : _134;
    assign _780 = _127 ? _779 : _134;
    assign _781 = _114 ? _780 : _134;
    assign _782 = _108 ? _134 : _781;
    assign _87 = _782;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _134 <= _132;
        else
            _134 <= _87;
    end
    assign _786 = _134 ? _785 : _118;
    assign _131 = ~ _130;
    assign _787 = _131 ? _118 : _786;
    assign _788 = _127 ? _787 : _118;
    assign _789 = _114 ? _788 : _118;
    assign _790 = _108 ? _118 : _789;
    assign _88 = _790;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _118 <= _116;
        else
            _118 <= _88;
    end
    assign _119 = _118[5:5];
    assign _127 = _119 ? _126 : _124;
    assign _793 = _127 ? _792 : _130;
    assign _112 = _111[2:1];
    assign _114 = _112 == _113;
    assign _794 = _114 ? _793 : _130;
    assign _796 = _108 ? _795 : _794;
    assign _89 = _796;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _130 <= _128;
        else
            _130 <= _89;
    end
    assign _91 = host_sclk;
    assign _797 = _111[1:0];
    assign _798 = { _797, _91 };
    assign _92 = _798;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _111 <= _109;
        else
            _111 <= _92;
    end
    assign _602 = _111[2:1];
    assign _604 = _602 == _603;
    assign _605 = _604 & _130;
    assign _607 = _605 & _606;
    assign _809 = _607 ? _808 : _803;
    assign _94 = rst_n;
    assign _96 = clk;
    assign _98 = host_cs_n;
    assign _799 = _105[1:0];
    assign _800 = { _799, _98 };
    assign _99 = _800;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _105 <= _102;
        else
            _105 <= _99;
    end
    assign _106 = _105[2:2];
    assign _107 = ~ _106;
    assign _108 = ~ _107;
    assign _810 = _108 ? _803 : _809;
    assign _100 = _810;
    always @(posedge _96 or negedge _94) begin
        if (_94 == 0)
            _803 <= _801;
        else
            _803 <= _100;
    end

    /* aliases */

    /* output assignments */
    assign host_io_out = _803;
    assign host_io_oe = _629;
    assign sys_ctrl = _118;
    assign sram_addr = _584;
    assign sram_wdata = _530;
    assign sram0_we = _511;
    assign sram1_we = _508;
    assign sram0_re = _505;
    assign sram1_re = _502;
    assign pee0_cfg = _484;
    assign pee0_clkdiv = _466;
    assign pee0_lut_cfg = _456;
    assign pee0_codec_ext = _445;
    assign pee0_crc_width_ext = _434;
    assign pee0_crc_poly = _398;
    assign pee0_crc_seed = _363;
    assign pee0_tx_din = _354;
    assign pee0_tx_push = _351;
    assign pee0_rx_pop = _338;
    assign pee1_cfg = _310;
    assign pee1_clkdiv = _292;
    assign pee1_lut_cfg = _281;
    assign pee1_codec_ext = _270;
    assign pee1_crc_width_ext = _259;
    assign pee1_crc_poly = _223;
    assign pee1_crc_seed = _187;
    assign pee1_tx_din = _165;
    assign pee1_tx_push = _162;
    assign pee1_rx_pop = _149;

endmodule
module jpe_fifo (
    din,
    rst_n,
    clk,
    push,
    pop,
    clear,
    dout,
    empty,
    full
);

    input [7:0] din;
    input rst_n;
    input clk;
    input push;
    input pop;
    input clear;
    output [7:0] dout;
    output empty;
    output full;

    /* signal declarations */
    wire [7:0] _49 = 8'b00000000;
    wire [7:0] _48 = 8'b00000000;
    wire [3:0] _54 = 4'b1111;
    wire _55;
    wire [7:0] _56;
    wire [7:0] _57;
    wire [7:0] _58;
    wire [7:0] _3;
    reg [7:0] _50;
    wire [7:0] _60 = 8'b00000000;
    wire [7:0] _59 = 8'b00000000;
    wire [3:0] _62 = 4'b1110;
    wire _63;
    wire [7:0] _64;
    wire [7:0] _65;
    wire [7:0] _66;
    wire [7:0] _4;
    reg [7:0] _61;
    wire [7:0] _68 = 8'b00000000;
    wire [7:0] _67 = 8'b00000000;
    wire [3:0] _70 = 4'b1101;
    wire _71;
    wire [7:0] _72;
    wire [7:0] _73;
    wire [7:0] _74;
    wire [7:0] _5;
    reg [7:0] _69;
    wire [7:0] _76 = 8'b00000000;
    wire [7:0] _75 = 8'b00000000;
    wire [3:0] _78 = 4'b1100;
    wire _79;
    wire [7:0] _80;
    wire [7:0] _81;
    wire [7:0] _82;
    wire [7:0] _6;
    reg [7:0] _77;
    wire [7:0] _84 = 8'b00000000;
    wire [7:0] _83 = 8'b00000000;
    wire [3:0] _86 = 4'b1011;
    wire _87;
    wire [7:0] _88;
    wire [7:0] _89;
    wire [7:0] _90;
    wire [7:0] _7;
    reg [7:0] _85;
    wire [7:0] _92 = 8'b00000000;
    wire [7:0] _91 = 8'b00000000;
    wire [3:0] _94 = 4'b1010;
    wire _95;
    wire [7:0] _96;
    wire [7:0] _97;
    wire [7:0] _98;
    wire [7:0] _8;
    reg [7:0] _93;
    wire [7:0] _100 = 8'b00000000;
    wire [7:0] _99 = 8'b00000000;
    wire [3:0] _102 = 4'b1001;
    wire _103;
    wire [7:0] _104;
    wire [7:0] _105;
    wire [7:0] _106;
    wire [7:0] _9;
    reg [7:0] _101;
    wire [7:0] _108 = 8'b00000000;
    wire [7:0] _107 = 8'b00000000;
    wire [3:0] _110 = 4'b1000;
    wire _111;
    wire [7:0] _112;
    wire [7:0] _113;
    wire [7:0] _114;
    wire [7:0] _10;
    reg [7:0] _109;
    wire [7:0] _116 = 8'b00000000;
    wire [7:0] _115 = 8'b00000000;
    wire [3:0] _118 = 4'b0111;
    wire _119;
    wire [7:0] _120;
    wire [7:0] _121;
    wire [7:0] _122;
    wire [7:0] _11;
    reg [7:0] _117;
    wire [7:0] _124 = 8'b00000000;
    wire [7:0] _123 = 8'b00000000;
    wire [3:0] _126 = 4'b0110;
    wire _127;
    wire [7:0] _128;
    wire [7:0] _129;
    wire [7:0] _130;
    wire [7:0] _12;
    reg [7:0] _125;
    wire [7:0] _132 = 8'b00000000;
    wire [7:0] _131 = 8'b00000000;
    wire [3:0] _134 = 4'b0101;
    wire _135;
    wire [7:0] _136;
    wire [7:0] _137;
    wire [7:0] _138;
    wire [7:0] _13;
    reg [7:0] _133;
    wire [7:0] _140 = 8'b00000000;
    wire [7:0] _139 = 8'b00000000;
    wire [3:0] _142 = 4'b0100;
    wire _143;
    wire [7:0] _144;
    wire [7:0] _145;
    wire [7:0] _146;
    wire [7:0] _14;
    reg [7:0] _141;
    wire [7:0] _148 = 8'b00000000;
    wire [7:0] _147 = 8'b00000000;
    wire [3:0] _150 = 4'b0011;
    wire _151;
    wire [7:0] _152;
    wire [7:0] _153;
    wire [7:0] _154;
    wire [7:0] _15;
    reg [7:0] _149;
    wire [7:0] _156 = 8'b00000000;
    wire [7:0] _155 = 8'b00000000;
    wire [3:0] _158 = 4'b0010;
    wire _159;
    wire [7:0] _160;
    wire [7:0] _161;
    wire [7:0] _162;
    wire [7:0] _16;
    reg [7:0] _157;
    wire [7:0] _164 = 8'b00000000;
    wire [7:0] _163 = 8'b00000000;
    wire [3:0] _166 = 4'b0001;
    wire _167;
    wire [7:0] _168;
    wire [7:0] _169;
    wire [7:0] _170;
    wire [7:0] _17;
    reg [7:0] _165;
    wire [7:0] _177 = 8'b00000000;
    wire [7:0] _176 = 8'b00000000;
    wire [7:0] _19;
    wire [3:0] _179 = 4'b0000;
    wire [3:0] _52 = 4'b0000;
    wire [3:0] _51 = 4'b0000;
    wire [3:0] _174 = 4'b0000;
    wire [3:0] _171 = 4'b0001;
    wire [3:0] _172;
    wire [3:0] _173;
    wire [3:0] _175;
    wire [3:0] _20;
    reg [3:0] _53;
    wire _180;
    wire [7:0] _181;
    wire [7:0] _182;
    wire [7:0] _183;
    wire [7:0] _21;
    reg [7:0] _178;
    wire [3:0] _198 = 4'b0000;
    wire [3:0] _197 = 4'b0000;
    wire [3:0] _203 = 4'b0000;
    wire [3:0] _200 = 4'b0001;
    wire [3:0] _201;
    wire [4:0] _41 = 5'b00000;
    wire vdd = 1'b1;
    wire [4:0] _36 = 5'b00000;
    wire [4:0] _35 = 5'b00000;
    wire _23;
    wire _25;
    wire [4:0] _195 = 5'b00000;
    wire [4:0] _192 = 5'b00001;
    wire [4:0] _193;
    wire [4:0] _189 = 5'b00001;
    wire [4:0] _190;
    wire [1:0] _187 = 2'b01;
    wire _188;
    wire [4:0] _191;
    wire [1:0] _185 = 2'b10;
    wire [4:0] _39 = 5'b10000;
    wire _40;
    wire _43;
    wire _46;
    wire _27;
    wire _47;
    wire [1:0] _184;
    wire _186;
    wire [4:0] _194;
    wire [4:0] _196;
    wire [4:0] _28;
    reg [4:0] _38;
    wire _42;
    wire _44;
    wire _30;
    wire _45;
    wire [3:0] _202;
    wire _32;
    wire [3:0] _204;
    wire [3:0] _33;
    reg [3:0] _199;
    reg [7:0] _205;

    /* logic */
    assign _55 = _53 == _54;
    assign _56 = _55 ? _19 : _50;
    assign _57 = _47 ? _56 : _50;
    assign _58 = _32 ? _50 : _57;
    assign _3 = _58;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _50 <= _48;
        else
            _50 <= _3;
    end
    assign _63 = _53 == _62;
    assign _64 = _63 ? _19 : _61;
    assign _65 = _47 ? _64 : _61;
    assign _66 = _32 ? _61 : _65;
    assign _4 = _66;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _61 <= _59;
        else
            _61 <= _4;
    end
    assign _71 = _53 == _70;
    assign _72 = _71 ? _19 : _69;
    assign _73 = _47 ? _72 : _69;
    assign _74 = _32 ? _69 : _73;
    assign _5 = _74;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _69 <= _67;
        else
            _69 <= _5;
    end
    assign _79 = _53 == _78;
    assign _80 = _79 ? _19 : _77;
    assign _81 = _47 ? _80 : _77;
    assign _82 = _32 ? _77 : _81;
    assign _6 = _82;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _77 <= _75;
        else
            _77 <= _6;
    end
    assign _87 = _53 == _86;
    assign _88 = _87 ? _19 : _85;
    assign _89 = _47 ? _88 : _85;
    assign _90 = _32 ? _85 : _89;
    assign _7 = _90;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _85 <= _83;
        else
            _85 <= _7;
    end
    assign _95 = _53 == _94;
    assign _96 = _95 ? _19 : _93;
    assign _97 = _47 ? _96 : _93;
    assign _98 = _32 ? _93 : _97;
    assign _8 = _98;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _93 <= _91;
        else
            _93 <= _8;
    end
    assign _103 = _53 == _102;
    assign _104 = _103 ? _19 : _101;
    assign _105 = _47 ? _104 : _101;
    assign _106 = _32 ? _101 : _105;
    assign _9 = _106;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _101 <= _99;
        else
            _101 <= _9;
    end
    assign _111 = _53 == _110;
    assign _112 = _111 ? _19 : _109;
    assign _113 = _47 ? _112 : _109;
    assign _114 = _32 ? _109 : _113;
    assign _10 = _114;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _109 <= _107;
        else
            _109 <= _10;
    end
    assign _119 = _53 == _118;
    assign _120 = _119 ? _19 : _117;
    assign _121 = _47 ? _120 : _117;
    assign _122 = _32 ? _117 : _121;
    assign _11 = _122;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _117 <= _115;
        else
            _117 <= _11;
    end
    assign _127 = _53 == _126;
    assign _128 = _127 ? _19 : _125;
    assign _129 = _47 ? _128 : _125;
    assign _130 = _32 ? _125 : _129;
    assign _12 = _130;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _125 <= _123;
        else
            _125 <= _12;
    end
    assign _135 = _53 == _134;
    assign _136 = _135 ? _19 : _133;
    assign _137 = _47 ? _136 : _133;
    assign _138 = _32 ? _133 : _137;
    assign _13 = _138;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _133 <= _131;
        else
            _133 <= _13;
    end
    assign _143 = _53 == _142;
    assign _144 = _143 ? _19 : _141;
    assign _145 = _47 ? _144 : _141;
    assign _146 = _32 ? _141 : _145;
    assign _14 = _146;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _141 <= _139;
        else
            _141 <= _14;
    end
    assign _151 = _53 == _150;
    assign _152 = _151 ? _19 : _149;
    assign _153 = _47 ? _152 : _149;
    assign _154 = _32 ? _149 : _153;
    assign _15 = _154;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _149 <= _147;
        else
            _149 <= _15;
    end
    assign _159 = _53 == _158;
    assign _160 = _159 ? _19 : _157;
    assign _161 = _47 ? _160 : _157;
    assign _162 = _32 ? _157 : _161;
    assign _16 = _162;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _157 <= _155;
        else
            _157 <= _16;
    end
    assign _167 = _53 == _166;
    assign _168 = _167 ? _19 : _165;
    assign _169 = _47 ? _168 : _165;
    assign _170 = _32 ? _165 : _169;
    assign _17 = _170;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _165 <= _163;
        else
            _165 <= _17;
    end
    assign _19 = din;
    assign _172 = _53 + _171;
    assign _173 = _47 ? _172 : _53;
    assign _175 = _32 ? _174 : _173;
    assign _20 = _175;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _53 <= _51;
        else
            _53 <= _20;
    end
    assign _180 = _53 == _179;
    assign _181 = _180 ? _19 : _178;
    assign _182 = _47 ? _181 : _178;
    assign _183 = _32 ? _178 : _182;
    assign _21 = _183;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _178 <= _176;
        else
            _178 <= _21;
    end
    assign _201 = _199 + _200;
    assign _23 = rst_n;
    assign _25 = clk;
    assign _193 = _38 + _192;
    assign _190 = _38 - _189;
    assign _188 = _184 == _187;
    assign _191 = _188 ? _190 : _38;
    assign _40 = _38 == _39;
    assign _43 = ~ _40;
    assign _46 = _43 | _45;
    assign _27 = push;
    assign _47 = _27 & _46;
    assign _184 = { _47, _45 };
    assign _186 = _184 == _185;
    assign _194 = _186 ? _193 : _191;
    assign _196 = _32 ? _195 : _194;
    assign _28 = _196;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _38 <= _35;
        else
            _38 <= _28;
    end
    assign _42 = _38 == _41;
    assign _44 = ~ _42;
    assign _30 = pop;
    assign _45 = _30 & _44;
    assign _202 = _45 ? _201 : _199;
    assign _32 = clear;
    assign _204 = _32 ? _203 : _202;
    assign _33 = _204;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _199 <= _197;
        else
            _199 <= _33;
    end
    always @* begin
        case (_199)
        0: _205 <= _178;
        1: _205 <= _165;
        2: _205 <= _157;
        3: _205 <= _149;
        4: _205 <= _141;
        5: _205 <= _133;
        6: _205 <= _125;
        7: _205 <= _117;
        8: _205 <= _109;
        9: _205 <= _101;
        10: _205 <= _93;
        11: _205 <= _85;
        12: _205 <= _77;
        13: _205 <= _69;
        14: _205 <= _61;
        default: _205 <= _50;
        endcase
    end

    /* aliases */

    /* output assignments */
    assign dout = _205;
    assign empty = _42;
    assign full = _40;

endmodule
module tt_um_jpe30 (
    uio_in,
    ui_in,
    ena,
    rst_n,
    clk,
    uo_out,
    uio_out,
    uio_oe
);

    input [7:0] uio_in;
    input [7:0] ui_in;
    input ena;
    input rst_n;
    input clk;
    output [7:0] uo_out;
    output [7:0] uio_out;
    output [7:0] uio_oe;

    /* signal declarations */
    wire [3:0] _205;
    wire [7:0] _206;
    wire [3:0] _211;
    wire [1:0] _210;
    wire [1:0] _208;
    wire [7:0] _212;
    wire _287;
    wire [2:0] _286;
    wire [5:0] _207;
    wire [2:0] _285;
    wire [7:0] _213;
    wire [7:0] _3;
    wire _201;
    wire _196;
    wire [7:0] _195;
    wire _186;
    wire _187;
    wire [1:0] _204;
    wire [1:0] _4;
    wire _184;
    wire _185;
    wire _188;
    wire _181 = 1'b0;
    wire _180 = 1'b0;
    wire _179;
    reg _182;
    wire _178;
    wire [1:0] _183;
    wire [1:0] _176;
    wire [7:0] _177;
    wire [31:0] _175;
    wire [31:0] _174;
    wire [7:0] _173;
    wire [7:0] _172;
    wire [7:0] _171;
    wire [15:0] _170;
    wire [15:0] _169;
    wire _168;
    wire _166;
    wire [15:0] _5;
    wire [15:0] _237 = 16'b0000000000000000;
    wire [15:0] _236 = 16'b0000000000000000;
    wire [8:0] _235 = 9'b000000000;
    wire [15:0] _233 = 16'b1111111111111111;
    wire [15:0] _214;
    wire [15:0] _6;
    wire [15:0] _232;
    wire [8:0] _215;
    wire [8:0] _7;
    wire [8:0] _216;
    wire [8:0] _8;
    wire [8:0] _228;
    wire [8:0] _230;
    wire _225;
    wire _223;
    wire _217;
    wire _9;
    wire _224;
    wire _226;
    wire _221;
    wire _218;
    wire _10;
    wire _219;
    wire _11;
    wire _220;
    wire _222;
    wire _227;
    wire [15:0] _239;
    wire [15:0] _12;
    wire [15:0] _13;
    wire [8:0] _240;
    wire [8:0] _14;
    wire [8:0] _241;
    wire [8:0] _15;
    wire _79;
    wire _78;
    wire [1:0] _72 = 2'b00;
    wire [1:0] _71;
    wire _73;
    wire _77;
    wire _242;
    wire _16;
    wire _243;
    wire _17;
    wire _63;
    wire _244;
    wire _18;
    wire [7:0] _245;
    wire [7:0] _19;
    wire _154;
    wire _152;
    wire _246;
    wire _20;
    wire [7:0] _247;
    wire [7:0] _21;
    wire [7:0] _191;
    wire [7:0] _192;
    wire _151;
    wire _190;
    wire _189;
    wire [9:0] _194;
    wire _248;
    wire _22;
    wire _149;
    wire _249;
    wire _23;
    wire _147;
    wire _146;
    wire _148;
    wire _150;
    wire _153;
    wire _155;
    wire _156;
    wire _145;
    wire _157;
    wire [7:0] _250;
    wire [7:0] _24;
    wire _251;
    wire _25;
    wire _144;
    wire [9:0] _159;
    wire _160;
    wire _143;
    wire _252;
    wire _26;
    wire [7:0] _253;
    wire [7:0] _27;
    wire [7:0] _138;
    wire [7:0] _139;
    wire _133;
    wire _134;
    wire _131;
    wire _132;
    wire _135;
    wire _129;
    wire _126;
    wire _254;
    wire _28;
    wire _124;
    wire _128;
    wire _198;
    wire [7:0] _255;
    wire [7:0] _29;
    wire _256;
    wire _30;
    wire _197;
    wire [9:0] _200;
    wire _257;
    wire _31;
    wire _122;
    wire _121;
    wire _123;
    wire _125;
    wire _127;
    wire _130;
    wire _136;
    wire _120;
    wire _137;
    wire _119;
    wire [9:0] _141;
    wire [7:0] _142;
    wire _116;
    wire _117;
    wire [1:0] _163;
    wire [1:0] _32;
    wire _114;
    wire _115;
    wire _118;
    wire [1:0] _75 = 2'b00;
    wire [1:0] _74;
    wire _76;
    wire _111 = 1'b0;
    wire _110 = 1'b0;
    wire _109;
    reg _112;
    wire _108;
    wire [1:0] _113;
    wire [2:0] _106;
    wire [5:0] _103 = 6'b000000;
    wire [5:0] _102 = 6'b000000;
    wire [5:0] _100 = 6'b000000;
    wire [5:0] _99 = 6'b000000;
    wire [5:0] _98;
    reg [5:0] _101;
    reg [5:0] _104;
    wire [2:0] _105;
    wire [3:0] _69 = 4'b0000;
    wire [3:0] _68 = 4'b0000;
    wire [3:0] _66 = 4'b0000;
    wire [3:0] _65 = 4'b0000;
    wire [3:0] _64;
    reg [3:0] _67;
    reg [3:0] _70;
    wire [1:0] _97;
    wire [7:0] _107;
    wire [15:0] _278 = 16'b0000000000000000;
    wire [15:0] _277 = 16'b0000000000000000;
    wire [8:0] _276 = 9'b000000000;
    wire gnd = 1'b0;
    wire [15:0] _275 = 16'b1111111111111111;
    wire [15:0] _231;
    wire [15:0] _258;
    wire [15:0] _33;
    wire [15:0] _274;
    wire [8:0] _229;
    wire [8:0] _259;
    wire [8:0] _34;
    wire [8:0] _260;
    wire [8:0] _35;
    wire [8:0] _272;
    wire [8:0] _273;
    wire _269;
    wire _267;
    wire _261;
    wire _36;
    wire _268;
    wire _270;
    wire _265;
    wire _262;
    wire _37;
    wire _263;
    wire _38;
    wire _264;
    wire _266;
    wire _271;
    wire [15:0] _280;
    wire [15:0] _39;
    wire [31:0] _96;
    wire [31:0] _95;
    wire [7:0] _94;
    wire [7:0] _93;
    wire [7:0] _92;
    wire [15:0] _91;
    wire [15:0] _90;
    wire _89;
    wire _86;
    wire _87;
    wire _84;
    wire _85;
    wire _88;
    wire [73:0] _162;
    wire _281;
    wire _40;
    wire [7:0] _80;
    wire [7:0] _42;
    wire [3:0] _62;
    wire _61;
    wire _59;
    wire [7:0] _44;
    wire _58;
    wire _60;
    wire [304:0] _82;
    wire [7:0] _83;
    wire _164;
    wire _46;
    wire _165;
    wire _167;
    wire [1:0] _54 = 2'b00;
    wire [1:0] _53 = 2'b00;
    wire _48;
    wire vdd = 1'b1;
    wire _282;
    wire [1:0] _283;
    wire [1:0] _49;
    reg [1:0] _56;
    wire _57;
    wire _51;
    wire [73:0] _203;
    wire [5:0] _209;
    wire _284;
    wire [7:0] _288;

    /* logic */
    assign _205 = _82[7:4];
    assign _206 = { _163, _204, _205 };
    assign _211 = _82[3:0];
    assign _210 = _209[5:4];
    assign _208 = _207[5:4];
    assign _212 = { _208, _210, _211 };
    assign _287 = _244 | _281;
    assign _286 = _209[2:0];
    assign _207 = _162[42:37];
    assign _285 = _207[2:0];
    assign _213 = _162[62:55];
    assign _3 = _213;
    assign _201 = _200[9:9];
    assign _196 = _194[8:8];
    assign _195 = _194[7:0];
    assign _186 = _70[0:0];
    assign _187 = ~ _186;
    assign _204 = _203[44:43];
    assign _4 = _204;
    assign _184 = _4[0:0];
    assign _185 = ~ _184;
    assign _188 = _185 & _187;
    assign _179 = _104[0:0];
    always @(posedge _51 or negedge _57) begin
        if (_57 == 0)
            _182 <= _180;
        else
            _182 <= _179;
    end
    assign _178 = _104[0:0];
    assign _183 = { _178, _182 };
    assign _176 = _70[1:0];
    assign _177 = { _176, _104 };
    assign _175 = _82[164:133];
    assign _174 = _82[132:101];
    assign _173 = _82[100:93];
    assign _172 = _82[92:85];
    assign _171 = _82[84:77];
    assign _170 = _82[76:61];
    assign _169 = _82[60:45];
    assign _168 = _83[2:2];
    assign _166 = ~ _86;
    assign _5 = _39;
    assign _214 = _203[36:21];
    assign _6 = _214;
    assign _232 = _86 ? _231 : _6;
    assign _215 = _203[20:12];
    assign _7 = _215;
    assign _216 = _203[9:1];
    assign _8 = _216;
    assign _228 = _11 ? _7 : _8;
    assign _230 = _86 ? _229 : _228;
    assign _225 = _82[43:43];
    assign _223 = ~ _10;
    assign _217 = _203[0:0];
    assign _9 = _217;
    assign _224 = _11 ? _223 : _9;
    assign _226 = _86 ? _225 : _224;
    assign _221 = _82[41:41];
    assign _218 = _203[11:11];
    assign _10 = _218;
    assign _219 = _203[10:10];
    assign _11 = _219;
    assign _220 = _11 & _10;
    assign _222 = _86 ? _221 : _220;
    assign _227 = _222 | _226;
    RM_IHPSG13_1P_512x16_c2_bm_bist
        u_sram0
        ( .A_CLK(_51), .A_MEN(_227), .A_WEN(_222), .A_REN(_226), .A_ADDR(_230), .A_DIN(_232), .A_DLY(vdd), .A_BM(_233), .A_BIST_CLK(gnd), .A_BIST_EN(gnd), .A_BIST_MEN(gnd), .A_BIST_WEN(gnd), .A_BIST_REN(gnd), .A_BIST_ADDR(_235), .A_BIST_DIN(_236), .A_BIST_BM(_237), .A_DOUT(_239[15:0]) );
    assign _12 = _239;
    assign _13 = _12;
    assign _240 = _162[73:65];
    assign _14 = _240;
    assign _241 = _203[73:65];
    assign _15 = _241;
    assign _79 = ~ _31;
    assign _78 = ~ _23;
    assign _71 = _70[1:0];
    assign _73 = _71 == _72;
    assign _77 = _73 | _76;
    assign _242 = _162[64:64];
    assign _16 = _242;
    assign _243 = _203[64:64];
    assign _17 = _243;
    assign _63 = _17 | _16;
    assign _244 = _203[63:63];
    assign _18 = _244;
    assign _245 = _203[62:55];
    assign _19 = _245;
    assign _154 = ~ _145;
    assign _152 = ~ _151;
    assign _246 = _203[45:45];
    assign _20 = _246;
    assign _247 = _159[7:0];
    assign _21 = _247;
    assign _191 = _82[172:165];
    assign _192 = _156 ? _21 : _191;
    assign _151 = _82[173:173];
    assign _190 = _151 | _156;
    assign _189 = _83[2:2];
    jpe_fifo
        u_pee0_tx_fifo
        ( .clk(_51), .rst_n(_57), .clear(_189), .push(_190), .din(_192), .pop(_20), .full(_194[9:9]), .empty(_194[8:8]), .dout(_194[7:0]) );
    assign _248 = _194[9:9];
    assign _22 = _248;
    assign _149 = ~ _22;
    assign _249 = _159[8:8];
    assign _23 = _249;
    assign _147 = ~ _23;
    assign _146 = _83[7:7];
    assign _148 = _146 & _147;
    assign _150 = _148 & _149;
    assign _153 = _150 & _152;
    assign _155 = _153 & _154;
    assign _156 = _155 & _135;
    assign _145 = _82[304:304];
    assign _157 = _145 | _156;
    assign _250 = _162[53:46];
    assign _24 = _250;
    assign _251 = _162[54:54];
    assign _25 = _251;
    assign _144 = _83[3:3];
    jpe_fifo
        u_pee1_rx_fifo
        ( .clk(_51), .rst_n(_57), .clear(_144), .push(_25), .din(_24), .pop(_157), .full(_159[9:9]), .empty(_159[8:8]), .dout(_159[7:0]) );
    assign _160 = _159[9:9];
    assign _143 = _141[8:8];
    assign _252 = _162[45:45];
    assign _26 = _252;
    assign _253 = _200[7:0];
    assign _27 = _253;
    assign _138 = _82[302:295];
    assign _139 = _136 ? _27 : _138;
    assign _133 = _83[3:3];
    assign _134 = ~ _133;
    assign _131 = _83[2:2];
    assign _132 = ~ _131;
    assign _135 = _132 & _134;
    assign _129 = ~ _128;
    assign _126 = ~ _120;
    assign _254 = _141[9:9];
    assign _28 = _254;
    assign _124 = ~ _28;
    assign _128 = _82[174:174];
    assign _198 = _128 | _136;
    assign _255 = _203[53:46];
    assign _29 = _255;
    assign _256 = _203[54:54];
    assign _30 = _256;
    assign _197 = _83[2:2];
    jpe_fifo
        u_pee0_rx_fifo
        ( .clk(_51), .rst_n(_57), .clear(_197), .push(_30), .din(_29), .pop(_198), .full(_200[9:9]), .empty(_200[8:8]), .dout(_200[7:0]) );
    assign _257 = _200[8:8];
    assign _31 = _257;
    assign _122 = ~ _31;
    assign _121 = _83[6:6];
    assign _123 = _121 & _122;
    assign _125 = _123 & _124;
    assign _127 = _125 & _126;
    assign _130 = _127 & _129;
    assign _136 = _130 & _135;
    assign _120 = _82[303:303];
    assign _137 = _120 | _136;
    assign _119 = _83[3:3];
    jpe_fifo
        u_pee1_tx_fifo
        ( .clk(_51), .rst_n(_57), .clear(_119), .push(_137), .din(_139), .pop(_26), .full(_141[9:9]), .empty(_141[8:8]), .dout(_141[7:0]) );
    assign _142 = _141[7:0];
    assign _116 = _70[2:2];
    assign _117 = ~ _116;
    assign _163 = _162[44:43];
    assign _32 = _163;
    assign _114 = _32[0:0];
    assign _115 = ~ _114;
    assign _118 = _115 & _117;
    assign _74 = _70[3:2];
    assign _76 = _74 == _75;
    assign _109 = _104[3:3];
    always @(posedge _51 or negedge _57) begin
        if (_57 == 0)
            _112 <= _110;
        else
            _112 <= _109;
    end
    assign _108 = _104[3:3];
    assign _113 = { _108, _112 };
    assign _106 = _104[5:3];
    assign _98 = _44[7:2];
    always @(posedge _51 or negedge _57) begin
        if (_57 == 0)
            _101 <= _99;
        else
            _101 <= _98;
    end
    always @(posedge _51 or negedge _57) begin
        if (_57 == 0)
            _104 <= _102;
        else
            _104 <= _101;
    end
    assign _105 = _104[2:0];
    assign _64 = _42[7:4];
    always @(posedge _51 or negedge _57) begin
        if (_57 == 0)
            _67 <= _65;
        else
            _67 <= _64;
    end
    always @(posedge _51 or negedge _57) begin
        if (_57 == 0)
            _70 <= _68;
        else
            _70 <= _67;
    end
    assign _97 = _70[3:2];
    assign _107 = { _97, _105, _106 };
    assign _231 = _82[40:25];
    assign _258 = _162[36:21];
    assign _33 = _258;
    assign _274 = _86 ? _231 : _33;
    assign _229 = _82[24:16];
    assign _259 = _162[20:12];
    assign _34 = _259;
    assign _260 = _162[9:1];
    assign _35 = _260;
    assign _272 = _38 ? _34 : _35;
    assign _273 = _86 ? _229 : _272;
    assign _269 = _82[44:44];
    assign _267 = ~ _37;
    assign _261 = _162[0:0];
    assign _36 = _261;
    assign _268 = _38 ? _267 : _36;
    assign _270 = _86 ? _269 : _268;
    assign _265 = _82[42:42];
    assign _262 = _162[11:11];
    assign _37 = _262;
    assign _263 = _162[10:10];
    assign _38 = _263;
    assign _264 = _38 & _37;
    assign _266 = _86 ? _265 : _264;
    assign _271 = _266 | _270;
    RM_IHPSG13_1P_512x16_c2_bm_bist
        u_sram1
        ( .A_CLK(_51), .A_MEN(_271), .A_WEN(_266), .A_REN(_270), .A_ADDR(_273), .A_DIN(_274), .A_DLY(vdd), .A_BM(_275), .A_BIST_CLK(gnd), .A_BIST_EN(gnd), .A_BIST_MEN(gnd), .A_BIST_WEN(gnd), .A_BIST_REN(gnd), .A_BIST_ADDR(_276), .A_BIST_DIN(_277), .A_BIST_BM(_278), .A_DOUT(_280[15:0]) );
    assign _39 = _280;
    assign _96 = _82[294:263];
    assign _95 = _82[262:231];
    assign _94 = _82[230:223];
    assign _93 = _82[222:215];
    assign _92 = _82[214:207];
    assign _91 = _82[206:191];
    assign _90 = _82[190:175];
    assign _89 = _83[3:3];
    assign _86 = _83[4:4];
    assign _87 = ~ _86;
    assign _84 = _83[1:1];
    assign _85 = _46 & _84;
    assign _88 = _85 & _87;
    jpe_pee
        u_pee1
        ( .clk(_51), .rst_n(_57), .run_en(_88), .soft_rst(_89), .cfg_reg(_90), .clkdiv_inc(_91), .lut_cfg(_92), .codec_ext(_93), .crc_width_ext(_94), .crc_poly(_95), .crc_seed(_96), .sram_dout(_39), .pins_in(_107), .rx_hist_pair(_113), .se0_detect(_76), .bus_collision(_118), .tx_fifo_dout(_142), .tx_fifo_empty(_143), .rx_fifo_full(_160), .mbox_in(_19), .pc_dbg(_162[73:65]), .stack_ovf(_162[64:64]), .irq_out(_162[63:63]), .mbox_out(_162[62:55]), .rx_fifo_push(_162[54:54]), .rx_fifo_din(_162[53:46]), .tx_fifo_pop(_162[45:45]), .pins_oe(_162[44:43]), .pins_out(_162[42:37]), .sram_data_wdata(_162[36:21]), .sram_data_addr(_162[20:12]), .sram_data_we(_162[11:11]), .sram_data_req(_162[10:10]), .sram_addr(_162[9:1]), .sram_ren(_162[0:0]) );
    assign _281 = _162[63:63];
    assign _40 = _281;
    assign _80 = { _40, _18, _63, _77, _78, _79, _28, _22 };
    assign _42 = uio_in;
    assign _62 = _42[3:0];
    assign _61 = _44[1:1];
    assign _59 = ~ _46;
    assign _44 = ui_in;
    assign _58 = _44[0:0];
    assign _60 = _58 | _59;
    jpe_host
        u_host
        ( .clk(_51), .rst_n(_57), .host_cs_n(_60), .host_sclk(_61), .host_io_in(_62), .sys_status(_80), .pee0_pc(_15), .pee1_pc(_14), .sram0_rdata(_13), .sram1_rdata(_5), .pee0_rx_dout(_27), .pee1_rx_dout(_21), .pee1_rx_pop(_82[304:304]), .pee1_tx_push(_82[303:303]), .pee1_tx_din(_82[302:295]), .pee1_crc_seed(_82[294:263]), .pee1_crc_poly(_82[262:231]), .pee1_crc_width_ext(_82[230:223]), .pee1_codec_ext(_82[222:215]), .pee1_lut_cfg(_82[214:207]), .pee1_clkdiv(_82[206:191]), .pee1_cfg(_82[190:175]), .pee0_rx_pop(_82[174:174]), .pee0_tx_push(_82[173:173]), .pee0_tx_din(_82[172:165]), .pee0_crc_seed(_82[164:133]), .pee0_crc_poly(_82[132:101]), .pee0_crc_width_ext(_82[100:93]), .pee0_codec_ext(_82[92:85]), .pee0_lut_cfg(_82[84:77]), .pee0_clkdiv(_82[76:61]), .pee0_cfg(_82[60:45]), .sram1_re(_82[44:44]), .sram0_re(_82[43:43]), .sram1_we(_82[42:42]), .sram0_we(_82[41:41]), .sram_wdata(_82[40:25]), .sram_addr(_82[24:16]), .sys_ctrl(_82[15:8]), .host_io_oe(_82[7:4]), .host_io_out(_82[3:0]) );
    assign _83 = _82[15:8];
    assign _164 = _83[0:0];
    assign _46 = ena;
    assign _165 = _46 & _164;
    assign _167 = _165 & _166;
    assign _48 = rst_n;
    assign _282 = _56[0:0];
    assign _283 = { _282, vdd };
    assign _49 = _283;
    always @(posedge _51 or negedge _48) begin
        if (_48 == 0)
            _56 <= _53;
        else
            _56 <= _49;
    end
    assign _57 = _56[1:1];
    assign _51 = clk;
    jpe_pee
        u_pee0
        ( .clk(_51), .rst_n(_57), .run_en(_167), .soft_rst(_168), .cfg_reg(_169), .clkdiv_inc(_170), .lut_cfg(_171), .codec_ext(_172), .crc_width_ext(_173), .crc_poly(_174), .crc_seed(_175), .sram_dout(_12), .pins_in(_177), .rx_hist_pair(_183), .se0_detect(_73), .bus_collision(_188), .tx_fifo_dout(_195), .tx_fifo_empty(_196), .rx_fifo_full(_201), .mbox_in(_3), .pc_dbg(_203[73:65]), .stack_ovf(_203[64:64]), .irq_out(_203[63:63]), .mbox_out(_203[62:55]), .rx_fifo_push(_203[54:54]), .rx_fifo_din(_203[53:46]), .tx_fifo_pop(_203[45:45]), .pins_oe(_203[44:43]), .pins_out(_203[42:37]), .sram_data_wdata(_203[36:21]), .sram_data_addr(_203[20:12]), .sram_data_we(_203[11:11]), .sram_data_req(_203[10:10]), .sram_addr(_203[9:1]), .sram_ren(_203[0:0]) );
    assign _209 = _203[42:37];
    assign _284 = _209[3:3];
    assign _288 = { _284, _285, _286, _287 };

    /* aliases */

    /* output assignments */
    assign uo_out = _288;
    assign uio_out = _212;
    assign uio_oe = _206;

endmodule
