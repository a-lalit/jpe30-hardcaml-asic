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
    wire [6:0] _753 = 7'b0000001;
    wire [6:0] _754;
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
    wire [6:0] _755;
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
    wire [8:0] _880 = 9'b000000000;
    wire [8:0] _875 = 9'b000000001;
    wire [8:0] _876;
    wire [8:0] _872 = 9'b000000001;
    wire [8:0] _873;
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
    wire [8:0] _874;
    wire [8:0] _877;
    wire [8:0] _878;
    wire [8:0] _879;
    wire [8:0] _881;
    wire [8:0] _28;
    reg [8:0] _89;
    wire _1286;
    wire [2:0] _275 = 3'b000;
    wire [2:0] _101 = 3'b000;
    wire [2:0] _100 = 3'b000;
    wire [2:0] _1282 = 3'b000;
    wire [2:0] _1278 = 3'b001;
    wire [2:0] _1279;
    wire [2:0] _1273 = 3'b000;
    wire [2:0] _1271 = 3'b000;
    wire _1269;
    wire [1:0] _1268 = 2'b00;
    wire [2:0] _1270;
    wire [1:0] _1266;
    wire [2:0] _1267;
    wire [2:0] _555;
    wire [1:0] _548;
    reg [2:0] _1272;
    wire [2:0] _1264 = 3'b000;
    wire _1265;
    wire [2:0] _1274;
    wire [2:0] _1275;
    wire [2:0] _1276;
    wire [2:0] _1277;
    wire [2:0] _1280;
    wire [16:0] _95 = 17'b00000000000000000;
    wire [16:0] _94 = 17'b00000000000000000;
    wire [16:0] _1262 = 17'b00000000000000000;
    wire [16:0] _1254 = 17'b01000000000000000;
    wire [2:0] _1252 = 3'b001;
    wire _1253;
    wire [16:0] _1255;
    wire [16:0] _1250 = 17'b01000000000000000;
    wire [15:0] _31;
    wire [16:0] _1248;
    wire [15:0] _1246;
    wire [16:0] _1247;
    wire [16:0] _1249;
    wire _1242;
    wire _1241;
    wire _1243;
    wire _1239;
    wire _1238;
    wire _1240;
    wire _1244;
    wire _1237;
    wire _1245;
    wire [16:0] _1251;
    wire _1236;
    wire [16:0] _1256;
    wire [16:0] _1257;
    wire [16:0] _1258;
    wire _107 = 1'b0;
    wire _106 = 1'b0;
    wire _1234 = 1'b0;
    wire _1230 = 1'b0;
    wire _1224 = 1'b1;
    wire _1223;
    wire _1225;
    wire _1226;
    wire _1222;
    wire _1227;
    wire _1228;
    wire _110 = 1'b0;
    wire _109 = 1'b0;
    wire _1220 = 1'b0;
    wire _1216 = 1'b1;
    wire _1214 = 1'b1;
    wire _1209 = 1'b0;
    wire _1210;
    wire _1211;
    wire _1206 = 1'b0;
    wire [2:0] _855 = 3'b100;
    wire _1205;
    wire _1207;
    wire _1201 = 1'b0;
    wire [2:0] _850 = 3'b110;
    wire _1200;
    wire _1202;
    wire _1198 = 1'b0;
    wire [2:0] _744 = 3'b110;
    wire [2:0] _743;
    wire _745;
    wire _1199;
    wire _1203;
    wire _1194 = 1'b0;
    wire [1:0] _806 = 2'b00;
    wire [1:0] _217 = 2'b00;
    wire [1:0] _216 = 2'b00;
    wire [1:0] _1172 = 2'b00;
    wire [1:0] _1161 = 2'b01;
    wire [1:0] _1162;
    wire _786;
    wire [1:0] _1163;
    wire [1:0] _219 = 2'b10;
    wire _220;
    wire _215;
    wire _221;
    wire [1:0] _1164;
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
    wire [7:0] _1143 = 8'b00000001;
    wire [7:0] _1144;
    wire [7:0] _1139 = 8'b00000000;
    wire _1140;
    wire _1141;
    wire [2:0] _1137 = 3'b010;
    wire _1138;
    wire _1142;
    wire [7:0] _1145;
    wire [2:0] _1133 = 3'b010;
    wire _1134;
    wire [7:0] _1135;
    wire _907;
    wire _906;
    wire _905;
    wire _904;
    wire _903;
    wire _902;
    wire _901;
    wire _900;
    wire [7:0] _908;
    wire [7:0] _898 = 8'b00000001;
    wire [7:0] _899;
    wire [7:0] _896 = 8'b00000001;
    wire [7:0] _897;
    wire [7:0] _895;
    wire [7:0] _894;
    wire [7:0] _893;
    wire [7:0] _891 = 8'b00000000;
    wire [7:0] _890;
    wire [7:0] _261 = 8'b00000000;
    wire [7:0] _260 = 8'b00000000;
    wire [6:0] _953;
    wire [7:0] _954;
    wire [6:0] _951;
    wire [7:0] _952;
    wire [7:0] _955;
    wire [7:0] _947;
    wire [1:0] _35;
    wire [5:0] _944;
    wire [7:0] _945;
    wire [6:0] _940;
    wire _939;
    wire [7:0] _941;
    wire _937;
    wire [6:0] _936;
    wire [7:0] _938;
    wire [7:0] _942;
    wire [2:0] _932 = 3'b111;
    wire _933;
    wire [7:0] _934;
    wire [2:0] _930 = 3'b110;
    wire _931;
    wire [7:0] _935;
    wire [2:0] _928 = 3'b101;
    wire _929;
    wire [7:0] _943;
    wire [2:0] _926 = 3'b100;
    wire _927;
    wire [7:0] _946;
    wire [2:0] _924 = 3'b011;
    wire _925;
    wire [7:0] _948;
    wire [2:0] _922 = 3'b010;
    wire _923;
    wire [7:0] _949;
    wire [2:0] _920 = 3'b001;
    wire _921;
    wire [7:0] _950;
    wire [2:0] _918 = 3'b000;
    wire [2:0] _917;
    wire _919;
    wire [7:0] _956;
    wire _913;
    wire _912;
    wire _914;
    wire _915;
    wire _916;
    wire [7:0] _957;
    wire [2:0] _885 = 3'b010;
    wire _886;
    wire [7:0] _910;
    wire _884;
    wire [7:0] _911;
    wire _883;
    wire [7:0] _958;
    wire [7:0] _959;
    wire [7:0] _960;
    wire [7:0] _961;
    wire [7:0] _962;
    wire [7:0] _963;
    wire [7:0] _964;
    wire [7:0] _36;
    reg [7:0] _262;
    wire [7:0] _205 = 8'b00000000;
    wire [7:0] _204 = 8'b00000000;
    wire [7:0] _1108 = 8'b00000001;
    wire [7:0] _1109;
    wire [7:0] _1104 = 8'b00000000;
    wire _1105;
    wire _1106;
    wire [2:0] _1102 = 3'b100;
    wire _1103;
    wire _1107;
    wire [7:0] _1110;
    wire [7:0] _333 = 8'b00000000;
    wire [7:0] _332 = 8'b00000000;
    wire [7:0] _1078;
    wire [6:0] _1071;
    wire [7:0] _1072;
    wire gnd = 1'b0;
    wire [6:0] _1069;
    wire [7:0] _1070;
    wire [7:0] _1073;
    wire _1065;
    wire _1063;
    wire _1064;
    wire _1066;
    wire _833;
    wire _831;
    wire [2:0] _826 = 3'b011;
    wire _827;
    wire _828;
    wire _829;
    wire _830;
    wire _832;
    wire _834;
    wire _1067;
    wire _1068;
    wire [7:0] _1074;
    wire [7:0] _38;
    wire _1058;
    wire [7:0] _1059;
    wire [7:0] _40;
    wire [7:0] _1055;
    wire [7:0] _1053;
    wire [7:0] _1051;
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
    wire _977 = 1'b0;
    wire _968;
    wire _969;
    wire _970;
    wire _965;
    wire _971;
    wire _972;
    wire _973;
    wire _974;
    wire _975;
    wire _976;
    wire _978;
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
    wire _1001 = 1'b0;
    wire _967;
    wire _992;
    wire _993;
    wire _994;
    wire _988;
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
    wire _989;
    wire _990;
    wire _984;
    wire [2:0] _982 = 3'b011;
    wire _983;
    wire _985;
    wire _981;
    wire _986;
    wire _980;
    wire _991;
    wire _979;
    wire _995;
    wire _996;
    wire _997;
    wire _998;
    wire _999;
    wire _1000;
    wire _1002;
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
    wire _1024 = 1'b0;
    wire _1015;
    wire _1016;
    wire _966;
    wire _1017;
    wire _1011;
    wire _1012;
    wire _987;
    wire _1013;
    wire _1008;
    wire [2:0] _1006 = 3'b100;
    wire [2:0] _737;
    wire _1007;
    wire _1009;
    wire [2:0] _732 = 3'b111;
    wire _1005;
    wire _1010;
    wire _1004;
    wire _1014;
    wire [2:0] _882 = 3'b010;
    wire _1003;
    wire _1018;
    wire _1019;
    wire _1020;
    wire _1021;
    wire _1022;
    wire _1023;
    wire _1025;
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
    wire [31:0] _889;
    wire [7:0] _1049;
    wire [7:0] _1047 = 8'b00000000;
    wire [2:0] _1045 = 3'b111;
    wire _1046;
    wire [7:0] _1048;
    wire [2:0] _1043 = 3'b101;
    wire _1044;
    wire [7:0] _1050;
    wire [2:0] _1041 = 3'b100;
    wire _1042;
    wire [7:0] _1052;
    wire [2:0] _1039 = 3'b011;
    wire _1040;
    wire [7:0] _1054;
    wire [2:0] _1037 = 3'b010;
    wire _1038;
    wire [7:0] _1056;
    wire [2:0] _1035 = 3'b001;
    wire _1036;
    wire [7:0] _1057;
    wire [2:0] _1033 = 3'b000;
    wire [2:0] _849;
    wire _1034;
    wire [7:0] _1060;
    wire _256;
    wire [7:0] _1061;
    wire [2:0] _1029 = 3'b011;
    wire _1030;
    wire [7:0] _1031;
    wire _1028;
    wire [7:0] _1032;
    wire _1027;
    wire [7:0] _1062;
    wire _1026;
    wire [7:0] _1075;
    wire [7:0] _1076;
    wire [7:0] _1077;
    wire [7:0] _1079;
    wire [7:0] _1080;
    wire [7:0] _1081;
    wire [7:0] _1082;
    wire [7:0] _54;
    reg [7:0] _334;
    wire [2:0] _1098 = 3'b011;
    wire [2:0] _325;
    wire _1099;
    wire [7:0] _1100;
    wire [2:0] _1094 = 3'b001;
    wire _1095;
    wire [7:0] _1096;
    wire [4:0] _1090;
    wire [2:0] _1089 = 3'b000;
    wire [7:0] _1091;
    wire [2:0] _1087 = 3'b011;
    wire _1088;
    wire [7:0] _1092;
    wire _1086;
    wire [7:0] _1093;
    wire _1085;
    wire [7:0] _1097;
    wire _1084;
    wire [7:0] _1101;
    wire _1083;
    wire [7:0] _1111;
    wire [7:0] _1112;
    wire [7:0] _1113;
    wire [7:0] _1114;
    wire [7:0] _1115;
    wire [7:0] _1116;
    wire [7:0] _1117;
    wire [7:0] _55;
    reg [7:0] _206;
    wire [2:0] _888;
    reg [7:0] _892;
    wire [2:0] _887;
    reg [7:0] _909;
    wire [2:0] _1129 = 3'b000;
    wire _1130;
    wire [7:0] _1131;
    wire [4:0] _1125;
    wire [2:0] _1124 = 3'b000;
    wire [7:0] _1126;
    wire [2:0] _1122 = 3'b010;
    wire [2:0] _238;
    wire _1123;
    wire [7:0] _1127;
    wire [2:0] _233 = 3'b110;
    wire _1121;
    wire [7:0] _1128;
    wire _1120;
    wire [7:0] _1132;
    wire _1119;
    wire [7:0] _1136;
    wire _1118;
    wire [7:0] _1146;
    wire [7:0] _1147;
    wire [7:0] _1148;
    wire [7:0] _1149;
    wire [7:0] _1150;
    wire [7:0] _1151;
    wire [7:0] _1152;
    wire [7:0] _56;
    reg [7:0] _198;
    wire _200;
    wire [2:0] _195;
    reg _214;
    wire [1:0] _1165;
    wire [1:0] _1156 = 2'b01;
    wire [1:0] _1157;
    wire [1:0] _1158;
    wire _1155;
    wire [1:0] _1159;
    wire _1154;
    wire [1:0] _1160;
    wire _1153;
    wire [1:0] _1166;
    wire [1:0] _1167;
    wire [1:0] _1168;
    wire [1:0] _1169;
    wire [1:0] _1170;
    wire [1:0] _1171;
    wire [1:0] _1173;
    wire [1:0] _57;
    reg [1:0] _218;
    wire _807;
    wire _808;
    wire _1195;
    wire [2:0] _804 = 3'b100;
    wire [2:0] _803;
    wire _1193;
    wire _1196;
    wire [2:0] _801 = 3'b101;
    wire _1192;
    wire _1197;
    wire [2:0] _251 = 3'b100;
    wire _1191;
    wire _1204;
    wire [2:0] _306 = 3'b011;
    wire _1190;
    wire _1208;
    wire [2:0] _190 = 3'b000;
    wire _1189;
    wire _1212;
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
    wire [7:0] _1179 = 8'b00000000;
    wire [7:0] _1175;
    wire [7:0] _1176;
    wire [7:0] _1177;
    wire [7:0] _1174 = 8'b00000000;
    wire [7:0] _1178;
    wire [7:0] _1180;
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
    wire [7:0] _1186 = 8'b00000000;
    wire [7:0] _1182;
    wire [7:0] _1183;
    wire [7:0] _1184;
    wire [7:0] _1181 = 8'b00000000;
    wire [7:0] _1185;
    wire [7:0] _1187;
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
    wire [7:0] _1188;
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
    wire _1213;
    wire _1215;
    wire _1217;
    wire _1218;
    wire _1219;
    wire _1221;
    wire _75;
    reg _111;
    wire _112;
    wire _1229;
    wire _1231;
    wire _1232;
    wire _1233;
    wire _1235;
    wire _76;
    reg _108;
    wire [16:0] _1259;
    wire [2:0] _103 = 3'b000;
    wire _104;
    wire _105;
    wire [16:0] _1260;
    wire [16:0] _1261;
    wire [16:0] _1263;
    wire [16:0] _77;
    reg [16:0] _96;
    wire _97;
    wire _98;
    wire [15:0] _79;
    wire _93;
    wire _99;
    wire [2:0] _1281;
    wire _92;
    wire [2:0] _1283;
    wire [2:0] _80;
    reg [2:0] _102;
    wire _276;
    wire _277;
    wire _278;
    wire _279;
    wire _280;
    wire _1284;
    wire _82;
    wire _90;
    wire _84;
    wire _91;
    wire _1285;
    wire _1287;

    /* logic */
    assign _223 = _221 ? _222 : _194;
    assign _224 = _214 ? _223 : _194;
    assign _191 = _113 == _190;
    assign _225 = _191 ? _224 : _194;
    assign _226 = _189 ? _194 : _225;
    assign _227 = _112 ? _194 : _226;
    assign _228 = _108 ? _194 : _227;
    assign _229 = _105 ? _194 : _228;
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
    assign _247 = _105 ? _237 : _246;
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
    assign _269 = _105 ? _255 : _268;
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
    assign _469 = _105 ? _311 : _468;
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
    assign _496 = _105 ? _477 : _495;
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
    assign _536 = _105 ? _513 : _535;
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
    assign _580 = _105 ? _547 : _579;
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
    assign _613 = _105 ? _588 : _612;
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
    assign _643 = _105 ? _621 : _642;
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
    assign _683 = _105 ? _651 : _682;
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
    assign _720 = _105 ? _691 : _719;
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
    assign _754 = _736 + _753;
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
    assign _755 = _108 ? _754 : _752;
    assign _756 = _105 ? _736 : _755;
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
    assign _876 = _89 + _875;
    assign _873 = _89 + _872;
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
    assign _797 = _105 ? _785 : _796;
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
    assign _819 = _105 ? _789 : _818;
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
    assign _874 = _112 ? _873 : _871;
    assign _877 = _108 ? _876 : _874;
    assign _878 = _105 ? _89 : _877;
    assign _879 = _99 ? _89 : _878;
    assign _881 = _92 ? _880 : _879;
    assign _28 = _881;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _89 <= _86;
        else
            _89 <= _28;
    end
    assign _1286 = ~ _834;
    assign _1279 = _102 - _1278;
    assign _1269 = _555[0:0];
    assign _1270 = { _1268, _1269 };
    assign _1266 = _555[1:0];
    assign _1267 = { gnd, _1266 };
    assign _555 = _74[12:10];
    assign _548 = _79[1:0];
    always @* begin
        case (_548)
        0: _1272 <= _555;
        1: _1272 <= _1267;
        2: _1272 <= _1270;
        default: _1272 <= _1271;
        endcase
    end
    assign _1265 = _113 == _1264;
    assign _1274 = _1265 ? _1273 : _1272;
    assign _1275 = _189 ? _102 : _1274;
    assign _1276 = _112 ? _102 : _1275;
    assign _1277 = _108 ? _102 : _1276;
    assign _1280 = _105 ? _1279 : _1277;
    assign _1253 = _737 == _1252;
    assign _1255 = _1253 ? _1254 : _1251;
    assign _31 = clkdiv_inc;
    assign _1248 = { gnd, _31 };
    assign _1246 = _96[15:0];
    assign _1247 = { gnd, _1246 };
    assign _1249 = _1247 + _1248;
    assign _1242 = _35[1:1];
    assign _1241 = _35[0:0];
    assign _1243 = _1241 ^ _1242;
    assign _1239 = _133[0:0];
    assign _1238 = _72[0:0];
    assign _1240 = _1238 ^ _1239;
    assign _1244 = _1240 | _1243;
    assign _1237 = _79[5:5];
    assign _1245 = _1237 & _1244;
    assign _1251 = _1245 ? _1250 : _1249;
    assign _1236 = _113 == _732;
    assign _1256 = _1236 ? _1255 : _1251;
    assign _1257 = _189 ? _1251 : _1256;
    assign _1258 = _112 ? _1251 : _1257;
    assign _1223 = _849 == _850;
    assign _1225 = _1223 ? _1224 : _108;
    assign _1226 = _256 ? _1225 : _108;
    assign _1222 = _113 == _251;
    assign _1227 = _1222 ? _1226 : _108;
    assign _1228 = _189 ? _108 : _1227;
    assign _1210 = _221 ? _111 : _1209;
    assign _1211 = _214 ? _1210 : _111;
    assign _1205 = _325 == _855;
    assign _1207 = _1205 ? _1206 : _111;
    assign _1200 = _849 == _850;
    assign _1202 = _1200 ? _1201 : _111;
    assign _743 = _74[6:4];
    assign _745 = _743 == _744;
    assign _1199 = _745 ? _1198 : _111;
    assign _1203 = _256 ? _1202 : _1199;
    assign _1162 = _218 + _1161;
    assign _786 = _74[12:12];
    assign _1163 = _786 ? _1162 : _218;
    assign _220 = _218 == _219;
    assign _215 = _74[12:12];
    assign _221 = _215 & _220;
    assign _1164 = _221 ? _218 : _1163;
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
    assign _1144 = _198 - _1143;
    assign _1140 = _198 == _1139;
    assign _1141 = ~ _1140;
    assign _1138 = _195 == _1137;
    assign _1142 = _1138 & _1141;
    assign _1145 = _1142 ? _1144 : _198;
    assign _1134 = _325 == _1133;
    assign _1135 = _1134 ? _334 : _198;
    assign _907 = _892[7:7];
    assign _906 = _892[6:6];
    assign _905 = _892[5:5];
    assign _904 = _892[4:4];
    assign _903 = _892[3:3];
    assign _902 = _892[2:2];
    assign _901 = _892[1:1];
    assign _900 = _892[0:0];
    assign _908 = { _900, _901, _902, _903, _904, _905, _906, _907 };
    assign _899 = _892 - _898;
    assign _897 = _892 + _896;
    assign _895 = _198 & _892;
    assign _894 = _198 ^ _892;
    assign _893 = ~ _892;
    assign _890 = _889[7:0];
    assign _953 = _262[7:1];
    assign _954 = { _425, _953 };
    assign _951 = _262[6:0];
    assign _952 = { _951, _425 };
    assign _955 = _331 ? _954 : _952;
    assign _947 = _889[7:0];
    assign _35 = rx_hist_pair;
    assign _944 = _262[5:0];
    assign _945 = { _944, _35 };
    assign _940 = _262[7:1];
    assign _939 = _72[6:6];
    assign _941 = { _939, _940 };
    assign _937 = _72[6:6];
    assign _936 = _262[6:0];
    assign _938 = { _936, _937 };
    assign _942 = _331 ? _941 : _938;
    assign _933 = _917 == _932;
    assign _934 = _933 ? _72 : _262;
    assign _931 = _917 == _930;
    assign _935 = _931 ? _72 : _934;
    assign _929 = _917 == _928;
    assign _943 = _929 ? _942 : _935;
    assign _927 = _917 == _926;
    assign _946 = _927 ? _945 : _943;
    assign _925 = _917 == _924;
    assign _948 = _925 ? _947 : _946;
    assign _923 = _917 == _922;
    assign _949 = _923 ? _206 : _948;
    assign _921 = _917 == _920;
    assign _950 = _921 ? _198 : _949;
    assign _917 = _74[9:7];
    assign _919 = _917 == _918;
    assign _956 = _919 ? _955 : _950;
    assign _913 = _74[0:0];
    assign _912 = _345 & _437;
    assign _914 = _912 & _913;
    assign _915 = ~ _914;
    assign _916 = _378 & _915;
    assign _957 = _916 ? _956 : _262;
    assign _886 = _803 == _885;
    assign _910 = _886 ? _909 : _262;
    assign _884 = _113 == _801;
    assign _911 = _884 ? _910 : _262;
    assign _883 = _113 == _882;
    assign _958 = _883 ? _957 : _911;
    assign _959 = _189 ? _262 : _958;
    assign _960 = _112 ? _262 : _959;
    assign _961 = _108 ? _262 : _960;
    assign _962 = _105 ? _262 : _961;
    assign _963 = _99 ? _262 : _962;
    assign _964 = _92 ? _262 : _963;
    assign _36 = _964;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _262 <= _260;
        else
            _262 <= _36;
    end
    assign _1109 = _206 - _1108;
    assign _1105 = _206 == _1104;
    assign _1106 = ~ _1105;
    assign _1103 = _195 == _1102;
    assign _1107 = _1103 & _1106;
    assign _1110 = _1107 ? _1109 : _206;
    assign _1078 = _74[7:0];
    assign _1071 = _334[7:1];
    assign _1072 = { gnd, _1071 };
    assign _1069 = _334[6:0];
    assign _1070 = { _1069, gnd };
    assign _1073 = _331 ? _1072 : _1070;
    assign _1065 = ~ _366;
    assign _1063 = _74[0:0];
    assign _1064 = _1063 & _361;
    assign _1066 = _1064 & _1065;
    assign _833 = ~ _361;
    assign _831 = _74[0:0];
    assign _827 = _113 == _826;
    assign _828 = _111 & _827;
    assign _829 = _828 & _345;
    assign _830 = _829 & _437;
    assign _832 = _830 & _831;
    assign _834 = _832 & _833;
    assign _1067 = _834 | _1066;
    assign _1068 = ~ _1067;
    assign _1074 = _1068 ? _1073 : _334;
    assign _38 = tx_fifo_dout;
    assign _1058 = ~ _59;
    assign _1059 = _1058 ? _38 : _334;
    assign _40 = mbox_in;
    assign _1055 = _889[7:0];
    assign _1053 = _889[15:8];
    assign _1051 = _889[23:16];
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
    assign _968 = _967 ? _393 : _416;
    assign _969 = _361 ? _968 : _416;
    assign _970 = _966 ? _969 : _416;
    assign _965 = _113 == _882;
    assign _971 = _965 ? _970 : _416;
    assign _972 = _189 ? _416 : _971;
    assign _973 = _112 ? _416 : _972;
    assign _974 = _108 ? _416 : _973;
    assign _975 = _105 ? _416 : _974;
    assign _976 = _99 ? _416 : _975;
    assign _978 = _92 ? _977 : _976;
    assign _47 = _978;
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
    assign _967 = ~ _366;
    assign _992 = _967 ? _396 : _393;
    assign _993 = _361 ? _992 : _393;
    assign _994 = _966 ? _993 : _396;
    assign _988 = _366 ? _458 : _396;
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
    assign _989 = _361 ? _988 : _458;
    assign _990 = _987 ? _989 : _396;
    assign _984 = _74[0:0];
    assign _983 = _737 == _982;
    assign _985 = _983 ? _984 : _396;
    assign _981 = _113 == _732;
    assign _986 = _981 ? _985 : _396;
    assign _980 = _113 == _306;
    assign _991 = _980 ? _990 : _986;
    assign _979 = _113 == _882;
    assign _995 = _979 ? _994 : _991;
    assign _996 = _189 ? _396 : _995;
    assign _997 = _112 ? _396 : _996;
    assign _998 = _108 ? _396 : _997;
    assign _999 = _105 ? _396 : _998;
    assign _1000 = _99 ? _396 : _999;
    assign _1002 = _92 ? _1001 : _1000;
    assign _50 = _1002;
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
    assign _1015 = ~ _366;
    assign _1016 = _361 ? _1015 : _366;
    assign _966 = _74[0:0];
    assign _1017 = _966 ? _1016 : _366;
    assign _1011 = ~ _366;
    assign _1012 = _361 ? _1011 : _366;
    assign _987 = _74[0:0];
    assign _1013 = _987 ? _1012 : _366;
    assign _1008 = _74[0:0];
    assign _737 = _74[9:7];
    assign _1007 = _737 == _1006;
    assign _1009 = _1007 ? _1008 : _366;
    assign _1005 = _113 == _732;
    assign _1010 = _1005 ? _1009 : _366;
    assign _1004 = _113 == _306;
    assign _1014 = _1004 ? _1013 : _1010;
    assign _1003 = _113 == _882;
    assign _1018 = _1003 ? _1017 : _1014;
    assign _1019 = _189 ? _366 : _1018;
    assign _1020 = _112 ? _366 : _1019;
    assign _1021 = _108 ? _366 : _1020;
    assign _1022 = _105 ? _366 : _1021;
    assign _1023 = _99 ? _366 : _1022;
    assign _1025 = _92 ? _1024 : _1023;
    assign _51 = _1025;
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
    assign _272 = ~ _108;
    assign _273 = _91 & _272;
    assign _274 = _273 & _111;
    assign _282 = _274 & _281;
    assign _348 = _282 & _347;
    assign _352 = _348 & _351;
    jpe_crc
        jpe_crc
        ( .clk(_69), .rst_n(_67), .crc_init(_352), .crc_step(_380), .stuff_step(_391), .bit_in(_426), .stuff_en(_340), .stuff_clr(_430), .crc_width(_431), .crc_width_ext(_432), .crc_msb_first(_433), .stuff_mode_ext(_341), .stuff_len(_434), .poly(_44), .seed(_42), .stuff_bit(_436[33:33]), .stuff_hit(_436[32:32]), .crc_val(_436[31:0]) );
    assign _889 = _436[31:0];
    assign _1049 = _889[31:24];
    assign _1046 = _849 == _1045;
    assign _1048 = _1046 ? _1047 : _334;
    assign _1044 = _849 == _1043;
    assign _1050 = _1044 ? _1049 : _1048;
    assign _1042 = _849 == _1041;
    assign _1052 = _1042 ? _1051 : _1050;
    assign _1040 = _849 == _1039;
    assign _1054 = _1040 ? _1053 : _1052;
    assign _1038 = _849 == _1037;
    assign _1056 = _1038 ? _1055 : _1054;
    assign _1036 = _849 == _1035;
    assign _1057 = _1036 ? _40 : _1056;
    assign _849 = _74[6:4];
    assign _1034 = _849 == _1033;
    assign _1060 = _1034 ? _1059 : _1057;
    assign _256 = _74[9:9];
    assign _1061 = _256 ? _1060 : _334;
    assign _1030 = _803 == _1029;
    assign _1031 = _1030 ? _909 : _334;
    assign _1028 = _113 == _801;
    assign _1032 = _1028 ? _1031 : _334;
    assign _1027 = _113 == _251;
    assign _1062 = _1027 ? _1061 : _1032;
    assign _1026 = _113 == _306;
    assign _1075 = _1026 ? _1074 : _1062;
    assign _1076 = _189 ? _334 : _1075;
    assign _1077 = _112 ? _334 : _1076;
    assign _1079 = _108 ? _1078 : _1077;
    assign _1080 = _105 ? _334 : _1079;
    assign _1081 = _99 ? _334 : _1080;
    assign _1082 = _92 ? _334 : _1081;
    assign _54 = _1082;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _334 <= _332;
        else
            _334 <= _54;
    end
    assign _325 = _74[9:7];
    assign _1099 = _325 == _1098;
    assign _1100 = _1099 ? _334 : _206;
    assign _1095 = _803 == _1094;
    assign _1096 = _1095 ? _909 : _206;
    assign _1090 = _74[6:2];
    assign _1091 = { _1089, _1090 };
    assign _1088 = _238 == _1087;
    assign _1092 = _1088 ? _1091 : _206;
    assign _1086 = _113 == _233;
    assign _1093 = _1086 ? _1092 : _206;
    assign _1085 = _113 == _801;
    assign _1097 = _1085 ? _1096 : _1093;
    assign _1084 = _113 == _306;
    assign _1101 = _1084 ? _1100 : _1097;
    assign _1083 = _113 == _190;
    assign _1111 = _1083 ? _1110 : _1101;
    assign _1112 = _189 ? _206 : _1111;
    assign _1113 = _112 ? _206 : _1112;
    assign _1114 = _108 ? _206 : _1113;
    assign _1115 = _105 ? _206 : _1114;
    assign _1116 = _99 ? _206 : _1115;
    assign _1117 = _92 ? _206 : _1116;
    assign _55 = _1117;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _206 <= _204;
        else
            _206 <= _55;
    end
    assign _888 = _74[3:1];
    always @* begin
        case (_888)
        0: _892 <= _198;
        1: _892 <= _206;
        2: _892 <= _262;
        3: _892 <= _334;
        4: _892 <= _72;
        5: _892 <= _890;
        6: _892 <= _40;
        default: _892 <= _891;
        endcase
    end
    assign _887 = _74[6:4];
    always @* begin
        case (_887)
        0: _909 <= _892;
        1: _909 <= _893;
        2: _909 <= _894;
        3: _909 <= _895;
        4: _909 <= _897;
        5: _909 <= _899;
        6: _909 <= _908;
        default: _909 <= _892;
        endcase
    end
    assign _1130 = _803 == _1129;
    assign _1131 = _1130 ? _909 : _198;
    assign _1125 = _74[6:2];
    assign _1126 = { _1124, _1125 };
    assign _238 = _74[9:7];
    assign _1123 = _238 == _1122;
    assign _1127 = _1123 ? _1126 : _198;
    assign _1121 = _113 == _233;
    assign _1128 = _1121 ? _1127 : _198;
    assign _1120 = _113 == _801;
    assign _1132 = _1120 ? _1131 : _1128;
    assign _1119 = _113 == _306;
    assign _1136 = _1119 ? _1135 : _1132;
    assign _1118 = _113 == _190;
    assign _1146 = _1118 ? _1145 : _1136;
    assign _1147 = _189 ? _198 : _1146;
    assign _1148 = _112 ? _198 : _1147;
    assign _1149 = _108 ? _198 : _1148;
    assign _1150 = _105 ? _198 : _1149;
    assign _1151 = _99 ? _198 : _1150;
    assign _1152 = _92 ? _198 : _1151;
    assign _56 = _1152;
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
    assign _1165 = _214 ? _1164 : _218;
    assign _1157 = _218 - _1156;
    assign _1158 = _808 ? _1157 : _218;
    assign _1155 = _803 == _804;
    assign _1159 = _1155 ? _1158 : _218;
    assign _1154 = _113 == _801;
    assign _1160 = _1154 ? _1159 : _218;
    assign _1153 = _113 == _190;
    assign _1166 = _1153 ? _1165 : _1160;
    assign _1167 = _189 ? _218 : _1166;
    assign _1168 = _112 ? _218 : _1167;
    assign _1169 = _108 ? _218 : _1168;
    assign _1170 = _105 ? _218 : _1169;
    assign _1171 = _99 ? _218 : _1170;
    assign _1173 = _92 ? _1172 : _1171;
    assign _57 = _1173;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _218 <= _216;
        else
            _218 <= _57;
    end
    assign _807 = _218 == _806;
    assign _808 = ~ _807;
    assign _1195 = _808 ? _1194 : _111;
    assign _803 = _74[9:7];
    assign _1193 = _803 == _804;
    assign _1196 = _1193 ? _1195 : _111;
    assign _1192 = _113 == _801;
    assign _1197 = _1192 ? _1196 : _111;
    assign _1191 = _113 == _251;
    assign _1204 = _1191 ? _1203 : _1197;
    assign _1190 = _113 == _306;
    assign _1208 = _1190 ? _1207 : _1204;
    assign _1189 = _113 == _190;
    assign _1212 = _1189 ? _1211 : _1208;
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
    assign _1175 = ~ _133;
    assign _1176 = _72 & _1175;
    assign _1177 = _161 | _1176;
    assign _1178 = _99 ? _1177 : _1174;
    assign _1180 = _92 ? _1179 : _1178;
    assign _64 = _1180;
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
    assign _1182 = ~ _72;
    assign _1183 = _1182 & _133;
    assign _1184 = _146 | _1183;
    assign _1185 = _99 ? _1184 : _1181;
    assign _1187 = _92 ? _1186 : _1185;
    assign _65 = _1187;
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
    assign _1188 = _92 ? _72 : _72;
    assign _70 = _1188;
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
    assign _1213 = _189 ? _111 : _1212;
    assign _1215 = _112 ? _1214 : _1213;
    assign _1217 = _108 ? _1216 : _1215;
    assign _1218 = _105 ? _111 : _1217;
    assign _1219 = _99 ? _111 : _1218;
    assign _1221 = _92 ? _1220 : _1219;
    assign _75 = _1221;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _111 <= _109;
        else
            _111 <= _75;
    end
    assign _112 = ~ _111;
    assign _1229 = _112 ? _108 : _1228;
    assign _1231 = _108 ? _1230 : _1229;
    assign _1232 = _105 ? _108 : _1231;
    assign _1233 = _99 ? _108 : _1232;
    assign _1235 = _92 ? _1234 : _1233;
    assign _76 = _1235;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _108 <= _106;
        else
            _108 <= _76;
    end
    assign _1259 = _108 ? _1251 : _1258;
    assign _104 = _102 == _103;
    assign _105 = ~ _104;
    assign _1260 = _105 ? _1251 : _1259;
    assign _1261 = _99 ? _1251 : _1260;
    assign _1263 = _92 ? _1262 : _1261;
    assign _77 = _1263;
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
    assign _1281 = _99 ? _102 : _1280;
    assign _92 = ~ _91;
    assign _1283 = _92 ? _1282 : _1281;
    assign _80 = _1283;
    always @(posedge _69 or negedge _67) begin
        if (_67 == 0)
            _102 <= _100;
        else
            _102 <= _80;
    end
    assign _276 = _102 == _275;
    assign _277 = ~ _276;
    assign _278 = _277 | _176;
    assign _279 = _278 | _188;
    assign _280 = _279 | _99;
    assign _1284 = ~ _280;
    assign _82 = soft_rst;
    assign _90 = ~ _82;
    assign _84 = run_en;
    assign _91 = _84 & _90;
    assign _1285 = _91 & _1284;
    assign _1287 = _1285 & _1286;

    /* aliases */

    /* output assignments */
    assign sram_ren = _1287;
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
    wire _155 = 1'b0;
    wire _154 = 1'b0;
    wire _147 = 1'b1;
    wire [6:0] _145 = 7'b1000100;
    wire _146;
    wire _148;
    wire _149;
    wire _150;
    wire _151;
    wire _113 = 1'b0;
    wire _152;
    wire _153;
    wire _1;
    reg _156;
    wire _174 = 1'b0;
    wire _173 = 1'b0;
    wire _166 = 1'b1;
    wire _165;
    wire _167;
    wire _168;
    wire _169;
    wire _170;
    wire _157 = 1'b0;
    wire _171;
    wire _172;
    wire _3;
    reg _175;
    wire [7:0] _177 = 8'b00000000;
    wire [7:0] _176 = 8'b00000000;
    wire [6:0] _164 = 7'b1000000;
    wire _179;
    wire [7:0] _180;
    wire [7:0] _181;
    wire [7:0] _182;
    wire [7:0] _183;
    wire [7:0] _184;
    wire [7:0] _185;
    wire [7:0] _5;
    reg [7:0] _178;
    wire [31:0] _187 = 32'b00000000000000000000000000000000;
    wire [7:0] _214;
    wire [7:0] _213;
    wire [7:0] _212;
    wire [31:0] _215;
    wire [7:0] _209;
    wire [7:0] _208;
    wire [7:0] _207;
    wire [31:0] _210;
    wire [7:0] _204;
    wire [7:0] _203;
    wire [7:0] _202;
    wire [31:0] _205;
    wire [7:0] _199;
    wire [7:0] _198;
    wire [7:0] _197;
    wire [31:0] _200;
    wire [6:0] _195 = 7'b0111111;
    wire _196;
    wire [31:0] _201;
    wire [6:0] _193 = 7'b0111110;
    wire _194;
    wire [31:0] _206;
    wire [6:0] _191 = 7'b0111101;
    wire _192;
    wire [31:0] _211;
    wire [6:0] _189 = 7'b0111100;
    wire _190;
    wire [31:0] _216;
    wire [31:0] _217;
    wire [31:0] _218;
    wire [31:0] _219;
    wire [31:0] _220;
    wire [31:0] _221;
    wire [31:0] _7;
    reg [31:0] _188;
    wire [31:0] _223 = 32'b00000000000000000000000000000000;
    wire [7:0] _250;
    wire [7:0] _249;
    wire [7:0] _248;
    wire [31:0] _251;
    wire [7:0] _245;
    wire [7:0] _244;
    wire [7:0] _243;
    wire [31:0] _246;
    wire [7:0] _240;
    wire [7:0] _239;
    wire [7:0] _238;
    wire [31:0] _241;
    wire [7:0] _235;
    wire [7:0] _234;
    wire [7:0] _233;
    wire [31:0] _236;
    wire [6:0] _231 = 7'b0111011;
    wire _232;
    wire [31:0] _237;
    wire [6:0] _229 = 7'b0111010;
    wire _230;
    wire [31:0] _242;
    wire [6:0] _227 = 7'b0111001;
    wire _228;
    wire [31:0] _247;
    wire [6:0] _225 = 7'b0111000;
    wire _226;
    wire [31:0] _252;
    wire [31:0] _253;
    wire [31:0] _254;
    wire [31:0] _255;
    wire [31:0] _256;
    wire [31:0] _257;
    wire [31:0] _9;
    reg [31:0] _224;
    wire [7:0] _259 = 8'b00000000;
    wire [7:0] _258 = 8'b00000000;
    wire [6:0] _261 = 7'b0110110;
    wire _262;
    wire [7:0] _263;
    wire [7:0] _264;
    wire [7:0] _265;
    wire [7:0] _266;
    wire [7:0] _267;
    wire [7:0] _268;
    wire [7:0] _11;
    reg [7:0] _260;
    wire [7:0] _270 = 8'b00000000;
    wire [7:0] _269 = 8'b00000000;
    wire [6:0] _272 = 7'b0110011;
    wire _273;
    wire [7:0] _274;
    wire [7:0] _275;
    wire [7:0] _276;
    wire [7:0] _277;
    wire [7:0] _278;
    wire [7:0] _279;
    wire [7:0] _13;
    reg [7:0] _271;
    wire [7:0] _281 = 8'b00000000;
    wire [7:0] _280 = 8'b00000000;
    wire [6:0] _283 = 7'b0110010;
    wire _284;
    wire [7:0] _285;
    wire [7:0] _286;
    wire [7:0] _287;
    wire [7:0] _288;
    wire [7:0] _289;
    wire [7:0] _290;
    wire [7:0] _15;
    reg [7:0] _282;
    wire [15:0] _292 = 16'b0000000000000000;
    wire [7:0] _301;
    wire [15:0] _302;
    wire [7:0] _298;
    wire [15:0] _299;
    wire [6:0] _296 = 7'b0110101;
    wire _297;
    wire [15:0] _300;
    wire [6:0] _294 = 7'b0110100;
    wire _295;
    wire [15:0] _303;
    wire [15:0] _304;
    wire [15:0] _305;
    wire [15:0] _306;
    wire [15:0] _307;
    wire [15:0] _308;
    wire [15:0] _17;
    reg [15:0] _293;
    wire [15:0] _310 = 16'b0000000000000000;
    wire [15:0] _309 = 16'b0000000000000000;
    wire [7:0] _319;
    wire [15:0] _320;
    wire [7:0] _316;
    wire [15:0] _317;
    wire [6:0] _314 = 7'b0110001;
    wire _315;
    wire [15:0] _318;
    wire [6:0] _312 = 7'b0110000;
    wire _313;
    wire [15:0] _321;
    wire [15:0] _322;
    wire [15:0] _323;
    wire [15:0] _324;
    wire [15:0] _325;
    wire [15:0] _326;
    wire [15:0] _19;
    reg [15:0] _311;
    wire _338 = 1'b0;
    wire _337 = 1'b0;
    wire _330 = 1'b1;
    wire [6:0] _328 = 7'b0100100;
    wire _329;
    wire _331;
    wire _332;
    wire _333;
    wire _334;
    wire _327 = 1'b0;
    wire _335;
    wire _336;
    wire _21;
    reg _339;
    wire _351 = 1'b0;
    wire _350 = 1'b0;
    wire _343 = 1'b1;
    wire _342;
    wire _344;
    wire _345;
    wire _346;
    wire _347;
    wire _340 = 1'b0;
    wire _348;
    wire _349;
    wire _23;
    reg _352;
    wire [7:0] _354 = 8'b00000000;
    wire [7:0] _353 = 8'b00000000;
    wire [6:0] _341 = 7'b0100000;
    wire _356;
    wire [7:0] _357;
    wire [7:0] _358;
    wire [7:0] _359;
    wire [7:0] _360;
    wire [7:0] _361;
    wire [7:0] _362;
    wire [7:0] _25;
    reg [7:0] _355;
    wire [31:0] _363 = 32'b00000000000000000000000000000000;
    wire [31:0] _186 = 32'b11111111111111111111111111111111;
    wire [7:0] _390;
    wire [7:0] _389;
    wire [7:0] _388;
    wire [31:0] _391;
    wire [7:0] _385;
    wire [7:0] _384;
    wire [7:0] _383;
    wire [31:0] _386;
    wire [7:0] _380;
    wire [7:0] _379;
    wire [7:0] _378;
    wire [31:0] _381;
    wire [7:0] _375;
    wire [7:0] _374;
    wire [7:0] _373;
    wire [31:0] _376;
    wire [6:0] _371 = 7'b0011111;
    wire _372;
    wire [31:0] _377;
    wire [6:0] _369 = 7'b0011110;
    wire _370;
    wire [31:0] _382;
    wire [6:0] _367 = 7'b0011101;
    wire _368;
    wire [31:0] _387;
    wire [6:0] _365 = 7'b0011100;
    wire _366;
    wire [31:0] _392;
    wire [31:0] _393;
    wire [31:0] _394;
    wire [31:0] _395;
    wire [31:0] _396;
    wire [31:0] _397;
    wire [31:0] _27;
    reg [31:0] _364;
    wire [31:0] _398 = 32'b00000000000000000000000000000000;
    wire [31:0] _222 = 32'b11101101101110001000001100100000;
    wire [7:0] _425;
    wire [7:0] _424;
    wire [7:0] _423;
    wire [31:0] _426;
    wire [7:0] _420;
    wire [7:0] _419;
    wire [7:0] _418;
    wire [31:0] _421;
    wire [7:0] _415;
    wire [7:0] _414;
    wire [7:0] _413;
    wire [31:0] _416;
    wire [7:0] _410;
    wire [7:0] _409;
    wire [7:0] _408;
    wire [31:0] _411;
    wire [6:0] _406 = 7'b0011011;
    wire _407;
    wire [31:0] _412;
    wire [6:0] _404 = 7'b0011010;
    wire _405;
    wire [31:0] _417;
    wire [6:0] _402 = 7'b0011001;
    wire _403;
    wire [31:0] _422;
    wire [6:0] _400 = 7'b0011000;
    wire _401;
    wire [31:0] _427;
    wire [31:0] _428;
    wire [31:0] _429;
    wire [31:0] _430;
    wire [31:0] _431;
    wire [31:0] _432;
    wire [31:0] _29;
    reg [31:0] _399;
    wire [7:0] _434 = 8'b00000000;
    wire [7:0] _433 = 8'b00000000;
    wire [6:0] _436 = 7'b0010110;
    wire _437;
    wire [7:0] _438;
    wire [7:0] _439;
    wire [7:0] _440;
    wire [7:0] _441;
    wire [7:0] _442;
    wire [7:0] _443;
    wire [7:0] _31;
    reg [7:0] _435;
    wire [7:0] _445 = 8'b00000000;
    wire [7:0] _444 = 8'b00000000;
    wire [6:0] _447 = 7'b0010011;
    wire _448;
    wire [7:0] _449;
    wire [7:0] _450;
    wire [7:0] _451;
    wire [7:0] _452;
    wire [7:0] _453;
    wire [7:0] _454;
    wire [7:0] _33;
    reg [7:0] _446;
    wire [7:0] _456 = 8'b00000000;
    wire [7:0] _455 = 8'b00000000;
    wire [6:0] _458 = 7'b0010010;
    wire _459;
    wire [7:0] _460;
    wire [7:0] _461;
    wire [7:0] _462;
    wire [7:0] _463;
    wire [7:0] _464;
    wire [7:0] _465;
    wire [7:0] _35;
    reg [7:0] _457;
    wire [15:0] _466 = 16'b0000000000000000;
    wire [15:0] _291 = 16'b0000000100000000;
    wire [7:0] _475;
    wire [15:0] _476;
    wire [7:0] _472;
    wire [15:0] _473;
    wire [6:0] _470 = 7'b0010101;
    wire _471;
    wire [15:0] _474;
    wire [6:0] _468 = 7'b0010100;
    wire _469;
    wire [15:0] _477;
    wire [15:0] _478;
    wire [15:0] _479;
    wire [15:0] _480;
    wire [15:0] _481;
    wire [15:0] _482;
    wire [15:0] _37;
    reg [15:0] _467;
    wire [15:0] _484 = 16'b0000000000000000;
    wire [15:0] _483 = 16'b0000000000000000;
    wire [7:0] _493;
    wire [15:0] _494;
    wire [7:0] _490;
    wire [15:0] _491;
    wire [6:0] _488 = 7'b0010001;
    wire _489;
    wire [15:0] _492;
    wire [6:0] _486 = 7'b0010000;
    wire _487;
    wire [15:0] _495;
    wire [15:0] _496;
    wire [15:0] _497;
    wire [15:0] _498;
    wire [15:0] _499;
    wire [15:0] _500;
    wire [15:0] _39;
    reg [15:0] _485;
    wire [15:0] _530 = 16'b0000000000000000;
    wire [15:0] _529 = 16'b0000000000000000;
    wire [7:0] _514 = 8'b00000000;
    wire [7:0] _513 = 8'b00000000;
    wire [7:0] _522;
    wire _517;
    wire [7:0] _523;
    wire [7:0] _524;
    wire [7:0] _525;
    wire [7:0] _526;
    wire [7:0] _527;
    wire [7:0] _528;
    wire [7:0] _45;
    reg [7:0] _515;
    wire [15:0] _533;
    wire [15:0] _534;
    wire _532;
    wire [15:0] _535;
    wire [15:0] _536;
    wire [15:0] _537;
    wire [15:0] _538;
    wire [15:0] _539;
    wire [15:0] _540;
    wire [15:0] _46;
    reg [15:0] _531;
    wire [8:0] _584 = 9'b000000000;
    wire [8:0] _583 = 9'b000000000;
    wire _595;
    wire [8:0] _596;
    wire [7:0] _592;
    wire _591;
    wire [8:0] _593;
    wire _590;
    wire [8:0] _594;
    wire _589;
    wire [8:0] _597;
    wire [8:0] _598;
    wire [8:0] _599;
    wire [8:0] _600;
    wire [8:0] _586 = 9'b000000001;
    wire [8:0] _587;
    wire _508 = 1'b0;
    wire _507 = 1'b0;
    wire _546;
    wire _542;
    wire _547;
    wire _548;
    wire _549;
    wire _550;
    wire _541 = 1'b0;
    wire _551;
    wire _552;
    wire _48;
    reg _509;
    wire _511 = 1'b0;
    wire _510 = 1'b0;
    wire _574;
    wire _519 = 1'b0;
    wire _518 = 1'b0;
    wire _570 = 1'b0;
    wire _564 = 1'b0;
    wire _562 = 1'b0;
    wire _559 = 1'b1;
    wire _558 = 1'b0;
    wire _560;
    wire _557;
    wire _561;
    wire _556;
    wire _563;
    wire [6:0] _553 = 7'b0001000;
    wire _554;
    wire _565;
    wire _566;
    wire _567;
    wire _568;
    wire _569;
    wire _571;
    wire _49;
    reg _520;
    wire _521;
    wire _575;
    wire [6:0] _516 = 7'b0001100;
    wire _573;
    wire _576;
    wire _577;
    wire _578;
    wire _579;
    wire _572 = 1'b0;
    wire _580;
    wire _581;
    wire _50;
    reg _512;
    wire _582;
    wire [8:0] _588;
    wire [8:0] _601;
    wire [8:0] _602;
    wire [8:0] _51;
    reg [8:0] _585;
    wire [3:0] _604 = 4'b0000;
    wire [3:0] _603 = 4'b0000;
    wire [3:0] _614 = 4'b0000;
    wire [3:0] _608 = 4'b1111;
    wire [3:0] _607 = 4'b0010;
    wire [3:0] _609;
    wire [3:0] _606 = 4'b0000;
    wire [3:0] _610;
    wire [3:0] _611;
    wire [3:0] _612;
    wire [3:0] _613;
    wire [3:0] _615;
    wire [3:0] _54;
    reg [3:0] _605;
    wire [3:0] _776 = 4'b0000;
    wire [3:0] _775 = 4'b0000;
    wire [3:0] _781;
    wire [7:0] _720 = 8'b00000000;
    wire [7:0] _719 = 8'b00000000;
    wire [3:0] _731 = 4'b0000;
    wire [3:0] _730;
    wire [7:0] _732;
    wire gnd = 1'b0;
    wire [6:0] _727;
    wire [7:0] _729;
    wire [7:0] _733;
    wire [7:0] _644;
    wire [7:0] _642;
    wire [7:0] _637;
    wire [7:0] _635;
    wire [7:0] _632 = 8'b10100101;
    wire [6:0] _630 = 7'b1000100;
    wire _631;
    wire [7:0] _633;
    wire [6:0] _628 = 7'b0100100;
    wire _629;
    wire [7:0] _634;
    wire [6:0] _626 = 7'b0001111;
    wire _627;
    wire [7:0] _636;
    wire [6:0] _624 = 7'b0001110;
    wire _625;
    wire [7:0] _638;
    wire [6:0] _622 = 7'b0001011;
    wire _623;
    wire [7:0] _643;
    wire [6:0] _620 = 7'b0001010;
    wire _621;
    wire [7:0] _645;
    wire [6:0] _618 = 7'b0000100;
    wire _619;
    wire [7:0] _646;
    wire [6:0] _616 = 7'b0000000;
    wire _617;
    wire [7:0] _647;
    wire [7:0] _56;
    wire _142;
    wire _143;
    wire [7:0] _723;
    wire [7:0] _58;
    wire [7:0] _709;
    wire [15:0] _640 = 16'b0000000000000000;
    wire [15:0] _639 = 16'b0000000000000000;
    wire [15:0] _60;
    wire [15:0] _62;
    wire _544 = 1'b0;
    wire _543 = 1'b0;
    wire _649;
    wire _648;
    wire _650;
    wire _651;
    wire _652;
    wire _653;
    wire _654;
    wire _655;
    wire _63;
    reg _545;
    wire [15:0] _682;
    wire _680 = 1'b0;
    wire _679 = 1'b0;
    wire _502 = 1'b0;
    wire _501 = 1'b0;
    wire _659;
    wire _660;
    wire _657;
    wire _661;
    wire _662;
    wire _663;
    wire _664;
    wire _656 = 1'b0;
    wire _665;
    wire _666;
    wire _64;
    reg _503;
    wire _505 = 1'b0;
    wire _504 = 1'b0;
    wire _669;
    wire _670;
    wire _658;
    wire _671;
    wire [6:0] _555 = 7'b0001001;
    wire _668;
    wire _672;
    wire _673;
    wire _674;
    wire _675;
    wire _667 = 1'b0;
    wire _676;
    wire _677;
    wire _65;
    reg _506;
    wire _678;
    wire _66;
    reg _681;
    wire [15:0] _683;
    wire [15:0] _67;
    reg [15:0] _641;
    wire [7:0] _707;
    wire [8:0] _69;
    wire [7:0] _705;
    wire [8:0] _71;
    wire [7:0] _703;
    wire [7:0] _73;
    wire [7:0] _75;
    wire [7:0] _700 = 8'b10100101;
    wire [6:0] _698 = 7'b1000100;
    wire _699;
    wire [7:0] _701;
    wire [6:0] _696 = 7'b0100100;
    wire _697;
    wire [7:0] _702;
    wire [6:0] _694 = 7'b0001111;
    wire _695;
    wire [7:0] _704;
    wire [6:0] _692 = 7'b0001110;
    wire _693;
    wire [7:0] _706;
    wire [6:0] _690 = 7'b0001011;
    wire _691;
    wire [7:0] _708;
    wire [6:0] _688 = 7'b0001010;
    wire _689;
    wire [7:0] _710;
    wire [6:0] _686 = 7'b0000100;
    wire _687;
    wire [7:0] _711;
    wire [6:0] _684 = 7'b0000000;
    wire _685;
    wire [7:0] _712;
    wire [7:0] _76;
    wire [7:0] _722;
    wire [7:0] _724;
    wire [7:0] _725;
    wire [7:0] _726;
    wire [7:0] _734;
    wire [7:0] _735;
    wire [7:0] _77;
    reg [7:0] _721;
    wire _779;
    wire [1:0] _778 = 2'b00;
    wire [3:0] _780;
    wire [3:0] _782;
    wire _717;
    wire _127 = 1'b0;
    wire _126 = 1'b0;
    wire _769 = 1'b0;
    wire _765 = 1'b1;
    wire _766;
    wire [2:0] _123 = 3'b001;
    wire _124;
    wire [2:0] _121 = 3'b111;
    wire [2:0] _119 = 3'b000;
    wire [2:0] _118 = 3'b000;
    wire [2:0] _741 = 3'b000;
    wire [2:0] _738 = 3'b000;
    wire [2:0] _736 = 3'b001;
    wire [2:0] _737;
    wire [2:0] _739;
    wire [2:0] _740;
    wire [2:0] _742;
    wire [2:0] _78;
    reg [2:0] _120;
    wire _122;
    wire [7:0] _115 = 8'b00000000;
    wire [7:0] _114 = 8'b00000000;
    wire [6:0] _757 = 7'b0000000;
    wire [6:0] _162 = 7'b0000000;
    wire [6:0] _161 = 7'b0000000;
    wire [6:0] _144;
    wire [6:0] _743;
    wire [6:0] _744;
    wire [6:0] _745;
    wire [6:0] _746;
    wire [6:0] _79;
    reg [6:0] _163;
    wire _758;
    wire [7:0] _759;
    wire _159 = 1'b0;
    wire _158 = 1'b0;
    wire [3:0] _139;
    wire [7:0] _140;
    wire [3:0] _135 = 4'b0000;
    wire [3:0] _134 = 4'b0000;
    wire [3:0] _748 = 4'b0000;
    wire [3:0] _747 = 4'b0000;
    wire [3:0] _81;
    wire [3:0] _82;
    reg [3:0] _749;
    wire [3:0] _83;
    reg [3:0] _136;
    wire _137;
    wire [7:0] _131 = 8'b00000000;
    wire [7:0] _130 = 8'b00000000;
    wire [7:0] _750;
    wire [7:0] _751;
    wire [7:0] _84;
    reg [7:0] _132;
    wire [6:0] _133;
    wire [7:0] _138;
    wire [7:0] _141;
    wire _752;
    wire _753;
    wire _754;
    wire _755;
    wire _756;
    wire _85;
    reg _160;
    wire [7:0] _760;
    wire _129;
    wire [7:0] _761;
    wire [7:0] _762;
    wire [7:0] _763;
    wire [7:0] _764;
    wire [7:0] _86;
    reg [7:0] _116;
    wire _117;
    wire _125;
    wire _767;
    wire [1:0] _111 = 2'b01;
    wire [1:0] _110;
    wire _112;
    wire _768;
    wire _770;
    wire _87;
    reg _128;
    wire [1:0] _714 = 2'b10;
    wire [2:0] _108 = 3'b000;
    wire [2:0] _107 = 3'b000;
    wire _89;
    wire [1:0] _771;
    wire [2:0] _772;
    wire [2:0] _90;
    reg [2:0] _109;
    wire [1:0] _713;
    wire _715;
    wire _716;
    wire _718;
    wire [3:0] _783;
    wire vdd = 1'b1;
    wire [1:0] _101 = 2'b00;
    wire [1:0] _100 = 2'b11;
    wire _92;
    wire _94;
    wire _96;
    wire _773;
    wire [1:0] _774;
    wire [1:0] _97;
    reg [1:0] _103;
    wire _104;
    wire _105;
    wire _106;
    wire [3:0] _784;
    wire [3:0] _98;
    reg [3:0] _777;

    /* logic */
    assign _146 = _144 == _145;
    assign _148 = _146 ? _147 : _113;
    assign _149 = _143 ? _148 : _113;
    assign _150 = _129 ? _149 : _113;
    assign _151 = _125 ? _150 : _113;
    assign _152 = _112 ? _151 : _113;
    assign _153 = _106 ? _113 : _152;
    assign _1 = _153;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _156 <= _154;
        else
            _156 <= _1;
    end
    assign _165 = _163 == _164;
    assign _167 = _165 ? _166 : _157;
    assign _168 = _160 ? _167 : _157;
    assign _169 = _129 ? _157 : _168;
    assign _170 = _125 ? _169 : _157;
    assign _171 = _112 ? _170 : _157;
    assign _172 = _106 ? _157 : _171;
    assign _3 = _172;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _175 <= _173;
        else
            _175 <= _3;
    end
    assign _179 = _163 == _164;
    assign _180 = _179 ? _141 : _178;
    assign _181 = _160 ? _180 : _178;
    assign _182 = _129 ? _178 : _181;
    assign _183 = _125 ? _182 : _178;
    assign _184 = _112 ? _183 : _178;
    assign _185 = _106 ? _178 : _184;
    assign _5 = _185;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _178 <= _176;
        else
            _178 <= _5;
    end
    assign _214 = _188[15:8];
    assign _213 = _188[23:16];
    assign _212 = _188[31:24];
    assign _215 = { _212, _213, _214, _141 };
    assign _209 = _188[7:0];
    assign _208 = _188[23:16];
    assign _207 = _188[31:24];
    assign _210 = { _207, _208, _141, _209 };
    assign _204 = _188[7:0];
    assign _203 = _188[15:8];
    assign _202 = _188[31:24];
    assign _205 = { _202, _141, _203, _204 };
    assign _199 = _188[7:0];
    assign _198 = _188[15:8];
    assign _197 = _188[23:16];
    assign _200 = { _141, _197, _198, _199 };
    assign _196 = _163 == _195;
    assign _201 = _196 ? _200 : _188;
    assign _194 = _163 == _193;
    assign _206 = _194 ? _205 : _201;
    assign _192 = _163 == _191;
    assign _211 = _192 ? _210 : _206;
    assign _190 = _163 == _189;
    assign _216 = _190 ? _215 : _211;
    assign _217 = _160 ? _216 : _188;
    assign _218 = _129 ? _188 : _217;
    assign _219 = _125 ? _218 : _188;
    assign _220 = _112 ? _219 : _188;
    assign _221 = _106 ? _188 : _220;
    assign _7 = _221;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _188 <= _186;
        else
            _188 <= _7;
    end
    assign _250 = _224[15:8];
    assign _249 = _224[23:16];
    assign _248 = _224[31:24];
    assign _251 = { _248, _249, _250, _141 };
    assign _245 = _224[7:0];
    assign _244 = _224[23:16];
    assign _243 = _224[31:24];
    assign _246 = { _243, _244, _141, _245 };
    assign _240 = _224[7:0];
    assign _239 = _224[15:8];
    assign _238 = _224[31:24];
    assign _241 = { _238, _141, _239, _240 };
    assign _235 = _224[7:0];
    assign _234 = _224[15:8];
    assign _233 = _224[23:16];
    assign _236 = { _141, _233, _234, _235 };
    assign _232 = _163 == _231;
    assign _237 = _232 ? _236 : _224;
    assign _230 = _163 == _229;
    assign _242 = _230 ? _241 : _237;
    assign _228 = _163 == _227;
    assign _247 = _228 ? _246 : _242;
    assign _226 = _163 == _225;
    assign _252 = _226 ? _251 : _247;
    assign _253 = _160 ? _252 : _224;
    assign _254 = _129 ? _224 : _253;
    assign _255 = _125 ? _254 : _224;
    assign _256 = _112 ? _255 : _224;
    assign _257 = _106 ? _224 : _256;
    assign _9 = _257;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _224 <= _222;
        else
            _224 <= _9;
    end
    assign _262 = _163 == _261;
    assign _263 = _262 ? _141 : _260;
    assign _264 = _160 ? _263 : _260;
    assign _265 = _129 ? _260 : _264;
    assign _266 = _125 ? _265 : _260;
    assign _267 = _112 ? _266 : _260;
    assign _268 = _106 ? _260 : _267;
    assign _11 = _268;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _260 <= _258;
        else
            _260 <= _11;
    end
    assign _273 = _163 == _272;
    assign _274 = _273 ? _141 : _271;
    assign _275 = _160 ? _274 : _271;
    assign _276 = _129 ? _271 : _275;
    assign _277 = _125 ? _276 : _271;
    assign _278 = _112 ? _277 : _271;
    assign _279 = _106 ? _271 : _278;
    assign _13 = _279;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _271 <= _269;
        else
            _271 <= _13;
    end
    assign _284 = _163 == _283;
    assign _285 = _284 ? _141 : _282;
    assign _286 = _160 ? _285 : _282;
    assign _287 = _129 ? _282 : _286;
    assign _288 = _125 ? _287 : _282;
    assign _289 = _112 ? _288 : _282;
    assign _290 = _106 ? _282 : _289;
    assign _15 = _290;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _282 <= _280;
        else
            _282 <= _15;
    end
    assign _301 = _293[15:8];
    assign _302 = { _301, _141 };
    assign _298 = _293[7:0];
    assign _299 = { _141, _298 };
    assign _297 = _163 == _296;
    assign _300 = _297 ? _299 : _293;
    assign _295 = _163 == _294;
    assign _303 = _295 ? _302 : _300;
    assign _304 = _160 ? _303 : _293;
    assign _305 = _129 ? _293 : _304;
    assign _306 = _125 ? _305 : _293;
    assign _307 = _112 ? _306 : _293;
    assign _308 = _106 ? _293 : _307;
    assign _17 = _308;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _293 <= _291;
        else
            _293 <= _17;
    end
    assign _319 = _311[15:8];
    assign _320 = { _319, _141 };
    assign _316 = _311[7:0];
    assign _317 = { _141, _316 };
    assign _315 = _163 == _314;
    assign _318 = _315 ? _317 : _311;
    assign _313 = _163 == _312;
    assign _321 = _313 ? _320 : _318;
    assign _322 = _160 ? _321 : _311;
    assign _323 = _129 ? _311 : _322;
    assign _324 = _125 ? _323 : _311;
    assign _325 = _112 ? _324 : _311;
    assign _326 = _106 ? _311 : _325;
    assign _19 = _326;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _311 <= _309;
        else
            _311 <= _19;
    end
    assign _329 = _144 == _328;
    assign _331 = _329 ? _330 : _327;
    assign _332 = _143 ? _331 : _327;
    assign _333 = _129 ? _332 : _327;
    assign _334 = _125 ? _333 : _327;
    assign _335 = _112 ? _334 : _327;
    assign _336 = _106 ? _327 : _335;
    assign _21 = _336;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _339 <= _337;
        else
            _339 <= _21;
    end
    assign _342 = _163 == _341;
    assign _344 = _342 ? _343 : _340;
    assign _345 = _160 ? _344 : _340;
    assign _346 = _129 ? _340 : _345;
    assign _347 = _125 ? _346 : _340;
    assign _348 = _112 ? _347 : _340;
    assign _349 = _106 ? _340 : _348;
    assign _23 = _349;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _352 <= _350;
        else
            _352 <= _23;
    end
    assign _356 = _163 == _341;
    assign _357 = _356 ? _141 : _355;
    assign _358 = _160 ? _357 : _355;
    assign _359 = _129 ? _355 : _358;
    assign _360 = _125 ? _359 : _355;
    assign _361 = _112 ? _360 : _355;
    assign _362 = _106 ? _355 : _361;
    assign _25 = _362;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _355 <= _353;
        else
            _355 <= _25;
    end
    assign _390 = _364[15:8];
    assign _389 = _364[23:16];
    assign _388 = _364[31:24];
    assign _391 = { _388, _389, _390, _141 };
    assign _385 = _364[7:0];
    assign _384 = _364[23:16];
    assign _383 = _364[31:24];
    assign _386 = { _383, _384, _141, _385 };
    assign _380 = _364[7:0];
    assign _379 = _364[15:8];
    assign _378 = _364[31:24];
    assign _381 = { _378, _141, _379, _380 };
    assign _375 = _364[7:0];
    assign _374 = _364[15:8];
    assign _373 = _364[23:16];
    assign _376 = { _141, _373, _374, _375 };
    assign _372 = _163 == _371;
    assign _377 = _372 ? _376 : _364;
    assign _370 = _163 == _369;
    assign _382 = _370 ? _381 : _377;
    assign _368 = _163 == _367;
    assign _387 = _368 ? _386 : _382;
    assign _366 = _163 == _365;
    assign _392 = _366 ? _391 : _387;
    assign _393 = _160 ? _392 : _364;
    assign _394 = _129 ? _364 : _393;
    assign _395 = _125 ? _394 : _364;
    assign _396 = _112 ? _395 : _364;
    assign _397 = _106 ? _364 : _396;
    assign _27 = _397;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _364 <= _186;
        else
            _364 <= _27;
    end
    assign _425 = _399[15:8];
    assign _424 = _399[23:16];
    assign _423 = _399[31:24];
    assign _426 = { _423, _424, _425, _141 };
    assign _420 = _399[7:0];
    assign _419 = _399[23:16];
    assign _418 = _399[31:24];
    assign _421 = { _418, _419, _141, _420 };
    assign _415 = _399[7:0];
    assign _414 = _399[15:8];
    assign _413 = _399[31:24];
    assign _416 = { _413, _141, _414, _415 };
    assign _410 = _399[7:0];
    assign _409 = _399[15:8];
    assign _408 = _399[23:16];
    assign _411 = { _141, _408, _409, _410 };
    assign _407 = _163 == _406;
    assign _412 = _407 ? _411 : _399;
    assign _405 = _163 == _404;
    assign _417 = _405 ? _416 : _412;
    assign _403 = _163 == _402;
    assign _422 = _403 ? _421 : _417;
    assign _401 = _163 == _400;
    assign _427 = _401 ? _426 : _422;
    assign _428 = _160 ? _427 : _399;
    assign _429 = _129 ? _399 : _428;
    assign _430 = _125 ? _429 : _399;
    assign _431 = _112 ? _430 : _399;
    assign _432 = _106 ? _399 : _431;
    assign _29 = _432;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _399 <= _222;
        else
            _399 <= _29;
    end
    assign _437 = _163 == _436;
    assign _438 = _437 ? _141 : _435;
    assign _439 = _160 ? _438 : _435;
    assign _440 = _129 ? _435 : _439;
    assign _441 = _125 ? _440 : _435;
    assign _442 = _112 ? _441 : _435;
    assign _443 = _106 ? _435 : _442;
    assign _31 = _443;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _435 <= _433;
        else
            _435 <= _31;
    end
    assign _448 = _163 == _447;
    assign _449 = _448 ? _141 : _446;
    assign _450 = _160 ? _449 : _446;
    assign _451 = _129 ? _446 : _450;
    assign _452 = _125 ? _451 : _446;
    assign _453 = _112 ? _452 : _446;
    assign _454 = _106 ? _446 : _453;
    assign _33 = _454;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _446 <= _444;
        else
            _446 <= _33;
    end
    assign _459 = _163 == _458;
    assign _460 = _459 ? _141 : _457;
    assign _461 = _160 ? _460 : _457;
    assign _462 = _129 ? _457 : _461;
    assign _463 = _125 ? _462 : _457;
    assign _464 = _112 ? _463 : _457;
    assign _465 = _106 ? _457 : _464;
    assign _35 = _465;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _457 <= _455;
        else
            _457 <= _35;
    end
    assign _475 = _467[15:8];
    assign _476 = { _475, _141 };
    assign _472 = _467[7:0];
    assign _473 = { _141, _472 };
    assign _471 = _163 == _470;
    assign _474 = _471 ? _473 : _467;
    assign _469 = _163 == _468;
    assign _477 = _469 ? _476 : _474;
    assign _478 = _160 ? _477 : _467;
    assign _479 = _129 ? _467 : _478;
    assign _480 = _125 ? _479 : _467;
    assign _481 = _112 ? _480 : _467;
    assign _482 = _106 ? _467 : _481;
    assign _37 = _482;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _467 <= _291;
        else
            _467 <= _37;
    end
    assign _493 = _485[15:8];
    assign _494 = { _493, _141 };
    assign _490 = _485[7:0];
    assign _491 = { _141, _490 };
    assign _489 = _163 == _488;
    assign _492 = _489 ? _491 : _485;
    assign _487 = _163 == _486;
    assign _495 = _487 ? _494 : _492;
    assign _496 = _160 ? _495 : _485;
    assign _497 = _129 ? _485 : _496;
    assign _498 = _125 ? _497 : _485;
    assign _499 = _112 ? _498 : _485;
    assign _500 = _106 ? _485 : _499;
    assign _39 = _500;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _485 <= _483;
        else
            _485 <= _39;
    end
    assign _522 = _521 ? _141 : _515;
    assign _517 = _163 == _516;
    assign _523 = _517 ? _522 : _515;
    assign _524 = _160 ? _523 : _515;
    assign _525 = _129 ? _515 : _524;
    assign _526 = _125 ? _525 : _515;
    assign _527 = _112 ? _526 : _515;
    assign _528 = _106 ? _515 : _527;
    assign _45 = _528;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _515 <= _513;
        else
            _515 <= _45;
    end
    assign _533 = { _141, _515 };
    assign _534 = _521 ? _531 : _533;
    assign _532 = _163 == _516;
    assign _535 = _532 ? _534 : _531;
    assign _536 = _160 ? _535 : _531;
    assign _537 = _129 ? _531 : _536;
    assign _538 = _125 ? _537 : _531;
    assign _539 = _112 ? _538 : _531;
    assign _540 = _106 ? _531 : _539;
    assign _46 = _540;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _531 <= _529;
        else
            _531 <= _46;
    end
    assign _595 = _585[8:8];
    assign _596 = { _595, _141 };
    assign _592 = _585[7:0];
    assign _591 = _141[0:0];
    assign _593 = { _591, _592 };
    assign _590 = _163 == _555;
    assign _594 = _590 ? _593 : _588;
    assign _589 = _163 == _553;
    assign _597 = _589 ? _596 : _594;
    assign _598 = _160 ? _597 : _588;
    assign _599 = _129 ? _588 : _598;
    assign _600 = _125 ? _599 : _588;
    assign _587 = _585 + _586;
    assign _546 = _521 ? _541 : _545;
    assign _542 = _163 == _516;
    assign _547 = _542 ? _546 : _541;
    assign _548 = _160 ? _547 : _541;
    assign _549 = _129 ? _541 : _548;
    assign _550 = _125 ? _549 : _541;
    assign _551 = _112 ? _550 : _541;
    assign _552 = _106 ? _541 : _551;
    assign _48 = _552;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _509 <= _507;
        else
            _509 <= _48;
    end
    assign _574 = ~ _545;
    assign _560 = _521 ? _559 : _558;
    assign _557 = _163 == _516;
    assign _561 = _557 ? _560 : _520;
    assign _556 = _163 == _555;
    assign _563 = _556 ? _562 : _561;
    assign _554 = _163 == _553;
    assign _565 = _554 ? _564 : _563;
    assign _566 = _160 ? _565 : _520;
    assign _567 = _129 ? _520 : _566;
    assign _568 = _125 ? _567 : _520;
    assign _569 = _112 ? _568 : _520;
    assign _571 = _106 ? _570 : _569;
    assign _49 = _571;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _520 <= _518;
        else
            _520 <= _49;
    end
    assign _521 = ~ _520;
    assign _575 = _521 ? _572 : _574;
    assign _573 = _163 == _516;
    assign _576 = _573 ? _575 : _572;
    assign _577 = _160 ? _576 : _572;
    assign _578 = _129 ? _572 : _577;
    assign _579 = _125 ? _578 : _572;
    assign _580 = _112 ? _579 : _572;
    assign _581 = _106 ? _572 : _580;
    assign _50 = _581;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _512 <= _510;
        else
            _512 <= _50;
    end
    assign _582 = _512 | _509;
    assign _588 = _582 ? _587 : _585;
    assign _601 = _112 ? _600 : _588;
    assign _602 = _106 ? _588 : _601;
    assign _51 = _602;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _585 <= _583;
        else
            _585 <= _51;
    end
    assign _609 = _117 ? _608 : _607;
    assign _610 = _143 ? _609 : _606;
    assign _611 = _129 ? _610 : _605;
    assign _612 = _125 ? _611 : _605;
    assign _613 = _112 ? _612 : _605;
    assign _615 = _106 ? _614 : _613;
    assign _54 = _615;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _605 <= _603;
        else
            _605 <= _54;
    end
    assign _781 = _721[7:4];
    assign _730 = _721[3:0];
    assign _732 = { _730, _731 };
    assign _727 = _721[6:0];
    assign _729 = { _727, gnd };
    assign _733 = _117 ? _732 : _729;
    assign _644 = _641[7:0];
    assign _642 = _641[15:8];
    assign _637 = _69[7:0];
    assign _635 = _71[7:0];
    assign _631 = _144 == _630;
    assign _633 = _631 ? _75 : _632;
    assign _629 = _144 == _628;
    assign _634 = _629 ? _73 : _633;
    assign _627 = _144 == _626;
    assign _636 = _627 ? _635 : _634;
    assign _625 = _144 == _624;
    assign _638 = _625 ? _637 : _636;
    assign _623 = _144 == _622;
    assign _643 = _623 ? _642 : _638;
    assign _621 = _144 == _620;
    assign _645 = _621 ? _644 : _643;
    assign _619 = _144 == _618;
    assign _646 = _619 ? _58 : _645;
    assign _617 = _144 == _616;
    assign _647 = _617 ? _116 : _646;
    assign _56 = _647;
    assign _142 = _141[7:7];
    assign _143 = ~ _142;
    assign _723 = _143 ? _56 : _721;
    assign _58 = sys_status;
    assign _709 = _641[7:0];
    assign _60 = sram1_rdata;
    assign _62 = sram0_rdata;
    assign _649 = _141[1:1];
    assign _648 = _163 == _555;
    assign _650 = _648 ? _649 : _545;
    assign _651 = _160 ? _650 : _545;
    assign _652 = _129 ? _545 : _651;
    assign _653 = _125 ? _652 : _545;
    assign _654 = _112 ? _653 : _545;
    assign _655 = _106 ? _545 : _654;
    assign _63 = _655;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _545 <= _543;
        else
            _545 <= _63;
    end
    assign _682 = _545 ? _60 : _62;
    assign _659 = _141[1:1];
    assign _660 = _658 ? _659 : _656;
    assign _657 = _163 == _555;
    assign _661 = _657 ? _660 : _656;
    assign _662 = _160 ? _661 : _656;
    assign _663 = _129 ? _656 : _662;
    assign _664 = _125 ? _663 : _656;
    assign _665 = _112 ? _664 : _656;
    assign _666 = _106 ? _656 : _665;
    assign _64 = _666;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _503 <= _501;
        else
            _503 <= _64;
    end
    assign _669 = _141[1:1];
    assign _670 = ~ _669;
    assign _658 = _141[7:7];
    assign _671 = _658 ? _670 : _667;
    assign _668 = _163 == _555;
    assign _672 = _668 ? _671 : _667;
    assign _673 = _160 ? _672 : _667;
    assign _674 = _129 ? _667 : _673;
    assign _675 = _125 ? _674 : _667;
    assign _676 = _112 ? _675 : _667;
    assign _677 = _106 ? _667 : _676;
    assign _65 = _677;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _506 <= _504;
        else
            _506 <= _65;
    end
    assign _678 = _506 | _503;
    assign _66 = _678;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _681 <= _679;
        else
            _681 <= _66;
    end
    assign _683 = _681 ? _682 : _641;
    assign _67 = _683;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _641 <= _639;
        else
            _641 <= _67;
    end
    assign _707 = _641[15:8];
    assign _69 = pee0_pc;
    assign _705 = _69[7:0];
    assign _71 = pee1_pc;
    assign _703 = _71[7:0];
    assign _73 = pee0_rx_dout;
    assign _75 = pee1_rx_dout;
    assign _699 = _163 == _698;
    assign _701 = _699 ? _75 : _700;
    assign _697 = _163 == _696;
    assign _702 = _697 ? _73 : _701;
    assign _695 = _163 == _694;
    assign _704 = _695 ? _703 : _702;
    assign _693 = _163 == _692;
    assign _706 = _693 ? _705 : _704;
    assign _691 = _163 == _690;
    assign _708 = _691 ? _707 : _706;
    assign _689 = _163 == _688;
    assign _710 = _689 ? _709 : _708;
    assign _687 = _163 == _686;
    assign _711 = _687 ? _58 : _710;
    assign _685 = _163 == _684;
    assign _712 = _685 ? _116 : _711;
    assign _76 = _712;
    assign _722 = _160 ? _721 : _76;
    assign _724 = _129 ? _723 : _722;
    assign _725 = _125 ? _724 : _721;
    assign _726 = _112 ? _725 : _721;
    assign _734 = _718 ? _733 : _726;
    assign _735 = _106 ? _721 : _734;
    assign _77 = _735;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _721 <= _719;
        else
            _721 <= _77;
    end
    assign _779 = _721[7:7];
    assign _780 = { _778, _779, gnd };
    assign _782 = _117 ? _781 : _780;
    assign _717 = ~ _160;
    assign _766 = _129 ? _765 : _128;
    assign _124 = _120 == _123;
    assign _737 = _120 + _736;
    assign _739 = _125 ? _738 : _737;
    assign _740 = _112 ? _739 : _120;
    assign _742 = _106 ? _741 : _740;
    assign _78 = _742;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _120 <= _118;
        else
            _120 <= _78;
    end
    assign _122 = _120 == _121;
    assign _144 = _141[6:0];
    assign _743 = _129 ? _144 : _163;
    assign _744 = _125 ? _743 : _163;
    assign _745 = _112 ? _744 : _163;
    assign _746 = _106 ? _163 : _745;
    assign _79 = _746;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _163 <= _161;
        else
            _163 <= _79;
    end
    assign _758 = _163 == _757;
    assign _759 = _758 ? _141 : _116;
    assign _139 = _132[3:0];
    assign _140 = { _139, _136 };
    assign _81 = host_io_in;
    assign _82 = _81;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _749 <= _747;
        else
            _749 <= _82;
    end
    assign _83 = _749;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _136 <= _134;
        else
            _136 <= _83;
    end
    assign _137 = _136[0:0];
    assign _750 = _112 ? _141 : _132;
    assign _751 = _106 ? _132 : _750;
    assign _84 = _751;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _132 <= _130;
        else
            _132 <= _84;
    end
    assign _133 = _132[6:0];
    assign _138 = { _133, _137 };
    assign _141 = _117 ? _140 : _138;
    assign _752 = _141[7:7];
    assign _753 = _129 ? _752 : _160;
    assign _754 = _125 ? _753 : _160;
    assign _755 = _112 ? _754 : _160;
    assign _756 = _106 ? _160 : _755;
    assign _85 = _756;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _160 <= _158;
        else
            _160 <= _85;
    end
    assign _760 = _160 ? _759 : _116;
    assign _129 = ~ _128;
    assign _761 = _129 ? _116 : _760;
    assign _762 = _125 ? _761 : _116;
    assign _763 = _112 ? _762 : _116;
    assign _764 = _106 ? _116 : _763;
    assign _86 = _764;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _116 <= _114;
        else
            _116 <= _86;
    end
    assign _117 = _116[5:5];
    assign _125 = _117 ? _124 : _122;
    assign _767 = _125 ? _766 : _128;
    assign _110 = _109[2:1];
    assign _112 = _110 == _111;
    assign _768 = _112 ? _767 : _128;
    assign _770 = _106 ? _769 : _768;
    assign _87 = _770;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _128 <= _126;
        else
            _128 <= _87;
    end
    assign _89 = host_sclk;
    assign _771 = _109[1:0];
    assign _772 = { _771, _89 };
    assign _90 = _772;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _109 <= _107;
        else
            _109 <= _90;
    end
    assign _713 = _109[2:1];
    assign _715 = _713 == _714;
    assign _716 = _715 & _128;
    assign _718 = _716 & _717;
    assign _783 = _718 ? _782 : _777;
    assign _92 = rst_n;
    assign _94 = clk;
    assign _96 = host_cs_n;
    assign _773 = _103[0:0];
    assign _774 = { _773, _96 };
    assign _97 = _774;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _103 <= _100;
        else
            _103 <= _97;
    end
    assign _104 = _103[1:1];
    assign _105 = ~ _104;
    assign _106 = ~ _105;
    assign _784 = _106 ? _777 : _783;
    assign _98 = _784;
    always @(posedge _94 or negedge _92) begin
        if (_92 == 0)
            _777 <= _775;
        else
            _777 <= _98;
    end

    /* aliases */

    /* output assignments */
    assign host_io_out = _777;
    assign host_io_oe = _605;
    assign sys_ctrl = _116;
    assign sram_addr = _585;
    assign sram_wdata = _531;
    assign sram0_we = _512;
    assign sram1_we = _509;
    assign sram0_re = _506;
    assign sram1_re = _503;
    assign pee0_cfg = _485;
    assign pee0_clkdiv = _467;
    assign pee0_lut_cfg = _457;
    assign pee0_codec_ext = _446;
    assign pee0_crc_width_ext = _435;
    assign pee0_crc_poly = _399;
    assign pee0_crc_seed = _364;
    assign pee0_tx_din = _355;
    assign pee0_tx_push = _352;
    assign pee0_rx_pop = _339;
    assign pee1_cfg = _311;
    assign pee1_clkdiv = _293;
    assign pee1_lut_cfg = _282;
    assign pee1_codec_ext = _271;
    assign pee1_crc_width_ext = _260;
    assign pee1_crc_poly = _224;
    assign pee1_crc_seed = _188;
    assign pee1_tx_din = _178;
    assign pee1_tx_push = _175;
    assign pee1_rx_pop = _156;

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
    rst_n,
    clk,
    ena,
    uo_out,
    uio_out,
    uio_oe
);

    input [7:0] uio_in;
    input [7:0] ui_in;
    input rst_n;
    input clk;
    input ena;
    output [7:0] uo_out;
    output [7:0] uio_out;
    output [7:0] uio_oe;

    /* signal declarations */
    wire [3:0] _192;
    wire [7:0] _193;
    wire [3:0] _198;
    wire [1:0] _197;
    wire [1:0] _195;
    wire [7:0] _199;
    wire _274;
    wire [2:0] _273;
    wire [5:0] _194;
    wire [2:0] _272;
    wire [7:0] _200;
    wire [7:0] _3;
    wire _188;
    wire _183;
    wire [7:0] _182;
    wire _173;
    wire _174;
    wire [1:0] _191;
    wire [1:0] _4;
    wire _171;
    wire _172;
    wire _175;
    wire _168 = 1'b0;
    wire _167 = 1'b0;
    wire _166;
    reg _169;
    wire _165;
    wire [1:0] _170;
    wire [1:0] _163;
    wire [7:0] _164;
    wire [31:0] _162;
    wire [31:0] _161;
    wire [7:0] _160;
    wire [7:0] _159;
    wire [7:0] _158;
    wire [15:0] _157;
    wire [15:0] _156;
    wire _155;
    wire _153;
    wire [15:0] _5;
    wire [15:0] _224 = 16'b0000000000000000;
    wire [15:0] _223 = 16'b0000000000000000;
    wire [8:0] _222 = 9'b000000000;
    wire [15:0] _220 = 16'b1111111111111111;
    wire [15:0] _201;
    wire [15:0] _6;
    wire [15:0] _219;
    wire [8:0] _202;
    wire [8:0] _7;
    wire [8:0] _203;
    wire [8:0] _8;
    wire [8:0] _215;
    wire [8:0] _217;
    wire _212;
    wire _210;
    wire _204;
    wire _9;
    wire _211;
    wire _213;
    wire _208;
    wire _205;
    wire _10;
    wire _206;
    wire _11;
    wire _207;
    wire _209;
    wire _214;
    wire [15:0] _226;
    wire [15:0] _12;
    wire [15:0] _13;
    wire [8:0] _227;
    wire [8:0] _14;
    wire [8:0] _228;
    wire [8:0] _15;
    wire _75;
    wire _74;
    wire [1:0] _68 = 2'b00;
    wire [1:0] _67;
    wire _69;
    wire _73;
    wire _229;
    wire _16;
    wire _230;
    wire _17;
    wire _59;
    wire _231;
    wire _18;
    wire [7:0] _232;
    wire [7:0] _19;
    wire _143;
    wire _141;
    wire _233;
    wire _20;
    wire [7:0] _234;
    wire [7:0] _21;
    wire [7:0] _178;
    wire [7:0] _179;
    wire _140;
    wire _177;
    wire _176;
    wire [9:0] _181;
    wire _235;
    wire _22;
    wire _138;
    wire _236;
    wire _23;
    wire _136;
    wire _135;
    wire _137;
    wire _139;
    wire _142;
    wire _144;
    wire _134;
    wire _145;
    wire [7:0] _237;
    wire [7:0] _24;
    wire _238;
    wire _25;
    wire _133;
    wire [9:0] _147;
    wire _148;
    wire _132;
    wire _239;
    wire _26;
    wire [7:0] _240;
    wire [7:0] _27;
    wire [7:0] _127;
    wire [7:0] _128;
    wire _124;
    wire _121;
    wire _241;
    wire _28;
    wire _119;
    wire _123;
    wire _185;
    wire [7:0] _242;
    wire [7:0] _29;
    wire _243;
    wire _30;
    wire _184;
    wire [9:0] _187;
    wire _244;
    wire _31;
    wire _117;
    wire _116;
    wire _118;
    wire _120;
    wire _122;
    wire _125;
    wire _115;
    wire _126;
    wire _114;
    wire [9:0] _130;
    wire [7:0] _131;
    wire _111;
    wire _112;
    wire [1:0] _151;
    wire [1:0] _32;
    wire _109;
    wire _110;
    wire _113;
    wire [1:0] _71 = 2'b00;
    wire [1:0] _70;
    wire _72;
    wire _106 = 1'b0;
    wire _105 = 1'b0;
    wire _104;
    reg _107;
    wire _103;
    wire [1:0] _108;
    wire [2:0] _101;
    wire [5:0] _98 = 6'b000000;
    wire [5:0] _97 = 6'b000000;
    wire [5:0] _95 = 6'b000000;
    wire [5:0] _94 = 6'b000000;
    wire [5:0] _93;
    reg [5:0] _96;
    reg [5:0] _99;
    wire [2:0] _100;
    wire [3:0] _65 = 4'b0000;
    wire [3:0] _64 = 4'b0000;
    wire [3:0] _62 = 4'b0000;
    wire [3:0] _61 = 4'b0000;
    wire [3:0] _60;
    reg [3:0] _63;
    reg [3:0] _66;
    wire [1:0] _92;
    wire [7:0] _102;
    wire [15:0] _265 = 16'b0000000000000000;
    wire [15:0] _264 = 16'b0000000000000000;
    wire [8:0] _263 = 9'b000000000;
    wire gnd = 1'b0;
    wire [15:0] _262 = 16'b1111111111111111;
    wire [15:0] _218;
    wire [15:0] _245;
    wire [15:0] _33;
    wire [15:0] _261;
    wire [8:0] _216;
    wire [8:0] _246;
    wire [8:0] _34;
    wire [8:0] _247;
    wire [8:0] _35;
    wire [8:0] _259;
    wire [8:0] _260;
    wire _256;
    wire _254;
    wire _248;
    wire _36;
    wire _255;
    wire _257;
    wire _252;
    wire _249;
    wire _37;
    wire _250;
    wire _38;
    wire _251;
    wire _253;
    wire _258;
    wire [15:0] _267;
    wire [15:0] _39;
    wire [31:0] _91;
    wire [31:0] _90;
    wire [7:0] _89;
    wire [7:0] _88;
    wire [7:0] _87;
    wire [15:0] _86;
    wire [15:0] _85;
    wire _84;
    wire _81;
    wire _82;
    wire _80;
    wire _83;
    wire [73:0] _150;
    wire _268;
    wire _40;
    wire [7:0] _76;
    wire [7:0] _42;
    wire [3:0] _58;
    wire _57;
    wire [7:0] _44;
    wire _56;
    wire [304:0] _78;
    wire [7:0] _79;
    wire _152;
    wire _154;
    wire [1:0] _52 = 2'b00;
    wire [1:0] _51 = 2'b00;
    wire _46;
    wire vdd = 1'b1;
    wire _269;
    wire [1:0] _270;
    wire [1:0] _47;
    reg [1:0] _54;
    wire _55;
    wire _49;
    wire [73:0] _190;
    wire [5:0] _196;
    wire _271;
    wire [7:0] _275;

    /* logic */
    assign _192 = _78[7:4];
    assign _193 = { _151, _191, _192 };
    assign _198 = _78[3:0];
    assign _197 = _196[5:4];
    assign _195 = _194[5:4];
    assign _199 = { _195, _197, _198 };
    assign _274 = _231 | _268;
    assign _273 = _196[2:0];
    assign _194 = _150[42:37];
    assign _272 = _194[2:0];
    assign _200 = _150[62:55];
    assign _3 = _200;
    assign _188 = _187[9:9];
    assign _183 = _181[8:8];
    assign _182 = _181[7:0];
    assign _173 = _66[0:0];
    assign _174 = ~ _173;
    assign _191 = _190[44:43];
    assign _4 = _191;
    assign _171 = _4[0:0];
    assign _172 = ~ _171;
    assign _175 = _172 & _174;
    assign _166 = _99[0:0];
    always @(posedge _49 or negedge _55) begin
        if (_55 == 0)
            _169 <= _167;
        else
            _169 <= _166;
    end
    assign _165 = _99[0:0];
    assign _170 = { _165, _169 };
    assign _163 = _66[1:0];
    assign _164 = { _163, _99 };
    assign _162 = _78[164:133];
    assign _161 = _78[132:101];
    assign _160 = _78[100:93];
    assign _159 = _78[92:85];
    assign _158 = _78[84:77];
    assign _157 = _78[76:61];
    assign _156 = _78[60:45];
    assign _155 = _79[2:2];
    assign _153 = ~ _81;
    assign _5 = _39;
    assign _201 = _190[36:21];
    assign _6 = _201;
    assign _219 = _81 ? _218 : _6;
    assign _202 = _190[20:12];
    assign _7 = _202;
    assign _203 = _190[9:1];
    assign _8 = _203;
    assign _215 = _11 ? _7 : _8;
    assign _217 = _81 ? _216 : _215;
    assign _212 = _78[43:43];
    assign _210 = ~ _10;
    assign _204 = _190[0:0];
    assign _9 = _204;
    assign _211 = _11 ? _210 : _9;
    assign _213 = _81 ? _212 : _211;
    assign _208 = _78[41:41];
    assign _205 = _190[11:11];
    assign _10 = _205;
    assign _206 = _190[10:10];
    assign _11 = _206;
    assign _207 = _11 & _10;
    assign _209 = _81 ? _208 : _207;
    assign _214 = _209 | _213;
    RM_IHPSG13_1P_512x16_c2_bm_bist
        u_sram0
        ( .A_CLK(_49), .A_MEN(_214), .A_WEN(_209), .A_REN(_213), .A_ADDR(_217), .A_DIN(_219), .A_DLY(vdd), .A_BM(_220), .A_BIST_CLK(gnd), .A_BIST_EN(gnd), .A_BIST_MEN(gnd), .A_BIST_WEN(gnd), .A_BIST_REN(gnd), .A_BIST_ADDR(_222), .A_BIST_DIN(_223), .A_BIST_BM(_224), .A_DOUT(_226[15:0]) );
    assign _12 = _226;
    assign _13 = _12;
    assign _227 = _150[73:65];
    assign _14 = _227;
    assign _228 = _190[73:65];
    assign _15 = _228;
    assign _75 = ~ _31;
    assign _74 = ~ _23;
    assign _67 = _66[1:0];
    assign _69 = _67 == _68;
    assign _73 = _69 | _72;
    assign _229 = _150[64:64];
    assign _16 = _229;
    assign _230 = _190[64:64];
    assign _17 = _230;
    assign _59 = _17 | _16;
    assign _231 = _190[63:63];
    assign _18 = _231;
    assign _232 = _190[62:55];
    assign _19 = _232;
    assign _143 = ~ _134;
    assign _141 = ~ _140;
    assign _233 = _190[45:45];
    assign _20 = _233;
    assign _234 = _147[7:0];
    assign _21 = _234;
    assign _178 = _78[172:165];
    assign _179 = _144 ? _21 : _178;
    assign _140 = _78[173:173];
    assign _177 = _140 | _144;
    assign _176 = _79[2:2];
    jpe_fifo
        u_pee0_tx_fifo
        ( .clk(_49), .rst_n(_55), .clear(_176), .push(_177), .din(_179), .pop(_20), .full(_181[9:9]), .empty(_181[8:8]), .dout(_181[7:0]) );
    assign _235 = _181[9:9];
    assign _22 = _235;
    assign _138 = ~ _22;
    assign _236 = _147[8:8];
    assign _23 = _236;
    assign _136 = ~ _23;
    assign _135 = _79[7:7];
    assign _137 = _135 & _136;
    assign _139 = _137 & _138;
    assign _142 = _139 & _141;
    assign _144 = _142 & _143;
    assign _134 = _78[304:304];
    assign _145 = _134 | _144;
    assign _237 = _150[53:46];
    assign _24 = _237;
    assign _238 = _150[54:54];
    assign _25 = _238;
    assign _133 = _79[3:3];
    jpe_fifo
        u_pee1_rx_fifo
        ( .clk(_49), .rst_n(_55), .clear(_133), .push(_25), .din(_24), .pop(_145), .full(_147[9:9]), .empty(_147[8:8]), .dout(_147[7:0]) );
    assign _148 = _147[9:9];
    assign _132 = _130[8:8];
    assign _239 = _150[45:45];
    assign _26 = _239;
    assign _240 = _187[7:0];
    assign _27 = _240;
    assign _127 = _78[302:295];
    assign _128 = _125 ? _27 : _127;
    assign _124 = ~ _123;
    assign _121 = ~ _115;
    assign _241 = _130[9:9];
    assign _28 = _241;
    assign _119 = ~ _28;
    assign _123 = _78[174:174];
    assign _185 = _123 | _125;
    assign _242 = _190[53:46];
    assign _29 = _242;
    assign _243 = _190[54:54];
    assign _30 = _243;
    assign _184 = _79[2:2];
    jpe_fifo
        u_pee0_rx_fifo
        ( .clk(_49), .rst_n(_55), .clear(_184), .push(_30), .din(_29), .pop(_185), .full(_187[9:9]), .empty(_187[8:8]), .dout(_187[7:0]) );
    assign _244 = _187[8:8];
    assign _31 = _244;
    assign _117 = ~ _31;
    assign _116 = _79[6:6];
    assign _118 = _116 & _117;
    assign _120 = _118 & _119;
    assign _122 = _120 & _121;
    assign _125 = _122 & _124;
    assign _115 = _78[303:303];
    assign _126 = _115 | _125;
    assign _114 = _79[3:3];
    jpe_fifo
        u_pee1_tx_fifo
        ( .clk(_49), .rst_n(_55), .clear(_114), .push(_126), .din(_128), .pop(_26), .full(_130[9:9]), .empty(_130[8:8]), .dout(_130[7:0]) );
    assign _131 = _130[7:0];
    assign _111 = _66[2:2];
    assign _112 = ~ _111;
    assign _151 = _150[44:43];
    assign _32 = _151;
    assign _109 = _32[0:0];
    assign _110 = ~ _109;
    assign _113 = _110 & _112;
    assign _70 = _66[3:2];
    assign _72 = _70 == _71;
    assign _104 = _99[3:3];
    always @(posedge _49 or negedge _55) begin
        if (_55 == 0)
            _107 <= _105;
        else
            _107 <= _104;
    end
    assign _103 = _99[3:3];
    assign _108 = { _103, _107 };
    assign _101 = _99[5:3];
    assign _93 = _44[7:2];
    always @(posedge _49 or negedge _55) begin
        if (_55 == 0)
            _96 <= _94;
        else
            _96 <= _93;
    end
    always @(posedge _49 or negedge _55) begin
        if (_55 == 0)
            _99 <= _97;
        else
            _99 <= _96;
    end
    assign _100 = _99[2:0];
    assign _60 = _42[7:4];
    always @(posedge _49 or negedge _55) begin
        if (_55 == 0)
            _63 <= _61;
        else
            _63 <= _60;
    end
    always @(posedge _49 or negedge _55) begin
        if (_55 == 0)
            _66 <= _64;
        else
            _66 <= _63;
    end
    assign _92 = _66[3:2];
    assign _102 = { _92, _100, _101 };
    assign _218 = _78[40:25];
    assign _245 = _150[36:21];
    assign _33 = _245;
    assign _261 = _81 ? _218 : _33;
    assign _216 = _78[24:16];
    assign _246 = _150[20:12];
    assign _34 = _246;
    assign _247 = _150[9:1];
    assign _35 = _247;
    assign _259 = _38 ? _34 : _35;
    assign _260 = _81 ? _216 : _259;
    assign _256 = _78[44:44];
    assign _254 = ~ _37;
    assign _248 = _150[0:0];
    assign _36 = _248;
    assign _255 = _38 ? _254 : _36;
    assign _257 = _81 ? _256 : _255;
    assign _252 = _78[42:42];
    assign _249 = _150[11:11];
    assign _37 = _249;
    assign _250 = _150[10:10];
    assign _38 = _250;
    assign _251 = _38 & _37;
    assign _253 = _81 ? _252 : _251;
    assign _258 = _253 | _257;
    RM_IHPSG13_1P_512x16_c2_bm_bist
        u_sram1
        ( .A_CLK(_49), .A_MEN(_258), .A_WEN(_253), .A_REN(_257), .A_ADDR(_260), .A_DIN(_261), .A_DLY(vdd), .A_BM(_262), .A_BIST_CLK(gnd), .A_BIST_EN(gnd), .A_BIST_MEN(gnd), .A_BIST_WEN(gnd), .A_BIST_REN(gnd), .A_BIST_ADDR(_263), .A_BIST_DIN(_264), .A_BIST_BM(_265), .A_DOUT(_267[15:0]) );
    assign _39 = _267;
    assign _91 = _78[294:263];
    assign _90 = _78[262:231];
    assign _89 = _78[230:223];
    assign _88 = _78[222:215];
    assign _87 = _78[214:207];
    assign _86 = _78[206:191];
    assign _85 = _78[190:175];
    assign _84 = _79[3:3];
    assign _81 = _79[4:4];
    assign _82 = ~ _81;
    assign _80 = _79[1:1];
    assign _83 = _80 & _82;
    jpe_pee
        u_pee1
        ( .clk(_49), .rst_n(_55), .run_en(_83), .soft_rst(_84), .cfg_reg(_85), .clkdiv_inc(_86), .lut_cfg(_87), .codec_ext(_88), .crc_width_ext(_89), .crc_poly(_90), .crc_seed(_91), .sram_dout(_39), .pins_in(_102), .rx_hist_pair(_108), .se0_detect(_72), .bus_collision(_113), .tx_fifo_dout(_131), .tx_fifo_empty(_132), .rx_fifo_full(_148), .mbox_in(_19), .pc_dbg(_150[73:65]), .stack_ovf(_150[64:64]), .irq_out(_150[63:63]), .mbox_out(_150[62:55]), .rx_fifo_push(_150[54:54]), .rx_fifo_din(_150[53:46]), .tx_fifo_pop(_150[45:45]), .pins_oe(_150[44:43]), .pins_out(_150[42:37]), .sram_data_wdata(_150[36:21]), .sram_data_addr(_150[20:12]), .sram_data_we(_150[11:11]), .sram_data_req(_150[10:10]), .sram_addr(_150[9:1]), .sram_ren(_150[0:0]) );
    assign _268 = _150[63:63];
    assign _40 = _268;
    assign _76 = { _40, _18, _59, _73, _74, _75, _28, _22 };
    assign _42 = uio_in;
    assign _58 = _42[3:0];
    assign _57 = _44[1:1];
    assign _44 = ui_in;
    assign _56 = _44[0:0];
    jpe_host
        u_host
        ( .clk(_49), .rst_n(_55), .host_cs_n(_56), .host_sclk(_57), .host_io_in(_58), .sys_status(_76), .pee0_pc(_15), .pee1_pc(_14), .sram0_rdata(_13), .sram1_rdata(_5), .pee0_rx_dout(_27), .pee1_rx_dout(_21), .pee1_rx_pop(_78[304:304]), .pee1_tx_push(_78[303:303]), .pee1_tx_din(_78[302:295]), .pee1_crc_seed(_78[294:263]), .pee1_crc_poly(_78[262:231]), .pee1_crc_width_ext(_78[230:223]), .pee1_codec_ext(_78[222:215]), .pee1_lut_cfg(_78[214:207]), .pee1_clkdiv(_78[206:191]), .pee1_cfg(_78[190:175]), .pee0_rx_pop(_78[174:174]), .pee0_tx_push(_78[173:173]), .pee0_tx_din(_78[172:165]), .pee0_crc_seed(_78[164:133]), .pee0_crc_poly(_78[132:101]), .pee0_crc_width_ext(_78[100:93]), .pee0_codec_ext(_78[92:85]), .pee0_lut_cfg(_78[84:77]), .pee0_clkdiv(_78[76:61]), .pee0_cfg(_78[60:45]), .sram1_re(_78[44:44]), .sram0_re(_78[43:43]), .sram1_we(_78[42:42]), .sram0_we(_78[41:41]), .sram_wdata(_78[40:25]), .sram_addr(_78[24:16]), .sys_ctrl(_78[15:8]), .host_io_oe(_78[7:4]), .host_io_out(_78[3:0]) );
    assign _79 = _78[15:8];
    assign _152 = _79[0:0];
    assign _154 = _152 & _153;
    assign _46 = rst_n;
    assign _269 = _54[0:0];
    assign _270 = { _269, vdd };
    assign _47 = _270;
    always @(posedge _49 or negedge _46) begin
        if (_46 == 0)
            _54 <= _51;
        else
            _54 <= _47;
    end
    assign _55 = _54[1:1];
    assign _49 = clk;
    jpe_pee
        u_pee0
        ( .clk(_49), .rst_n(_55), .run_en(_154), .soft_rst(_155), .cfg_reg(_156), .clkdiv_inc(_157), .lut_cfg(_158), .codec_ext(_159), .crc_width_ext(_160), .crc_poly(_161), .crc_seed(_162), .sram_dout(_12), .pins_in(_164), .rx_hist_pair(_170), .se0_detect(_69), .bus_collision(_175), .tx_fifo_dout(_182), .tx_fifo_empty(_183), .rx_fifo_full(_188), .mbox_in(_3), .pc_dbg(_190[73:65]), .stack_ovf(_190[64:64]), .irq_out(_190[63:63]), .mbox_out(_190[62:55]), .rx_fifo_push(_190[54:54]), .rx_fifo_din(_190[53:46]), .tx_fifo_pop(_190[45:45]), .pins_oe(_190[44:43]), .pins_out(_190[42:37]), .sram_data_wdata(_190[36:21]), .sram_data_addr(_190[20:12]), .sram_data_we(_190[11:11]), .sram_data_req(_190[10:10]), .sram_addr(_190[9:1]), .sram_ren(_190[0:0]) );
    assign _196 = _190[42:37];
    assign _271 = _196[3:3];
    assign _275 = { _271, _272, _273, _274 };

    /* aliases */

    /* output assignments */
    assign uo_out = _275;
    assign uio_out = _199;
    assign uio_oe = _193;

endmodule
