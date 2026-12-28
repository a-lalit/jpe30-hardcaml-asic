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
    wire [31:0] _207;
    wire [31:0] _202;
    wire [31:0] _203;
    wire [30:0] _199;
    wire [31:0] _200;
    wire [31:0] _201;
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
    wire _168;
    wire _167;
    wire _166;
    wire _165;
    reg _197;
    wire _198;
    wire [31:0] _204;
    wire [31:0] _6;
    wire [31:0] _161;
    wire [31:0] _162;
    wire [31:0] _163;
    wire [30:0] _159;
    wire gnd = 1'b0;
    wire [31:0] _160;
    wire [31:0] _154 = 32'b11111111111111111111111111111111;
    wire [31:0] _153 = 32'b01111111111111111111111111111111;
    wire [31:0] _152 = 32'b00111111111111111111111111111111;
    wire [31:0] _151 = 32'b00011111111111111111111111111111;
    wire [31:0] _150 = 32'b00001111111111111111111111111111;
    wire [31:0] _149 = 32'b00000111111111111111111111111111;
    wire [31:0] _148 = 32'b00000011111111111111111111111111;
    wire [31:0] _147 = 32'b00000001111111111111111111111111;
    wire [31:0] _146 = 32'b00000000111111111111111111111111;
    wire [31:0] _145 = 32'b00000000011111111111111111111111;
    wire [31:0] _144 = 32'b00000000001111111111111111111111;
    wire [31:0] _143 = 32'b00000000000111111111111111111111;
    wire [31:0] _142 = 32'b00000000000011111111111111111111;
    wire [31:0] _141 = 32'b00000000000001111111111111111111;
    wire [31:0] _140 = 32'b00000000000000111111111111111111;
    wire [31:0] _139 = 32'b00000000000000011111111111111111;
    wire [31:0] _138 = 32'b00000000000000001111111111111111;
    wire [31:0] _137 = 32'b00000000000000000111111111111111;
    wire [31:0] _136 = 32'b00000000000000000011111111111111;
    wire [31:0] _135 = 32'b00000000000000000001111111111111;
    wire [31:0] _134 = 32'b00000000000000000000111111111111;
    wire [31:0] _133 = 32'b00000000000000000000011111111111;
    wire [31:0] _132 = 32'b00000000000000000000001111111111;
    wire [31:0] _131 = 32'b00000000000000000000000111111111;
    wire [31:0] _130 = 32'b00000000000000000000000011111111;
    wire [31:0] _129 = 32'b00000000000000000000000001111111;
    wire [31:0] _128 = 32'b00000000000000000000000000111111;
    wire [31:0] _127 = 32'b00000000000000000000000000011111;
    wire [31:0] _126 = 32'b00000000000000000000000000001111;
    wire [31:0] _125 = 32'b00000000000000000000000000000111;
    wire [31:0] _124 = 32'b00000000000000000000000000000011;
    wire [31:0] _123 = 32'b00000000000000000000000000000001;
    wire [5:0] _120 = 6'b000001;
    wire [5:0] _117 = 6'b100000;
    wire [5:0] _116 = 6'b000101;
    wire [5:0] _115 = 6'b010000;
    wire [5:0] _114 = 6'b100000;
    wire [1:0] _8;
    reg [5:0] _118;
    wire [5:0] _112 = 6'b000000;
    wire [5:0] _10;
    wire _113;
    wire [5:0] _119;
    wire [5:0] _121;
    wire [4:0] _122;
    reg [31:0] _155;
    wire [31:0] _156;
    wire _157;
    wire _158;
    wire [31:0] _164;
    wire _12;
    wire [31:0] _205;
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
    wire [31:0] _206;
    wire _34;
    wire [31:0] _208;
    wire [31:0] _35;
    reg [31:0] _111;

    /* logic */
    assign _50 = ~ _49;
    assign _44 = _42 == _43;
    assign _51 = _44 ? _50 : gnd;
    assign _4 = seed;
    assign _207 = _4 & _155;
    assign _202 = _201 ^ _161;
    assign _203 = _202 & _155;
    assign _199 = _156[30:0];
    assign _200 = { _199, gnd };
    assign _201 = _200 & _155;
    assign _196 = _156[31:31];
    assign _195 = _156[30:30];
    assign _194 = _156[29:29];
    assign _193 = _156[28:28];
    assign _192 = _156[27:27];
    assign _191 = _156[26:26];
    assign _190 = _156[25:25];
    assign _189 = _156[24:24];
    assign _188 = _156[23:23];
    assign _187 = _156[22:22];
    assign _186 = _156[21:21];
    assign _185 = _156[20:20];
    assign _184 = _156[19:19];
    assign _183 = _156[18:18];
    assign _182 = _156[17:17];
    assign _181 = _156[16:16];
    assign _180 = _156[15:15];
    assign _179 = _156[14:14];
    assign _178 = _156[13:13];
    assign _177 = _156[12:12];
    assign _176 = _156[11:11];
    assign _175 = _156[10:10];
    assign _174 = _156[9:9];
    assign _173 = _156[8:8];
    assign _172 = _156[7:7];
    assign _171 = _156[6:6];
    assign _170 = _156[5:5];
    assign _169 = _156[4:4];
    assign _168 = _156[3:3];
    assign _167 = _156[2:2];
    assign _166 = _156[1:1];
    assign _165 = _156[0:0];
    always @* begin
        case (_122)
        0: _197 <= _165;
        1: _197 <= _166;
        2: _197 <= _167;
        3: _197 <= _168;
        4: _197 <= _169;
        5: _197 <= _170;
        6: _197 <= _171;
        7: _197 <= _172;
        8: _197 <= _173;
        9: _197 <= _174;
        10: _197 <= _175;
        11: _197 <= _176;
        12: _197 <= _177;
        13: _197 <= _178;
        14: _197 <= _179;
        15: _197 <= _180;
        16: _197 <= _181;
        17: _197 <= _182;
        18: _197 <= _183;
        19: _197 <= _184;
        20: _197 <= _185;
        21: _197 <= _186;
        22: _197 <= _187;
        23: _197 <= _188;
        24: _197 <= _189;
        25: _197 <= _190;
        26: _197 <= _191;
        27: _197 <= _192;
        28: _197 <= _193;
        29: _197 <= _194;
        30: _197 <= _195;
        default: _197 <= _196;
        endcase
    end
    assign _198 = _197 ^ _21;
    assign _204 = _198 ? _203 : _201;
    assign _6 = poly;
    assign _161 = _6 & _155;
    assign _162 = _160 ^ _161;
    assign _163 = _162 & _155;
    assign _159 = _156[31:1];
    assign _160 = { gnd, _159 };
    assign _8 = crc_width;
    always @* begin
        case (_8)
        0: _118 <= _114;
        1: _118 <= _115;
        2: _118 <= _116;
        default: _118 <= _117;
        endcase
    end
    assign _10 = crc_width_ext;
    assign _113 = _10 == _112;
    assign _119 = _113 ? _118 : _10;
    assign _121 = _119 - _120;
    assign _122 = _121[4:0];
    always @* begin
        case (_122)
        0: _155 <= _123;
        1: _155 <= _124;
        2: _155 <= _125;
        3: _155 <= _126;
        4: _155 <= _127;
        5: _155 <= _128;
        6: _155 <= _129;
        7: _155 <= _130;
        8: _155 <= _131;
        9: _155 <= _132;
        10: _155 <= _133;
        11: _155 <= _134;
        12: _155 <= _135;
        13: _155 <= _136;
        14: _155 <= _137;
        15: _155 <= _138;
        16: _155 <= _139;
        17: _155 <= _140;
        18: _155 <= _141;
        19: _155 <= _142;
        20: _155 <= _143;
        21: _155 <= _144;
        22: _155 <= _145;
        23: _155 <= _146;
        24: _155 <= _147;
        25: _155 <= _148;
        26: _155 <= _149;
        27: _155 <= _150;
        28: _155 <= _151;
        29: _155 <= _152;
        30: _155 <= _153;
        default: _155 <= _154;
        endcase
    end
    assign _156 = _111 & _155;
    assign _157 = _156[0:0];
    assign _158 = _157 ^ _21;
    assign _164 = _158 ? _163 : _160;
    assign _12 = crc_msb_first;
    assign _205 = _12 ? _204 : _164;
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
    assign _206 = _108 ? _205 : _111;
    assign _34 = crc_init;
    assign _208 = _34 ? _207 : _206;
    assign _35 = _208;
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
    wire _192 = 1'b0;
    wire _191 = 1'b0;
    wire _230 = 1'b0;
    wire _221 = 1'b1;
    wire _222;
    wire _223;
    wire _190;
    wire _224;
    wire _225;
    wire _226;
    wire _227;
    wire _228;
    wire _229;
    wire _231;
    wire _2;
    reg _193;
    wire _235 = 1'b0;
    wire _234 = 1'b0;
    wire _248 = 1'b0;
    wire _240;
    wire [2:0] _238 = 3'b100;
    wire _239;
    wire _241;
    wire _233;
    wire _242;
    wire _243;
    wire _244;
    wire _245;
    wire _246;
    wire _247;
    wire _249;
    wire _4;
    reg _236;
    wire [7:0] _253 = 8'b00000000;
    wire [7:0] _252 = 8'b00000000;
    wire [2:0] _257 = 3'b001;
    wire [2:0] _256;
    wire _258;
    wire [7:0] _262;
    wire [7:0] _263;
    wire _251;
    wire [7:0] _264;
    wire [7:0] _265;
    wire [7:0] _266;
    wire [7:0] _267;
    wire [7:0] _268;
    wire [7:0] _269;
    wire [7:0] _270;
    wire [7:0] _6;
    reg [7:0] _254;
    wire _292;
    wire [2:0] _289 = 3'b000;
    wire [2:0] _288;
    wire _290;
    wire _285;
    wire _286;
    wire [2:0] _282 = 3'b100;
    wire _283;
    wire _284;
    wire _287;
    wire _291;
    wire _293;
    wire _303;
    wire [2:0] _300 = 3'b000;
    wire [2:0] _299;
    wire _301;
    wire _297;
    wire [2:0] _294 = 3'b100;
    wire _295;
    wire _296;
    wire _298;
    wire _302;
    wire _304;
    wire [1:0] _477 = 2'b00;
    wire [1:0] _475 = 2'b11;
    wire _309 = 1'b0;
    wire _308 = 1'b0;
    wire _441 = 1'b0;
    wire _432 = 1'b1;
    wire _433;
    wire _430;
    wire [2:0] _327 = 3'b001;
    wire _328;
    wire _431;
    wire _326;
    wire _434;
    wire _320 = 1'b1;
    wire _321;
    wire _316;
    wire _317;
    wire _314;
    wire _318;
    wire _312;
    wire _322;
    wire _307;
    wire _323;
    wire _306;
    wire _435;
    wire _436;
    wire _437;
    wire _438;
    wire _439;
    wire _440;
    wire _442;
    wire _11;
    reg _310;
    wire _446 = 1'b0;
    wire _445 = 1'b0;
    wire _468 = 1'b0;
    wire _459 = 1'b1;
    wire _460;
    wire _458;
    wire _461;
    wire _454 = 1'b1;
    wire _455;
    wire _451;
    wire _450;
    wire _315;
    wire _452;
    wire [2:0] _313 = 3'b001;
    wire _449;
    wire _453;
    wire _448;
    wire _456;
    wire _444;
    wire _457;
    wire _443;
    wire _462;
    wire _463;
    wire _464;
    wire _465;
    wire _466;
    wire _467;
    wire _469;
    wire _12;
    reg _447;
    wire [1:0] _474;
    wire [1:0] _476;
    wire _470;
    wire [1:0] _478;
    wire [3:0] _696;
    wire [1:0] _695 = 2'b00;
    wire [5:0] _697;
    wire _482 = 1'b0;
    wire _481 = 1'b0;
    wire _508 = 1'b0;
    wire _499;
    wire _497;
    wire _495;
    wire _494;
    wire _496;
    wire _492;
    wire _498;
    wire _490;
    wire _500;
    wire _488;
    wire _501;
    wire _485;
    wire _484;
    wire _486;
    wire _480;
    wire _487;
    wire _479;
    wire _502;
    wire _503;
    wire _504;
    wire _505;
    wire _506;
    wire _507;
    wire _509;
    wire _14;
    reg _483;
    wire _516 = 1'b0;
    wire _515 = 1'b0;
    wire _552 = 1'b0;
    wire _544;
    wire _542;
    wire _540;
    wire _539;
    wire _541;
    wire _538;
    wire _543;
    wire _537;
    wire _545;
    wire _534;
    wire _533;
    wire _535;
    wire _530;
    wire _528;
    wire _526;
    wire _524;
    wire _527;
    wire _522;
    wire _529;
    wire [1:0] _519 = 2'b01;
    wire _520;
    wire _531;
    wire _532;
    wire _511;
    wire _536;
    wire _510;
    wire _546;
    wire _547;
    wire _548;
    wire _549;
    wire _550;
    wire _551;
    wire _553;
    wire _15;
    reg _517;
    wire _557 = 1'b0;
    wire _556 = 1'b0;
    wire _585 = 1'b0;
    wire _577;
    wire _575;
    wire _573;
    wire _572;
    wire _574;
    wire _571;
    wire _576;
    wire _570;
    wire _578;
    wire _567;
    wire _566;
    wire _568;
    wire _563;
    wire _561;
    wire _560;
    wire _562;
    wire [1:0] _521 = 2'b10;
    wire _559;
    wire _564;
    wire _565;
    wire _555;
    wire _569;
    wire _554;
    wire _579;
    wire _580;
    wire _581;
    wire _582;
    wire _583;
    wire _584;
    wire _586;
    wire _16;
    reg _558;
    wire _590 = 1'b0;
    wire _589 = 1'b0;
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
    wire [1:0] _523 = 2'b11;
    wire _592;
    wire _594;
    wire [2:0] _512 = 3'b000;
    wire _513;
    wire _514;
    wire _595;
    wire _588;
    wire _599;
    wire _587;
    wire _609;
    wire _610;
    wire _611;
    wire _612;
    wire _613;
    wire _614;
    wire _616;
    wire _17;
    reg _591;
    wire _620 = 1'b0;
    wire _619 = 1'b0;
    wire _655 = 1'b0;
    wire _647;
    wire _645;
    wire _643;
    wire _641;
    wire _640;
    wire _642;
    wire _639;
    wire _644;
    wire _638;
    wire _646;
    wire _637;
    wire _648;
    wire _632 = 1'b0;
    wire _631;
    wire _633;
    wire _627;
    wire _634;
    wire _625;
    wire _624;
    wire _626;
    wire _622;
    wire _635;
    wire _618;
    wire _636;
    wire _617;
    wire _649;
    wire _650;
    wire _651;
    wire _652;
    wire _653;
    wire _654;
    wire _656;
    wire _18;
    reg _621;
    wire _660 = 1'b0;
    wire _659 = 1'b0;
    wire _692 = 1'b0;
    wire _329;
    wire _429;
    wire _683;
    wire _684;
    wire _681;
    wire _679;
    wire _677;
    wire [2:0] _493 = 3'b111;
    wire _676;
    wire _678;
    wire [2:0] _491 = 3'b110;
    wire _675;
    wire _680;
    wire [2:0] _489 = 3'b101;
    wire _674;
    wire _682;
    wire [2:0] _325 = 3'b000;
    wire _673;
    wire _685;
    wire _668 = 1'b0;
    wire _666;
    wire _667;
    wire [4:0] _629 = 5'b00000;
    wire [4:0] _628;
    wire _630;
    wire _669;
    wire _670;
    wire _664;
    wire [2:0] _623 = 3'b101;
    wire _663;
    wire _665;
    wire [2:0] _311 = 3'b000;
    wire _662;
    wire _671;
    wire _658;
    wire _672;
    wire _657;
    wire _686;
    wire _687;
    wire _688;
    wire _689;
    wire _690;
    wire _691;
    wire _693;
    wire _19;
    reg _661;
    wire [5:0] _694;
    wire _472;
    wire _319;
    wire _471;
    wire _473;
    wire [5:0] _698;
    wire [7:0] _699 = 8'b00000000;
    wire [15:0] _700;
    wire [6:0] _705 = 7'b0000000;
    wire [6:0] _704 = 7'b0000000;
    wire [6:0] _728 = 7'b0000000;
    wire [6:0] _723 = 7'b0000001;
    wire [6:0] _724;
    wire [6:0] _716 = 7'b0000001;
    wire [6:0] _717;
    wire [6:0] _718;
    wire [6:0] _719;
    wire [6:0] _710;
    wire [2:0] _708 = 3'b101;
    wire _709;
    wire [6:0] _711;
    wire _703;
    wire [6:0] _712;
    wire _701;
    wire [6:0] _720;
    wire [6:0] _721;
    wire [6:0] _722;
    wire [6:0] _725;
    wire [6:0] _726;
    wire [6:0] _727;
    wire [6:0] _729;
    wire [6:0] _22;
    reg [6:0] _706;
    wire [1:0] _730 = 2'b11;
    wire [8:0] _731;
    wire [2:0] _748 = 3'b110;
    wire [2:0] _747;
    wire _749;
    wire _745;
    wire [2:0] _742 = 3'b100;
    wire _743;
    wire _744;
    wire _746;
    wire _750;
    wire [2:0] _739 = 3'b110;
    wire [2:0] _738;
    wire _740;
    wire _735;
    wire _736;
    wire [2:0] _732 = 3'b100;
    wire _733;
    wire _734;
    wire _737;
    wire _741;
    wire _751;
    wire [8:0] _86 = 9'b000000000;
    wire [8:0] _85 = 9'b000000000;
    wire [8:0] _839 = 9'b000000000;
    wire [8:0] _834 = 9'b000000001;
    wire [8:0] _835;
    wire [8:0] _831 = 9'b000000001;
    wire [8:0] _832;
    wire [8:0] _826;
    wire [8:0] _827;
    wire [8:0] _828;
    wire [8:0] _823;
    wire _821;
    wire [8:0] _824;
    wire _816;
    wire [8:0] _817;
    wire [8:0] _813;
    wire [8:0] _818;
    wire [8:0] _758 = 9'b000000000;
    wire [8:0] _757 = 9'b000000000;
    wire [8:0] _782;
    wire [8:0] _783;
    wire [8:0] _784;
    wire [8:0] _754 = 9'b000000000;
    wire [8:0] _753 = 9'b000000000;
    wire [8:0] _760;
    wire [8:0] _761;
    wire [8:0] _762;
    wire _752;
    wire [8:0] _763;
    wire [8:0] _764;
    wire [8:0] _765;
    wire [8:0] _766;
    wire [8:0] _767;
    wire [8:0] _768;
    wire [8:0] _769;
    wire [8:0] _26;
    reg [8:0] _755;
    wire [8:0] _779;
    wire _775;
    wire [8:0] _780;
    wire _772;
    wire [8:0] _781;
    wire _770;
    wire [8:0] _785;
    wire [8:0] _786;
    wire [8:0] _787;
    wire [8:0] _788;
    wire [8:0] _789;
    wire [8:0] _790;
    wire [8:0] _791;
    wire [8:0] _27;
    reg [8:0] _759;
    wire [8:0] _810;
    wire _809;
    wire [8:0] _811;
    wire [8:0] _806 = 9'b000000001;
    wire [8:0] _807;
    wire _805;
    wire [8:0] _808;
    wire _795;
    wire [8:0] _812;
    wire _794;
    wire [8:0] _819;
    wire _793;
    wire [8:0] _825;
    wire _792;
    wire [8:0] _829;
    wire [8:0] _830;
    wire [8:0] _833;
    wire [8:0] _836;
    wire [8:0] _837;
    wire [8:0] _838;
    wire [8:0] _840;
    wire [8:0] _28;
    reg [8:0] _88;
    wire _1227;
    wire [2:0] _274 = 3'b000;
    wire [2:0] _100 = 3'b000;
    wire [2:0] _99 = 3'b000;
    wire [2:0] _1223 = 3'b000;
    wire [2:0] _1219 = 3'b001;
    wire [2:0] _1220;
    wire [2:0] _1214 = 3'b000;
    wire [2:0] _1212 = 3'b000;
    wire _1210;
    wire [1:0] _1209 = 2'b00;
    wire [2:0] _1211;
    wire [1:0] _1207;
    wire [2:0] _1208;
    wire [2:0] _525;
    wire [1:0] _518;
    reg [2:0] _1213;
    wire [2:0] _1205 = 3'b000;
    wire _1206;
    wire [2:0] _1215;
    wire [2:0] _1216;
    wire [2:0] _1217;
    wire [2:0] _1218;
    wire [2:0] _1221;
    wire [16:0] _94 = 17'b00000000000000000;
    wire [16:0] _93 = 17'b00000000000000000;
    wire [16:0] _1203 = 17'b00000000000000000;
    wire [16:0] _1195 = 17'b01000000000000000;
    wire [2:0] _1193 = 3'b001;
    wire _1194;
    wire [16:0] _1196;
    wire [16:0] _1191 = 17'b01000000000000000;
    wire [15:0] _31;
    wire [16:0] _1189;
    wire [15:0] _1187;
    wire [16:0] _1188;
    wire [16:0] _1190;
    wire _1183;
    wire _1182;
    wire _1184;
    wire _1180;
    wire _1179;
    wire _1181;
    wire _1185;
    wire _1178;
    wire _1186;
    wire [16:0] _1192;
    wire _1177;
    wire [16:0] _1197;
    wire [16:0] _1198;
    wire [16:0] _1199;
    wire _106 = 1'b0;
    wire _105 = 1'b0;
    wire _1175 = 1'b0;
    wire _1171 = 1'b0;
    wire _1165 = 1'b1;
    wire _1164;
    wire _1166;
    wire _1167;
    wire _1163;
    wire _1168;
    wire _1169;
    wire _109 = 1'b0;
    wire _108 = 1'b0;
    wire _1161 = 1'b0;
    wire _1157 = 1'b1;
    wire _1155 = 1'b1;
    wire _1150 = 1'b0;
    wire _1151;
    wire _1152;
    wire _1147 = 1'b0;
    wire [2:0] _820 = 3'b100;
    wire _1146;
    wire _1148;
    wire _1142 = 1'b0;
    wire [2:0] _815 = 3'b110;
    wire _1141;
    wire _1143;
    wire _1139 = 1'b0;
    wire [2:0] _714 = 3'b110;
    wire [2:0] _713;
    wire _715;
    wire _1140;
    wire _1144;
    wire _1135 = 1'b0;
    wire [1:0] _776 = 2'b00;
    wire [1:0] _216 = 2'b00;
    wire [1:0] _215 = 2'b00;
    wire [1:0] _1113 = 2'b00;
    wire [1:0] _1102 = 2'b01;
    wire [1:0] _1103;
    wire _756;
    wire [1:0] _1104;
    wire [1:0] _218 = 2'b10;
    wire _219;
    wire _214;
    wire _220;
    wire [1:0] _1105;
    wire _33;
    wire [2:0] _211;
    reg _212;
    wire [7:0] _208 = 8'b00000000;
    wire _209;
    wire _210;
    wire [7:0] _206 = 8'b00000000;
    wire _207;
    wire [7:0] _200 = 8'b00000000;
    wire _201;
    wire _202;
    wire [7:0] _198 = 8'b00000000;
    wire [7:0] _196 = 8'b00000000;
    wire [7:0] _195 = 8'b00000000;
    wire [7:0] _1084 = 8'b00000001;
    wire [7:0] _1085;
    wire [7:0] _1080 = 8'b00000000;
    wire _1081;
    wire _1082;
    wire [2:0] _1078 = 3'b010;
    wire _1079;
    wire _1083;
    wire [7:0] _1086;
    wire [2:0] _1074 = 3'b010;
    wire _1075;
    wire [7:0] _1076;
    wire _866;
    wire _865;
    wire _864;
    wire _863;
    wire _862;
    wire _861;
    wire _860;
    wire _859;
    wire [7:0] _867;
    wire [7:0] _857 = 8'b00000001;
    wire [7:0] _858;
    wire [7:0] _855 = 8'b00000001;
    wire [7:0] _856;
    wire [7:0] _854;
    wire [7:0] _853;
    wire [7:0] _852;
    wire [7:0] _850 = 8'b00000000;
    wire [7:0] _849;
    wire [7:0] _260 = 8'b00000000;
    wire [7:0] _259 = 8'b00000000;
    wire [6:0] _911;
    wire [7:0] _912;
    wire [6:0] _909;
    wire [7:0] _910;
    wire [7:0] _913;
    wire [7:0] _905;
    wire [1:0] _35;
    wire [5:0] _902;
    wire [7:0] _903;
    wire [6:0] _898;
    wire _897;
    wire [7:0] _899;
    wire _895;
    wire [6:0] _894;
    wire [7:0] _896;
    wire [7:0] _900;
    wire [2:0] _890 = 3'b111;
    wire _891;
    wire [7:0] _892;
    wire [2:0] _888 = 3'b110;
    wire _889;
    wire [7:0] _893;
    wire [2:0] _886 = 3'b101;
    wire _887;
    wire [7:0] _901;
    wire [2:0] _884 = 3'b100;
    wire _885;
    wire [7:0] _904;
    wire [2:0] _882 = 3'b011;
    wire _883;
    wire [7:0] _906;
    wire [2:0] _880 = 3'b010;
    wire _881;
    wire [7:0] _907;
    wire [2:0] _878 = 3'b001;
    wire _879;
    wire [7:0] _908;
    wire [2:0] _876 = 3'b000;
    wire [2:0] _875;
    wire _877;
    wire [7:0] _914;
    wire _872;
    wire _871;
    wire _873;
    wire _874;
    wire [7:0] _915;
    wire [2:0] _844 = 3'b010;
    wire _845;
    wire [7:0] _869;
    wire _843;
    wire [7:0] _870;
    wire _842;
    wire [7:0] _916;
    wire [7:0] _917;
    wire [7:0] _918;
    wire [7:0] _919;
    wire [7:0] _920;
    wire [7:0] _921;
    wire [7:0] _922;
    wire [7:0] _36;
    reg [7:0] _261;
    wire [7:0] _204 = 8'b00000000;
    wire [7:0] _203 = 8'b00000000;
    wire [7:0] _1049 = 8'b00000001;
    wire [7:0] _1050;
    wire [7:0] _1045 = 8'b00000000;
    wire _1046;
    wire _1047;
    wire [2:0] _1043 = 3'b100;
    wire _1044;
    wire _1048;
    wire [7:0] _1051;
    wire [7:0] _332 = 8'b00000000;
    wire [7:0] _331 = 8'b00000000;
    wire [7:0] _1019;
    wire [6:0] _1012;
    wire [7:0] _1013;
    wire gnd = 1'b0;
    wire [6:0] _1010;
    wire [7:0] _1011;
    wire [7:0] _1014;
    wire _1006;
    wire _1004;
    wire _1005;
    wire _1007;
    wire _803;
    wire _801;
    wire [2:0] _796 = 3'b011;
    wire _797;
    wire _798;
    wire _799;
    wire _800;
    wire _802;
    wire _804;
    wire _1008;
    wire _1009;
    wire [7:0] _1015;
    wire [7:0] _38;
    wire _999;
    wire [7:0] _1000;
    wire [7:0] _40;
    wire [7:0] _996;
    wire [7:0] _994;
    wire [7:0] _992;
    wire [31:0] _42;
    wire [31:0] _44;
    wire [2:0] _404;
    wire _403;
    wire [7:0] _46;
    wire [5:0] _402;
    wire [1:0] _401;
    wire [2:0] _398 = 3'b010;
    wire [2:0] _397;
    wire _399;
    wire _400;
    wire _392;
    wire _393;
    wire _388 = 1'b0;
    wire _387 = 1'b0;
    wire _937;
    wire _932;
    wire _426;
    wire _425;
    wire _424;
    wire _423;
    wire _422;
    wire _421;
    wire _420;
    wire [7:0] _48;
    wire _419;
    wire [2:0] _418;
    reg _427;
    wire _415;
    wire _416;
    wire _413;
    wire _411;
    wire _409;
    wire _407;
    wire _408;
    wire _410;
    wire _412;
    wire _414;
    wire _417;
    wire _428;
    wire _933;
    wire _934;
    wire _928;
    wire [2:0] _926 = 3'b011;
    wire _927;
    wire _929;
    wire _925;
    wire _930;
    wire _924;
    wire _935;
    wire _923;
    wire _938;
    wire _939;
    wire _940;
    wire _941;
    wire _942;
    wire _943;
    wire _944;
    wire _49;
    reg _389;
    wire _390;
    wire _391;
    wire _394;
    wire _386;
    wire _385;
    wire _395;
    wire _335;
    wire _334;
    wire _330;
    wire _336;
    wire _396;
    wire _381;
    wire _379;
    wire _380;
    wire _382;
    wire _383;
    wire [1:0] _341 = 2'b00;
    wire [1:0] _340;
    wire _342;
    wire _343;
    wire _339;
    wire _344;
    wire _376;
    wire _374;
    wire _375;
    wire _377;
    wire _378;
    wire _384;
    wire _371;
    wire [2:0] _368 = 3'b010;
    wire _369;
    wire _370;
    wire _372;
    wire _364 = 1'b0;
    wire _363 = 1'b0;
    wire _965 = 1'b0;
    wire _957;
    wire _936;
    wire _958;
    wire _953;
    wire _954;
    wire _931;
    wire _955;
    wire _950;
    wire [2:0] _948 = 3'b100;
    wire [2:0] _707;
    wire _949;
    wire _951;
    wire [2:0] _702 = 3'b111;
    wire _947;
    wire _952;
    wire _946;
    wire _956;
    wire [2:0] _841 = 3'b010;
    wire _945;
    wire _959;
    wire _960;
    wire _961;
    wire _962;
    wire _963;
    wire _964;
    wire _966;
    wire _50;
    reg _365;
    wire _359;
    wire _338;
    wire [7:0] _52;
    wire _337;
    wire _360;
    wire _361;
    wire _357;
    wire _358;
    wire _362;
    wire _366;
    wire _355;
    wire [2:0] _352 = 3'b011;
    wire _353;
    wire _354;
    wire _356;
    wire _367;
    wire _373;
    wire [2:0] _349 = 3'b000;
    wire [2:0] _348;
    wire _350;
    wire [2:0] _345 = 3'b111;
    wire _346;
    wire _280;
    wire _271;
    wire _272;
    wire _273;
    wire _281;
    wire _347;
    wire _351;
    wire [33:0] _406;
    wire [31:0] _848;
    wire [7:0] _990;
    wire [7:0] _988 = 8'b00000000;
    wire [2:0] _986 = 3'b111;
    wire _987;
    wire [7:0] _989;
    wire [2:0] _984 = 3'b101;
    wire _985;
    wire [7:0] _991;
    wire [2:0] _982 = 3'b100;
    wire _983;
    wire [7:0] _993;
    wire [2:0] _980 = 3'b011;
    wire _981;
    wire [7:0] _995;
    wire [2:0] _978 = 3'b010;
    wire _979;
    wire [7:0] _997;
    wire [2:0] _976 = 3'b001;
    wire _977;
    wire [7:0] _998;
    wire [2:0] _974 = 3'b000;
    wire [2:0] _814;
    wire _975;
    wire [7:0] _1001;
    wire _255;
    wire [7:0] _1002;
    wire [2:0] _970 = 3'b011;
    wire _971;
    wire [7:0] _972;
    wire _969;
    wire [7:0] _973;
    wire _968;
    wire [7:0] _1003;
    wire _967;
    wire [7:0] _1016;
    wire [7:0] _1017;
    wire [7:0] _1018;
    wire [7:0] _1020;
    wire [7:0] _1021;
    wire [7:0] _1022;
    wire [7:0] _1023;
    wire [7:0] _53;
    reg [7:0] _333;
    wire [2:0] _1039 = 3'b011;
    wire [2:0] _324;
    wire _1040;
    wire [7:0] _1041;
    wire [2:0] _1035 = 3'b001;
    wire _1036;
    wire [7:0] _1037;
    wire [4:0] _1031;
    wire [2:0] _1030 = 3'b000;
    wire [7:0] _1032;
    wire [2:0] _1028 = 3'b011;
    wire _1029;
    wire [7:0] _1033;
    wire _1027;
    wire [7:0] _1034;
    wire _1026;
    wire [7:0] _1038;
    wire _1025;
    wire [7:0] _1042;
    wire _1024;
    wire [7:0] _1052;
    wire [7:0] _1053;
    wire [7:0] _1054;
    wire [7:0] _1055;
    wire [7:0] _1056;
    wire [7:0] _1057;
    wire [7:0] _1058;
    wire [7:0] _54;
    reg [7:0] _205;
    wire [2:0] _847;
    reg [7:0] _851;
    wire [2:0] _846;
    reg [7:0] _868;
    wire [2:0] _1070 = 3'b000;
    wire _1071;
    wire [7:0] _1072;
    wire [4:0] _1066;
    wire [2:0] _1065 = 3'b000;
    wire [7:0] _1067;
    wire [2:0] _1063 = 3'b010;
    wire [2:0] _237;
    wire _1064;
    wire [7:0] _1068;
    wire [2:0] _232 = 3'b110;
    wire _1062;
    wire [7:0] _1069;
    wire _1061;
    wire [7:0] _1073;
    wire _1060;
    wire [7:0] _1077;
    wire _1059;
    wire [7:0] _1087;
    wire [7:0] _1088;
    wire [7:0] _1089;
    wire [7:0] _1090;
    wire [7:0] _1091;
    wire [7:0] _1092;
    wire [7:0] _1093;
    wire [7:0] _55;
    reg [7:0] _197;
    wire _199;
    wire [2:0] _194;
    reg _213;
    wire [1:0] _1106;
    wire [1:0] _1097 = 2'b01;
    wire [1:0] _1098;
    wire [1:0] _1099;
    wire _1096;
    wire [1:0] _1100;
    wire _1095;
    wire [1:0] _1101;
    wire _1094;
    wire [1:0] _1107;
    wire [1:0] _1108;
    wire [1:0] _1109;
    wire [1:0] _1110;
    wire [1:0] _1111;
    wire [1:0] _1112;
    wire [1:0] _1114;
    wire [1:0] _56;
    reg [1:0] _217;
    wire _777;
    wire _778;
    wire _1136;
    wire [2:0] _774 = 3'b100;
    wire [2:0] _773;
    wire _1134;
    wire _1137;
    wire [2:0] _771 = 3'b101;
    wire _1133;
    wire _1138;
    wire [2:0] _250 = 3'b100;
    wire _1132;
    wire _1145;
    wire [2:0] _305 = 3'b011;
    wire _1131;
    wire _1149;
    wire [2:0] _189 = 3'b000;
    wire _1130;
    wire _1153;
    wire _58;
    wire _60;
    wire _185;
    wire _186;
    wire [2:0] _182 = 3'b000;
    wire [2:0] _181;
    wire _183;
    wire _179;
    wire [2:0] _176 = 3'b100;
    wire _177;
    wire _178;
    wire _180;
    wire _184;
    wire _187;
    wire _62;
    wire _172;
    wire _168;
    wire _167;
    wire _166;
    wire _165;
    wire _164;
    wire _163;
    wire _162;
    wire [7:0] _159 = 8'b00000000;
    wire [7:0] _158 = 8'b00000000;
    wire [7:0] _1120 = 8'b00000000;
    wire [7:0] _1116;
    wire [7:0] _1117;
    wire [7:0] _1118;
    wire [7:0] _1115 = 8'b00000000;
    wire [7:0] _1119;
    wire [7:0] _1121;
    wire [7:0] _63;
    reg [7:0] _160;
    wire _161;
    reg _169;
    wire _156;
    wire _157;
    wire _170;
    wire _153;
    wire _152;
    wire _151;
    wire _150;
    wire _149;
    wire _148;
    wire _147;
    wire [7:0] _144 = 8'b00000000;
    wire [7:0] _143 = 8'b00000000;
    wire [7:0] _1127 = 8'b00000000;
    wire [7:0] _1123;
    wire [7:0] _1124;
    wire [7:0] _1125;
    wire [7:0] _1122 = 8'b00000000;
    wire [7:0] _1126;
    wire [7:0] _1128;
    wire [7:0] _64;
    reg [7:0] _145;
    wire _146;
    reg _154;
    wire _140;
    wire _139;
    wire _138;
    wire _137;
    wire _136;
    wire _135;
    wire _134;
    wire vdd = 1'b1;
    wire [7:0] _131 = 8'b00000000;
    wire [7:0] _130 = 8'b00000000;
    wire _66;
    wire _68;
    wire [7:0] _1129;
    wire [7:0] _69;
    reg [7:0] _132;
    wire _133;
    reg _141;
    wire _129;
    wire _142;
    wire _155;
    wire _171;
    wire _127;
    wire _125;
    wire _124;
    wire _123;
    wire _122;
    wire _121;
    wire _120;
    wire _119;
    wire [7:0] _71;
    wire _118;
    wire [2:0] _117;
    reg _126;
    wire _128;
    wire [1:0] _116;
    reg _173;
    wire _174;
    wire [2:0] _113 = 3'b001;
    wire [15:0] _73;
    wire [2:0] _112;
    wire _114;
    wire _115;
    wire _175;
    wire _188;
    wire _1154;
    wire _1156;
    wire _1158;
    wire _1159;
    wire _1160;
    wire _1162;
    wire _74;
    reg _110;
    wire _111;
    wire _1170;
    wire _1172;
    wire _1173;
    wire _1174;
    wire _1176;
    wire _75;
    reg _107;
    wire [16:0] _1200;
    wire [2:0] _102 = 3'b000;
    wire _103;
    wire _104;
    wire [16:0] _1201;
    wire [16:0] _1202;
    wire [16:0] _1204;
    wire [16:0] _76;
    reg [16:0] _95;
    wire _96;
    wire _97;
    wire [15:0] _78;
    wire _92;
    wire _98;
    wire [2:0] _1222;
    wire _91;
    wire [2:0] _1224;
    wire [2:0] _79;
    reg [2:0] _101;
    wire _275;
    wire _276;
    wire _277;
    wire _278;
    wire _279;
    wire _1225;
    wire _81;
    wire _89;
    wire _83;
    wire _90;
    wire _1226;
    wire _1228;

    /* logic */
    assign _222 = _220 ? _221 : _193;
    assign _223 = _213 ? _222 : _193;
    assign _190 = _112 == _189;
    assign _224 = _190 ? _223 : _193;
    assign _225 = _188 ? _193 : _224;
    assign _226 = _111 ? _193 : _225;
    assign _227 = _107 ? _193 : _226;
    assign _228 = _104 ? _193 : _227;
    assign _229 = _98 ? _193 : _228;
    assign _231 = _91 ? _230 : _229;
    assign _2 = _231;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _193 <= _191;
        else
            _193 <= _2;
    end
    assign _240 = _73[2:2];
    assign _239 = _237 == _238;
    assign _241 = _239 ? _240 : _236;
    assign _233 = _112 == _232;
    assign _242 = _233 ? _241 : _236;
    assign _243 = _188 ? _236 : _242;
    assign _244 = _111 ? _236 : _243;
    assign _245 = _107 ? _236 : _244;
    assign _246 = _104 ? _236 : _245;
    assign _247 = _98 ? _236 : _246;
    assign _249 = _91 ? _248 : _247;
    assign _4 = _249;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _236 <= _234;
        else
            _236 <= _4;
    end
    assign _256 = _73[6:4];
    assign _258 = _256 == _257;
    assign _262 = _258 ? _261 : _254;
    assign _263 = _255 ? _254 : _262;
    assign _251 = _112 == _250;
    assign _264 = _251 ? _263 : _254;
    assign _265 = _188 ? _254 : _264;
    assign _266 = _111 ? _254 : _265;
    assign _267 = _107 ? _254 : _266;
    assign _268 = _104 ? _254 : _267;
    assign _269 = _98 ? _254 : _268;
    assign _270 = _91 ? _254 : _269;
    assign _6 = _270;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _254 <= _252;
        else
            _254 <= _6;
    end
    assign _292 = ~ _60;
    assign _288 = _73[6:4];
    assign _290 = _288 == _289;
    assign _285 = _73[9:9];
    assign _286 = ~ _285;
    assign _283 = _112 == _282;
    assign _284 = _281 & _283;
    assign _287 = _284 & _286;
    assign _291 = _287 & _290;
    assign _293 = _291 & _292;
    assign _303 = ~ _58;
    assign _299 = _73[6:4];
    assign _301 = _299 == _300;
    assign _297 = _73[9:9];
    assign _295 = _112 == _294;
    assign _296 = _281 & _295;
    assign _298 = _296 & _297;
    assign _302 = _298 & _301;
    assign _304 = _302 & _303;
    assign _433 = _319 ? _432 : _310;
    assign _430 = ~ _429;
    assign _328 = _324 == _327;
    assign _431 = _328 ? _430 : _310;
    assign _326 = _324 == _325;
    assign _434 = _326 ? _433 : _431;
    assign _321 = _319 ? _320 : _310;
    assign _316 = _73[2:2];
    assign _317 = _315 ? _310 : _316;
    assign _314 = _237 == _313;
    assign _318 = _314 ? _317 : _310;
    assign _312 = _237 == _311;
    assign _322 = _312 ? _321 : _318;
    assign _307 = _112 == _232;
    assign _323 = _307 ? _322 : _310;
    assign _306 = _112 == _305;
    assign _435 = _306 ? _434 : _323;
    assign _436 = _188 ? _310 : _435;
    assign _437 = _111 ? _310 : _436;
    assign _438 = _107 ? _310 : _437;
    assign _439 = _104 ? _310 : _438;
    assign _440 = _98 ? _310 : _439;
    assign _442 = _91 ? _441 : _440;
    assign _11 = _442;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _310 <= _308;
        else
            _310 <= _11;
    end
    assign _460 = _319 ? _459 : _447;
    assign _458 = _324 == _325;
    assign _461 = _458 ? _460 : _447;
    assign _455 = _319 ? _454 : _447;
    assign _451 = _73[3:3];
    assign _450 = _73[3:3];
    assign _315 = _73[4:4];
    assign _452 = _315 ? _451 : _450;
    assign _449 = _237 == _313;
    assign _453 = _449 ? _452 : _447;
    assign _448 = _237 == _311;
    assign _456 = _448 ? _455 : _453;
    assign _444 = _112 == _232;
    assign _457 = _444 ? _456 : _447;
    assign _443 = _112 == _305;
    assign _462 = _443 ? _461 : _457;
    assign _463 = _188 ? _447 : _462;
    assign _464 = _111 ? _447 : _463;
    assign _465 = _107 ? _447 : _464;
    assign _466 = _104 ? _447 : _465;
    assign _467 = _98 ? _447 : _466;
    assign _469 = _91 ? _468 : _467;
    assign _12 = _469;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _447 <= _445;
        else
            _447 <= _12;
    end
    assign _474 = { _447, _310 };
    assign _476 = _473 ? _475 : _474;
    assign _470 = ~ _90;
    assign _478 = _470 ? _477 : _476;
    assign _696 = _694[3:0];
    assign _697 = { _695, _696 };
    assign _499 = _333[0:0];
    assign _497 = _333[0:0];
    assign _495 = _333[0:0];
    assign _494 = _324 == _493;
    assign _496 = _494 ? _495 : _483;
    assign _492 = _324 == _491;
    assign _498 = _492 ? _497 : _496;
    assign _490 = _324 == _489;
    assign _500 = _490 ? _499 : _498;
    assign _488 = _324 == _325;
    assign _501 = _488 ? _429 : _500;
    assign _485 = _73[2:2];
    assign _484 = _237 == _311;
    assign _486 = _484 ? _485 : _483;
    assign _480 = _112 == _232;
    assign _487 = _480 ? _486 : _483;
    assign _479 = _112 == _305;
    assign _502 = _479 ? _501 : _487;
    assign _503 = _188 ? _483 : _502;
    assign _504 = _111 ? _483 : _503;
    assign _505 = _107 ? _483 : _504;
    assign _506 = _104 ? _483 : _505;
    assign _507 = _98 ? _483 : _506;
    assign _509 = _91 ? _508 : _507;
    assign _14 = _509;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _483 <= _481;
        else
            _483 <= _14;
    end
    assign _544 = _333[1:1];
    assign _542 = _333[1:1];
    assign _540 = _333[1:1];
    assign _539 = _324 == _493;
    assign _541 = _539 ? _540 : _532;
    assign _538 = _324 == _491;
    assign _543 = _538 ? _542 : _541;
    assign _537 = _324 == _489;
    assign _545 = _537 ? _544 : _543;
    assign _534 = _73[3:3];
    assign _533 = _237 == _311;
    assign _535 = _533 ? _534 : _532;
    assign _530 = _525[2:2];
    assign _528 = _525[1:1];
    assign _526 = _525[0:0];
    assign _524 = _518 == _523;
    assign _527 = _524 ? _526 : _517;
    assign _522 = _518 == _521;
    assign _529 = _522 ? _528 : _527;
    assign _520 = _518 == _519;
    assign _531 = _520 ? _530 : _529;
    assign _532 = _514 ? _531 : _517;
    assign _511 = _112 == _232;
    assign _536 = _511 ? _535 : _532;
    assign _510 = _112 == _305;
    assign _546 = _510 ? _545 : _536;
    assign _547 = _188 ? _517 : _546;
    assign _548 = _111 ? _517 : _547;
    assign _549 = _107 ? _517 : _548;
    assign _550 = _104 ? _517 : _549;
    assign _551 = _98 ? _517 : _550;
    assign _553 = _91 ? _552 : _551;
    assign _15 = _553;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _517 <= _515;
        else
            _517 <= _15;
    end
    assign _577 = _333[2:2];
    assign _575 = _333[2:2];
    assign _573 = _333[2:2];
    assign _572 = _324 == _493;
    assign _574 = _572 ? _573 : _565;
    assign _571 = _324 == _491;
    assign _576 = _571 ? _575 : _574;
    assign _570 = _324 == _489;
    assign _578 = _570 ? _577 : _576;
    assign _567 = _73[4:4];
    assign _566 = _237 == _311;
    assign _568 = _566 ? _567 : _565;
    assign _563 = _525[2:2];
    assign _561 = _525[1:1];
    assign _560 = _518 == _523;
    assign _562 = _560 ? _561 : _558;
    assign _559 = _518 == _521;
    assign _564 = _559 ? _563 : _562;
    assign _565 = _514 ? _564 : _558;
    assign _555 = _112 == _232;
    assign _569 = _555 ? _568 : _565;
    assign _554 = _112 == _305;
    assign _579 = _554 ? _578 : _569;
    assign _580 = _188 ? _558 : _579;
    assign _581 = _111 ? _558 : _580;
    assign _582 = _107 ? _558 : _581;
    assign _583 = _104 ? _558 : _582;
    assign _584 = _98 ? _558 : _583;
    assign _586 = _91 ? _585 : _584;
    assign _16 = _586;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _558 <= _556;
        else
            _558 <= _16;
    end
    assign _607 = _333[3:3];
    assign _605 = _333[3:3];
    assign _603 = _333[3:3];
    assign _602 = _324 == _493;
    assign _604 = _602 ? _603 : _595;
    assign _601 = _324 == _491;
    assign _606 = _601 ? _605 : _604;
    assign _600 = _324 == _489;
    assign _608 = _600 ? _607 : _606;
    assign _597 = _73[5:5];
    assign _596 = _237 == _311;
    assign _598 = _596 ? _597 : _595;
    assign _593 = _525[2:2];
    assign _592 = _518 == _523;
    assign _594 = _592 ? _593 : _591;
    assign _513 = _112 == _512;
    assign _514 = ~ _513;
    assign _595 = _514 ? _594 : _591;
    assign _588 = _112 == _232;
    assign _599 = _588 ? _598 : _595;
    assign _587 = _112 == _305;
    assign _609 = _587 ? _608 : _599;
    assign _610 = _188 ? _591 : _609;
    assign _611 = _111 ? _591 : _610;
    assign _612 = _107 ? _591 : _611;
    assign _613 = _104 ? _591 : _612;
    assign _614 = _98 ? _591 : _613;
    assign _616 = _91 ? _615 : _614;
    assign _17 = _616;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _591 <= _589;
        else
            _591 <= _17;
    end
    assign _647 = _319 ? _429 : _621;
    assign _645 = _333[4:4];
    assign _643 = _333[4:4];
    assign _641 = _333[4:4];
    assign _640 = _324 == _493;
    assign _642 = _640 ? _641 : _621;
    assign _639 = _324 == _491;
    assign _644 = _639 ? _643 : _642;
    assign _638 = _324 == _489;
    assign _646 = _638 ? _645 : _644;
    assign _637 = _324 == _325;
    assign _648 = _637 ? _647 : _646;
    assign _631 = _73[2:2];
    assign _633 = _630 ? _632 : _631;
    assign _627 = _73[6:6];
    assign _634 = _319 ? _633 : _627;
    assign _625 = _73[2:2];
    assign _624 = _237 == _623;
    assign _626 = _624 ? _625 : _621;
    assign _622 = _237 == _311;
    assign _635 = _622 ? _634 : _626;
    assign _618 = _112 == _232;
    assign _636 = _618 ? _635 : _621;
    assign _617 = _112 == _305;
    assign _649 = _617 ? _648 : _636;
    assign _650 = _188 ? _621 : _649;
    assign _651 = _111 ? _621 : _650;
    assign _652 = _107 ? _621 : _651;
    assign _653 = _104 ? _621 : _652;
    assign _654 = _98 ? _621 : _653;
    assign _656 = _91 ? _655 : _654;
    assign _18 = _656;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _621 <= _619;
        else
            _621 <= _18;
    end
    assign _329 = _73[0:0];
    assign _429 = _329 ? _428 : _336;
    assign _683 = ~ _429;
    assign _684 = _319 ? _683 : _661;
    assign _681 = _333[5:5];
    assign _679 = _333[5:5];
    assign _677 = _333[5:5];
    assign _676 = _324 == _493;
    assign _678 = _676 ? _677 : _661;
    assign _675 = _324 == _491;
    assign _680 = _675 ? _679 : _678;
    assign _674 = _324 == _489;
    assign _682 = _674 ? _681 : _680;
    assign _673 = _324 == _325;
    assign _685 = _673 ? _684 : _682;
    assign _666 = _73[2:2];
    assign _667 = ~ _666;
    assign _628 = _73[6:2];
    assign _630 = _628 == _629;
    assign _669 = _630 ? _668 : _667;
    assign _670 = _319 ? _669 : _661;
    assign _664 = _73[3:3];
    assign _663 = _237 == _623;
    assign _665 = _663 ? _664 : _661;
    assign _662 = _237 == _311;
    assign _671 = _662 ? _670 : _665;
    assign _658 = _112 == _232;
    assign _672 = _658 ? _671 : _661;
    assign _657 = _112 == _305;
    assign _686 = _657 ? _685 : _672;
    assign _687 = _188 ? _661 : _686;
    assign _688 = _111 ? _661 : _687;
    assign _689 = _107 ? _661 : _688;
    assign _690 = _104 ? _661 : _689;
    assign _691 = _98 ? _661 : _690;
    assign _693 = _91 ? _692 : _691;
    assign _19 = _693;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _661 <= _659;
        else
            _661 <= _19;
    end
    assign _694 = { _661, _621, _591, _558, _517, _483 };
    assign _472 = _78[10:10];
    assign _319 = _78[9:9];
    assign _471 = _90 & _319;
    assign _473 = _471 & _472;
    assign _698 = _473 ? _697 : _694;
    assign _700 = { _699, _261 };
    assign _724 = _706 + _723;
    assign _717 = _706 + _716;
    assign _718 = _715 ? _717 : _706;
    assign _719 = _255 ? _706 : _718;
    assign _710 = _73[6:0];
    assign _709 = _707 == _708;
    assign _711 = _709 ? _710 : _706;
    assign _703 = _112 == _702;
    assign _712 = _703 ? _711 : _706;
    assign _701 = _112 == _250;
    assign _720 = _701 ? _719 : _712;
    assign _721 = _188 ? _706 : _720;
    assign _722 = _111 ? _706 : _721;
    assign _725 = _107 ? _724 : _722;
    assign _726 = _104 ? _706 : _725;
    assign _727 = _98 ? _706 : _726;
    assign _729 = _91 ? _728 : _727;
    assign _22 = _729;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _706 <= _704;
        else
            _706 <= _22;
    end
    assign _731 = { _730, _706 };
    assign _747 = _73[6:4];
    assign _749 = _747 == _748;
    assign _745 = _73[9:9];
    assign _743 = _112 == _742;
    assign _744 = _281 & _743;
    assign _746 = _744 & _745;
    assign _750 = _746 & _749;
    assign _738 = _73[6:4];
    assign _740 = _738 == _739;
    assign _735 = _73[9:9];
    assign _736 = ~ _735;
    assign _733 = _112 == _732;
    assign _734 = _281 & _733;
    assign _737 = _734 & _736;
    assign _741 = _737 & _740;
    assign _751 = _741 | _750;
    assign _835 = _88 + _834;
    assign _832 = _88 + _831;
    assign _826 = _73[8:0];
    assign _827 = _220 ? _808 : _826;
    assign _828 = _213 ? _827 : _808;
    assign _823 = { gnd, _333 };
    assign _821 = _324 == _820;
    assign _824 = _821 ? _823 : _808;
    assign _816 = _814 == _815;
    assign _817 = _816 ? _88 : _808;
    assign _813 = _715 ? _88 : _808;
    assign _818 = _255 ? _817 : _813;
    assign _782 = _756 ? _88 : _759;
    assign _783 = _220 ? _759 : _782;
    assign _784 = _213 ? _783 : _759;
    assign _760 = _756 ? _759 : _755;
    assign _761 = _220 ? _755 : _760;
    assign _762 = _213 ? _761 : _755;
    assign _752 = _112 == _189;
    assign _763 = _752 ? _762 : _755;
    assign _764 = _188 ? _755 : _763;
    assign _765 = _111 ? _755 : _764;
    assign _766 = _107 ? _755 : _765;
    assign _767 = _104 ? _755 : _766;
    assign _768 = _98 ? _755 : _767;
    assign _769 = _91 ? _755 : _768;
    assign _26 = _769;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _755 <= _753;
        else
            _755 <= _26;
    end
    assign _779 = _778 ? _755 : _759;
    assign _775 = _773 == _774;
    assign _780 = _775 ? _779 : _759;
    assign _772 = _112 == _771;
    assign _781 = _772 ? _780 : _759;
    assign _770 = _112 == _189;
    assign _785 = _770 ? _784 : _781;
    assign _786 = _188 ? _759 : _785;
    assign _787 = _111 ? _759 : _786;
    assign _788 = _107 ? _759 : _787;
    assign _789 = _104 ? _759 : _788;
    assign _790 = _98 ? _759 : _789;
    assign _791 = _91 ? _759 : _790;
    assign _27 = _791;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _759 <= _757;
        else
            _759 <= _27;
    end
    assign _810 = _778 ? _759 : _808;
    assign _809 = _773 == _774;
    assign _811 = _809 ? _810 : _808;
    assign _807 = _88 + _806;
    assign _805 = ~ _804;
    assign _808 = _805 ? _807 : _88;
    assign _795 = _112 == _771;
    assign _812 = _795 ? _811 : _808;
    assign _794 = _112 == _250;
    assign _819 = _794 ? _818 : _812;
    assign _793 = _112 == _305;
    assign _825 = _793 ? _824 : _819;
    assign _792 = _112 == _189;
    assign _829 = _792 ? _828 : _825;
    assign _830 = _188 ? _88 : _829;
    assign _833 = _111 ? _832 : _830;
    assign _836 = _107 ? _835 : _833;
    assign _837 = _104 ? _88 : _836;
    assign _838 = _98 ? _88 : _837;
    assign _840 = _91 ? _839 : _838;
    assign _28 = _840;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _88 <= _85;
        else
            _88 <= _28;
    end
    assign _1227 = ~ _804;
    assign _1220 = _101 - _1219;
    assign _1210 = _525[0:0];
    assign _1211 = { _1209, _1210 };
    assign _1207 = _525[1:0];
    assign _1208 = { gnd, _1207 };
    assign _525 = _73[12:10];
    assign _518 = _78[1:0];
    always @* begin
        case (_518)
        0: _1213 <= _525;
        1: _1213 <= _1208;
        2: _1213 <= _1211;
        default: _1213 <= _1212;
        endcase
    end
    assign _1206 = _112 == _1205;
    assign _1215 = _1206 ? _1214 : _1213;
    assign _1216 = _188 ? _101 : _1215;
    assign _1217 = _111 ? _101 : _1216;
    assign _1218 = _107 ? _101 : _1217;
    assign _1221 = _104 ? _1220 : _1218;
    assign _1194 = _707 == _1193;
    assign _1196 = _1194 ? _1195 : _1192;
    assign _31 = clkdiv_inc;
    assign _1189 = { gnd, _31 };
    assign _1187 = _95[15:0];
    assign _1188 = { gnd, _1187 };
    assign _1190 = _1188 + _1189;
    assign _1183 = _35[1:1];
    assign _1182 = _35[0:0];
    assign _1184 = _1182 ^ _1183;
    assign _1180 = _132[0:0];
    assign _1179 = _71[0:0];
    assign _1181 = _1179 ^ _1180;
    assign _1185 = _1181 | _1184;
    assign _1178 = _78[5:5];
    assign _1186 = _1178 & _1185;
    assign _1192 = _1186 ? _1191 : _1190;
    assign _1177 = _112 == _702;
    assign _1197 = _1177 ? _1196 : _1192;
    assign _1198 = _188 ? _1192 : _1197;
    assign _1199 = _111 ? _1192 : _1198;
    assign _1164 = _814 == _815;
    assign _1166 = _1164 ? _1165 : _107;
    assign _1167 = _255 ? _1166 : _107;
    assign _1163 = _112 == _250;
    assign _1168 = _1163 ? _1167 : _107;
    assign _1169 = _188 ? _107 : _1168;
    assign _1151 = _220 ? _110 : _1150;
    assign _1152 = _213 ? _1151 : _110;
    assign _1146 = _324 == _820;
    assign _1148 = _1146 ? _1147 : _110;
    assign _1141 = _814 == _815;
    assign _1143 = _1141 ? _1142 : _110;
    assign _713 = _73[6:4];
    assign _715 = _713 == _714;
    assign _1140 = _715 ? _1139 : _110;
    assign _1144 = _255 ? _1143 : _1140;
    assign _1103 = _217 + _1102;
    assign _756 = _73[12:12];
    assign _1104 = _756 ? _1103 : _217;
    assign _219 = _217 == _218;
    assign _214 = _73[12:12];
    assign _220 = _214 & _219;
    assign _1105 = _220 ? _217 : _1104;
    assign _33 = bus_collision;
    assign _211 = _78[8:6];
    always @* begin
        case (_211)
        0: _212 <= _118;
        1: _212 <= _119;
        2: _212 <= _120;
        3: _212 <= _121;
        4: _212 <= _122;
        5: _212 <= _123;
        6: _212 <= _124;
        default: _212 <= _125;
        endcase
    end
    assign _209 = _205 == _208;
    assign _210 = ~ _209;
    assign _207 = _205 == _206;
    assign _201 = _197 == _200;
    assign _202 = ~ _201;
    assign _1085 = _197 - _1084;
    assign _1081 = _197 == _1080;
    assign _1082 = ~ _1081;
    assign _1079 = _194 == _1078;
    assign _1083 = _1079 & _1082;
    assign _1086 = _1083 ? _1085 : _197;
    assign _1075 = _324 == _1074;
    assign _1076 = _1075 ? _333 : _197;
    assign _866 = _851[7:7];
    assign _865 = _851[6:6];
    assign _864 = _851[5:5];
    assign _863 = _851[4:4];
    assign _862 = _851[3:3];
    assign _861 = _851[2:2];
    assign _860 = _851[1:1];
    assign _859 = _851[0:0];
    assign _867 = { _859, _860, _861, _862, _863, _864, _865, _866 };
    assign _858 = _851 - _857;
    assign _856 = _851 + _855;
    assign _854 = _197 & _851;
    assign _853 = _197 ^ _851;
    assign _852 = ~ _851;
    assign _849 = _848[7:0];
    assign _911 = _261[7:1];
    assign _912 = { _395, _911 };
    assign _909 = _261[6:0];
    assign _910 = { _909, _395 };
    assign _913 = _330 ? _912 : _910;
    assign _905 = _848[7:0];
    assign _35 = rx_hist_pair;
    assign _902 = _261[5:0];
    assign _903 = { _902, _35 };
    assign _898 = _261[7:1];
    assign _897 = _71[6:6];
    assign _899 = { _897, _898 };
    assign _895 = _71[6:6];
    assign _894 = _261[6:0];
    assign _896 = { _894, _895 };
    assign _900 = _330 ? _899 : _896;
    assign _891 = _875 == _890;
    assign _892 = _891 ? _71 : _261;
    assign _889 = _875 == _888;
    assign _893 = _889 ? _71 : _892;
    assign _887 = _875 == _886;
    assign _901 = _887 ? _900 : _893;
    assign _885 = _875 == _884;
    assign _904 = _885 ? _903 : _901;
    assign _883 = _875 == _882;
    assign _906 = _883 ? _905 : _904;
    assign _881 = _875 == _880;
    assign _907 = _881 ? _205 : _906;
    assign _879 = _875 == _878;
    assign _908 = _879 ? _197 : _907;
    assign _875 = _73[9:7];
    assign _877 = _875 == _876;
    assign _914 = _877 ? _913 : _908;
    assign _872 = _73[0:0];
    assign _871 = _339 & _407;
    assign _873 = _871 & _872;
    assign _874 = ~ _873;
    assign _915 = _874 ? _914 : _261;
    assign _845 = _773 == _844;
    assign _869 = _845 ? _868 : _261;
    assign _843 = _112 == _771;
    assign _870 = _843 ? _869 : _261;
    assign _842 = _112 == _841;
    assign _916 = _842 ? _915 : _870;
    assign _917 = _188 ? _261 : _916;
    assign _918 = _111 ? _261 : _917;
    assign _919 = _107 ? _261 : _918;
    assign _920 = _104 ? _261 : _919;
    assign _921 = _98 ? _261 : _920;
    assign _922 = _91 ? _261 : _921;
    assign _36 = _922;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _261 <= _259;
        else
            _261 <= _36;
    end
    assign _1050 = _205 - _1049;
    assign _1046 = _205 == _1045;
    assign _1047 = ~ _1046;
    assign _1044 = _194 == _1043;
    assign _1048 = _1044 & _1047;
    assign _1051 = _1048 ? _1050 : _205;
    assign _1019 = _73[7:0];
    assign _1012 = _333[7:1];
    assign _1013 = { gnd, _1012 };
    assign _1010 = _333[6:0];
    assign _1011 = { _1010, gnd };
    assign _1014 = _330 ? _1013 : _1011;
    assign _1006 = ~ _365;
    assign _1004 = _73[0:0];
    assign _1005 = _1004 & _360;
    assign _1007 = _1005 & _1006;
    assign _803 = ~ _360;
    assign _801 = _73[0:0];
    assign _797 = _112 == _796;
    assign _798 = _110 & _797;
    assign _799 = _798 & _344;
    assign _800 = _799 & _407;
    assign _802 = _800 & _801;
    assign _804 = _802 & _803;
    assign _1008 = _804 | _1007;
    assign _1009 = ~ _1008;
    assign _1015 = _1009 ? _1014 : _333;
    assign _38 = tx_fifo_dout;
    assign _999 = ~ _58;
    assign _1000 = _999 ? _38 : _333;
    assign _40 = mbox_in;
    assign _996 = _848[7:0];
    assign _994 = _848[15:8];
    assign _992 = _848[23:16];
    assign _42 = crc_seed;
    assign _44 = crc_poly;
    assign _404 = _52[6:4];
    assign _403 = _52[7:7];
    assign _46 = crc_width_ext;
    assign _402 = _46[5:0];
    assign _401 = _78[12:11];
    assign _397 = _73[9:7];
    assign _399 = _397 == _398;
    assign _400 = _347 & _399;
    assign _392 = ~ _365;
    assign _393 = _386 ^ _392;
    assign _937 = _936 ? _386 : _389;
    assign _932 = _365 ? _428 : _389;
    assign _426 = _48[7:7];
    assign _425 = _48[6:6];
    assign _424 = _48[5:5];
    assign _423 = _48[4:4];
    assign _422 = _48[3:3];
    assign _421 = _48[2:2];
    assign _420 = _48[1:1];
    assign _48 = lut_cfg;
    assign _419 = _48[0:0];
    assign _418 = { _389, _412, _365 };
    always @* begin
        case (_418)
        0: _427 <= _419;
        1: _427 <= _420;
        2: _427 <= _421;
        3: _427 <= _422;
        4: _427 <= _423;
        5: _427 <= _424;
        6: _427 <= _425;
        default: _427 <= _426;
        endcase
    end
    assign _415 = ~ _365;
    assign _416 = _336 ^ _415;
    assign _413 = ~ _389;
    assign _411 = _406[33:33];
    assign _409 = ~ _360;
    assign _407 = _406[32:32];
    assign _408 = _344 & _407;
    assign _410 = _408 & _409;
    assign _412 = _410 ? _411 : _336;
    assign _414 = _412 ? _389 : _413;
    assign _417 = _338 ? _416 : _414;
    assign _428 = _337 ? _427 : _417;
    assign _933 = _360 ? _932 : _428;
    assign _934 = _931 ? _933 : _389;
    assign _928 = _73[0:0];
    assign _927 = _707 == _926;
    assign _929 = _927 ? _928 : _389;
    assign _925 = _112 == _702;
    assign _930 = _925 ? _929 : _389;
    assign _924 = _112 == _305;
    assign _935 = _924 ? _934 : _930;
    assign _923 = _112 == _841;
    assign _938 = _923 ? _937 : _935;
    assign _939 = _188 ? _389 : _938;
    assign _940 = _111 ? _389 : _939;
    assign _941 = _107 ? _389 : _940;
    assign _942 = _104 ? _389 : _941;
    assign _943 = _98 ? _389 : _942;
    assign _944 = _91 ? _389 : _943;
    assign _49 = _944;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _389 <= _387;
        else
            _389 <= _49;
    end
    assign _390 = _386 ^ _389;
    assign _391 = ~ _390;
    assign _394 = _360 ? _393 : _391;
    assign _386 = _71[0:0];
    assign _385 = _73[0:0];
    assign _395 = _385 ? _394 : _386;
    assign _335 = _333[0:0];
    assign _334 = _333[7:7];
    assign _330 = _78[2:2];
    assign _336 = _330 ? _335 : _334;
    assign _396 = _370 ? _395 : _336;
    assign _381 = ~ _360;
    assign _379 = _73[0:0];
    assign _380 = _370 & _379;
    assign _382 = _380 & _381;
    assign _383 = _382 & _344;
    assign _340 = _52[3:2];
    assign _342 = _340 == _341;
    assign _343 = ~ _342;
    assign _339 = _78[4:4];
    assign _344 = _339 | _343;
    assign _376 = ~ _360;
    assign _374 = _73[0:0];
    assign _375 = _354 & _374;
    assign _377 = _375 & _376;
    assign _378 = _377 & _344;
    assign _384 = _378 | _383;
    assign _371 = _73[1:1];
    assign _369 = _112 == _368;
    assign _370 = _281 & _369;
    assign _372 = _370 & _371;
    assign _957 = ~ _365;
    assign _936 = _73[0:0];
    assign _958 = _936 ? _957 : _365;
    assign _953 = ~ _365;
    assign _954 = _360 ? _953 : _365;
    assign _931 = _73[0:0];
    assign _955 = _931 ? _954 : _365;
    assign _950 = _73[0:0];
    assign _707 = _73[9:7];
    assign _949 = _707 == _948;
    assign _951 = _949 ? _950 : _365;
    assign _947 = _112 == _702;
    assign _952 = _947 ? _951 : _365;
    assign _946 = _112 == _305;
    assign _956 = _946 ? _955 : _952;
    assign _945 = _112 == _841;
    assign _959 = _945 ? _958 : _956;
    assign _960 = _188 ? _365 : _959;
    assign _961 = _111 ? _365 : _960;
    assign _962 = _107 ? _365 : _961;
    assign _963 = _104 ? _365 : _962;
    assign _964 = _98 ? _365 : _963;
    assign _966 = _91 ? _965 : _964;
    assign _50 = _966;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _365 <= _363;
        else
            _365 <= _50;
    end
    assign _359 = _52[1:1];
    assign _338 = _78[3:3];
    assign _52 = codec_ext;
    assign _337 = _52[0:0];
    assign _360 = _337 ? _359 : _338;
    assign _361 = ~ _360;
    assign _357 = _73[0:0];
    assign _358 = ~ _357;
    assign _362 = _358 | _361;
    assign _366 = _362 | _365;
    assign _355 = _73[1:1];
    assign _353 = _112 == _352;
    assign _354 = _281 & _353;
    assign _356 = _354 & _355;
    assign _367 = _356 & _366;
    assign _373 = _367 | _372;
    assign _348 = _73[9:7];
    assign _350 = _348 == _349;
    assign _346 = _112 == _345;
    assign _280 = ~ _279;
    assign _271 = ~ _107;
    assign _272 = _90 & _271;
    assign _273 = _272 & _110;
    assign _281 = _273 & _280;
    assign _347 = _281 & _346;
    assign _351 = _347 & _350;
    jpe_crc
        jpe_crc
        ( .clk(_68), .rst_n(_66), .crc_init(_351), .crc_step(_373), .stuff_step(_384), .bit_in(_396), .stuff_en(_339), .stuff_clr(_400), .crc_width(_401), .crc_width_ext(_402), .crc_msb_first(_403), .stuff_mode_ext(_340), .stuff_len(_404), .poly(_44), .seed(_42), .stuff_bit(_406[33:33]), .stuff_hit(_406[32:32]), .crc_val(_406[31:0]) );
    assign _848 = _406[31:0];
    assign _990 = _848[31:24];
    assign _987 = _814 == _986;
    assign _989 = _987 ? _988 : _333;
    assign _985 = _814 == _984;
    assign _991 = _985 ? _990 : _989;
    assign _983 = _814 == _982;
    assign _993 = _983 ? _992 : _991;
    assign _981 = _814 == _980;
    assign _995 = _981 ? _994 : _993;
    assign _979 = _814 == _978;
    assign _997 = _979 ? _996 : _995;
    assign _977 = _814 == _976;
    assign _998 = _977 ? _40 : _997;
    assign _814 = _73[6:4];
    assign _975 = _814 == _974;
    assign _1001 = _975 ? _1000 : _998;
    assign _255 = _73[9:9];
    assign _1002 = _255 ? _1001 : _333;
    assign _971 = _773 == _970;
    assign _972 = _971 ? _868 : _333;
    assign _969 = _112 == _771;
    assign _973 = _969 ? _972 : _333;
    assign _968 = _112 == _250;
    assign _1003 = _968 ? _1002 : _973;
    assign _967 = _112 == _305;
    assign _1016 = _967 ? _1015 : _1003;
    assign _1017 = _188 ? _333 : _1016;
    assign _1018 = _111 ? _333 : _1017;
    assign _1020 = _107 ? _1019 : _1018;
    assign _1021 = _104 ? _333 : _1020;
    assign _1022 = _98 ? _333 : _1021;
    assign _1023 = _91 ? _333 : _1022;
    assign _53 = _1023;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _333 <= _331;
        else
            _333 <= _53;
    end
    assign _324 = _73[9:7];
    assign _1040 = _324 == _1039;
    assign _1041 = _1040 ? _333 : _205;
    assign _1036 = _773 == _1035;
    assign _1037 = _1036 ? _868 : _205;
    assign _1031 = _73[6:2];
    assign _1032 = { _1030, _1031 };
    assign _1029 = _237 == _1028;
    assign _1033 = _1029 ? _1032 : _205;
    assign _1027 = _112 == _232;
    assign _1034 = _1027 ? _1033 : _205;
    assign _1026 = _112 == _771;
    assign _1038 = _1026 ? _1037 : _1034;
    assign _1025 = _112 == _305;
    assign _1042 = _1025 ? _1041 : _1038;
    assign _1024 = _112 == _189;
    assign _1052 = _1024 ? _1051 : _1042;
    assign _1053 = _188 ? _205 : _1052;
    assign _1054 = _111 ? _205 : _1053;
    assign _1055 = _107 ? _205 : _1054;
    assign _1056 = _104 ? _205 : _1055;
    assign _1057 = _98 ? _205 : _1056;
    assign _1058 = _91 ? _205 : _1057;
    assign _54 = _1058;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _205 <= _203;
        else
            _205 <= _54;
    end
    assign _847 = _73[3:1];
    always @* begin
        case (_847)
        0: _851 <= _197;
        1: _851 <= _205;
        2: _851 <= _261;
        3: _851 <= _333;
        4: _851 <= _71;
        5: _851 <= _849;
        6: _851 <= _40;
        default: _851 <= _850;
        endcase
    end
    assign _846 = _73[6:4];
    always @* begin
        case (_846)
        0: _868 <= _851;
        1: _868 <= _852;
        2: _868 <= _853;
        3: _868 <= _854;
        4: _868 <= _856;
        5: _868 <= _858;
        6: _868 <= _867;
        default: _868 <= _851;
        endcase
    end
    assign _1071 = _773 == _1070;
    assign _1072 = _1071 ? _868 : _197;
    assign _1066 = _73[6:2];
    assign _1067 = { _1065, _1066 };
    assign _237 = _73[9:7];
    assign _1064 = _237 == _1063;
    assign _1068 = _1064 ? _1067 : _197;
    assign _1062 = _112 == _232;
    assign _1069 = _1062 ? _1068 : _197;
    assign _1061 = _112 == _771;
    assign _1073 = _1061 ? _1072 : _1069;
    assign _1060 = _112 == _305;
    assign _1077 = _1060 ? _1076 : _1073;
    assign _1059 = _112 == _189;
    assign _1087 = _1059 ? _1086 : _1077;
    assign _1088 = _188 ? _197 : _1087;
    assign _1089 = _111 ? _197 : _1088;
    assign _1090 = _107 ? _197 : _1089;
    assign _1091 = _104 ? _197 : _1090;
    assign _1092 = _98 ? _197 : _1091;
    assign _1093 = _91 ? _197 : _1092;
    assign _55 = _1093;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _197 <= _195;
        else
            _197 <= _55;
    end
    assign _199 = _197 == _198;
    assign _194 = _73[11:9];
    always @* begin
        case (_194)
        0: _213 <= vdd;
        1: _213 <= _199;
        2: _213 <= _202;
        3: _213 <= _207;
        4: _213 <= _210;
        5: _213 <= _212;
        6: _213 <= _62;
        default: _213 <= _33;
        endcase
    end
    assign _1106 = _213 ? _1105 : _217;
    assign _1098 = _217 - _1097;
    assign _1099 = _778 ? _1098 : _217;
    assign _1096 = _773 == _774;
    assign _1100 = _1096 ? _1099 : _217;
    assign _1095 = _112 == _771;
    assign _1101 = _1095 ? _1100 : _217;
    assign _1094 = _112 == _189;
    assign _1107 = _1094 ? _1106 : _1101;
    assign _1108 = _188 ? _217 : _1107;
    assign _1109 = _111 ? _217 : _1108;
    assign _1110 = _107 ? _217 : _1109;
    assign _1111 = _104 ? _217 : _1110;
    assign _1112 = _98 ? _217 : _1111;
    assign _1114 = _91 ? _1113 : _1112;
    assign _56 = _1114;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _217 <= _215;
        else
            _217 <= _56;
    end
    assign _777 = _217 == _776;
    assign _778 = ~ _777;
    assign _1136 = _778 ? _1135 : _110;
    assign _773 = _73[9:7];
    assign _1134 = _773 == _774;
    assign _1137 = _1134 ? _1136 : _110;
    assign _1133 = _112 == _771;
    assign _1138 = _1133 ? _1137 : _110;
    assign _1132 = _112 == _250;
    assign _1145 = _1132 ? _1144 : _1138;
    assign _1131 = _112 == _305;
    assign _1149 = _1131 ? _1148 : _1145;
    assign _1130 = _112 == _189;
    assign _1153 = _1130 ? _1152 : _1149;
    assign _58 = tx_fifo_empty;
    assign _60 = rx_fifo_full;
    assign _185 = _73[9:9];
    assign _186 = _185 ? _58 : _60;
    assign _181 = _73[6:4];
    assign _183 = _181 == _182;
    assign _179 = _73[8:8];
    assign _177 = _112 == _176;
    assign _178 = _110 & _177;
    assign _180 = _178 & _179;
    assign _184 = _180 & _183;
    assign _187 = _184 & _186;
    assign _62 = se0_detect;
    assign _172 = _62 == _127;
    assign _168 = _160[7:7];
    assign _167 = _160[6:6];
    assign _166 = _160[5:5];
    assign _165 = _160[4:4];
    assign _164 = _160[3:3];
    assign _163 = _160[2:2];
    assign _162 = _160[1:1];
    assign _1116 = ~ _132;
    assign _1117 = _71 & _1116;
    assign _1118 = _160 | _1117;
    assign _1119 = _98 ? _1118 : _1115;
    assign _1121 = _91 ? _1120 : _1119;
    assign _63 = _1121;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _160 <= _158;
        else
            _160 <= _63;
    end
    assign _161 = _160[0:0];
    always @* begin
        case (_117)
        0: _169 <= _161;
        1: _169 <= _162;
        2: _169 <= _163;
        3: _169 <= _164;
        4: _169 <= _165;
        5: _169 <= _166;
        6: _169 <= _167;
        default: _169 <= _168;
        endcase
    end
    assign _156 = ~ _141;
    assign _157 = _126 & _156;
    assign _170 = _157 | _169;
    assign _153 = _145[7:7];
    assign _152 = _145[6:6];
    assign _151 = _145[5:5];
    assign _150 = _145[4:4];
    assign _149 = _145[3:3];
    assign _148 = _145[2:2];
    assign _147 = _145[1:1];
    assign _1123 = ~ _71;
    assign _1124 = _1123 & _132;
    assign _1125 = _145 | _1124;
    assign _1126 = _98 ? _1125 : _1122;
    assign _1128 = _91 ? _1127 : _1126;
    assign _64 = _1128;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _145 <= _143;
        else
            _145 <= _64;
    end
    assign _146 = _145[0:0];
    always @* begin
        case (_117)
        0: _154 <= _146;
        1: _154 <= _147;
        2: _154 <= _148;
        3: _154 <= _149;
        4: _154 <= _150;
        5: _154 <= _151;
        6: _154 <= _152;
        default: _154 <= _153;
        endcase
    end
    assign _140 = _132[7:7];
    assign _139 = _132[6:6];
    assign _138 = _132[5:5];
    assign _137 = _132[4:4];
    assign _136 = _132[3:3];
    assign _135 = _132[2:2];
    assign _134 = _132[1:1];
    assign _66 = rst_n;
    assign _68 = clk;
    assign _1129 = _91 ? _71 : _71;
    assign _69 = _1129;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _132 <= _130;
        else
            _132 <= _69;
    end
    assign _133 = _132[0:0];
    always @* begin
        case (_117)
        0: _141 <= _133;
        1: _141 <= _134;
        2: _141 <= _135;
        3: _141 <= _136;
        4: _141 <= _137;
        5: _141 <= _138;
        6: _141 <= _139;
        default: _141 <= _140;
        endcase
    end
    assign _129 = ~ _126;
    assign _142 = _129 & _141;
    assign _155 = _142 | _154;
    assign _171 = _127 ? _170 : _155;
    assign _127 = _73[9:9];
    assign _125 = _71[7:7];
    assign _124 = _71[6:6];
    assign _123 = _71[5:5];
    assign _122 = _71[4:4];
    assign _121 = _71[3:3];
    assign _120 = _71[2:2];
    assign _119 = _71[1:1];
    assign _71 = pins_in;
    assign _118 = _71[0:0];
    assign _117 = _73[6:4];
    always @* begin
        case (_117)
        0: _126 <= _118;
        1: _126 <= _119;
        2: _126 <= _120;
        3: _126 <= _121;
        4: _126 <= _122;
        5: _126 <= _123;
        6: _126 <= _124;
        default: _126 <= _125;
        endcase
    end
    assign _128 = _126 == _127;
    assign _116 = _73[8:7];
    always @* begin
        case (_116)
        0: _173 <= _128;
        1: _173 <= _171;
        2: _173 <= _96;
        default: _173 <= _172;
        endcase
    end
    assign _174 = ~ _173;
    assign _73 = sram_dout;
    assign _112 = _73[15:13];
    assign _114 = _112 == _113;
    assign _115 = _110 & _114;
    assign _175 = _115 & _174;
    assign _188 = _175 | _187;
    assign _1154 = _188 ? _110 : _1153;
    assign _1156 = _111 ? _1155 : _1154;
    assign _1158 = _107 ? _1157 : _1156;
    assign _1159 = _104 ? _110 : _1158;
    assign _1160 = _98 ? _110 : _1159;
    assign _1162 = _91 ? _1161 : _1160;
    assign _74 = _1162;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _110 <= _108;
        else
            _110 <= _74;
    end
    assign _111 = ~ _110;
    assign _1170 = _111 ? _107 : _1169;
    assign _1172 = _107 ? _1171 : _1170;
    assign _1173 = _104 ? _107 : _1172;
    assign _1174 = _98 ? _107 : _1173;
    assign _1176 = _91 ? _1175 : _1174;
    assign _75 = _1176;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _107 <= _105;
        else
            _107 <= _75;
    end
    assign _1200 = _107 ? _1192 : _1199;
    assign _103 = _101 == _102;
    assign _104 = ~ _103;
    assign _1201 = _104 ? _1192 : _1200;
    assign _1202 = _98 ? _1192 : _1201;
    assign _1204 = _91 ? _1203 : _1202;
    assign _76 = _1204;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _95 <= _93;
        else
            _95 <= _76;
    end
    assign _96 = _95[16:16];
    assign _97 = ~ _96;
    assign _78 = cfg_reg;
    assign _92 = _78[13:13];
    assign _98 = _92 & _97;
    assign _1222 = _98 ? _101 : _1221;
    assign _91 = ~ _90;
    assign _1224 = _91 ? _1223 : _1222;
    assign _79 = _1224;
    always @(posedge _68 or negedge _66) begin
        if (_66 == 0)
            _101 <= _99;
        else
            _101 <= _79;
    end
    assign _275 = _101 == _274;
    assign _276 = ~ _275;
    assign _277 = _276 | _175;
    assign _278 = _277 | _187;
    assign _279 = _278 | _98;
    assign _1225 = ~ _279;
    assign _81 = soft_rst;
    assign _89 = ~ _81;
    assign _83 = run_en;
    assign _90 = _83 & _89;
    assign _1226 = _90 & _1225;
    assign _1228 = _1226 & _1227;

    /* aliases */

    /* output assignments */
    assign sram_ren = _1228;
    assign sram_addr = _88;
    assign sram_data_req = _751;
    assign sram_data_we = _741;
    assign sram_data_addr = _731;
    assign sram_data_wdata = _700;
    assign pins_out = _698;
    assign pins_oe = _478;
    assign tx_fifo_pop = _304;
    assign rx_fifo_din = _261;
    assign rx_fifo_push = _293;
    assign mbox_out = _254;
    assign irq_out = _236;
    assign stack_ovf = _193;
    assign pc_dbg = _88;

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
    wire [3:0] _184;
    wire [7:0] _185;
    wire [3:0] _190;
    wire [1:0] _189;
    wire [1:0] _187;
    wire [7:0] _191;
    wire _266;
    wire [2:0] _265;
    wire [5:0] _186;
    wire [2:0] _264;
    wire [7:0] _192;
    wire [7:0] _3;
    wire _180;
    wire _174;
    wire [7:0] _173;
    wire _163;
    wire _164;
    wire [1:0] _183;
    wire [1:0] _4;
    wire _161;
    wire _162;
    wire _165;
    wire _158 = 1'b0;
    wire _157 = 1'b0;
    wire _156;
    reg _159;
    wire _155;
    wire [1:0] _160;
    wire [1:0] _153;
    wire [7:0] _154;
    wire [31:0] _152;
    wire [31:0] _151;
    wire [7:0] _150;
    wire [7:0] _149;
    wire [7:0] _148;
    wire [15:0] _147;
    wire [15:0] _146;
    wire _145;
    wire _143;
    wire [15:0] _5;
    wire [15:0] _216 = 16'b0000000000000000;
    wire [15:0] _215 = 16'b0000000000000000;
    wire [8:0] _214 = 9'b000000000;
    wire [15:0] _212 = 16'b1111111111111111;
    wire [15:0] _193;
    wire [15:0] _6;
    wire [15:0] _211;
    wire [8:0] _194;
    wire [8:0] _7;
    wire [8:0] _195;
    wire [8:0] _8;
    wire [8:0] _207;
    wire [8:0] _209;
    wire _204;
    wire _202;
    wire _196;
    wire _9;
    wire _203;
    wire _205;
    wire _200;
    wire _197;
    wire _10;
    wire _198;
    wire _11;
    wire _199;
    wire _201;
    wire _206;
    wire [15:0] _218;
    wire [15:0] _12;
    wire [15:0] _13;
    wire [8:0] _219;
    wire [8:0] _14;
    wire [8:0] _220;
    wire [8:0] _15;
    wire _75;
    wire _74;
    wire [1:0] _68 = 2'b00;
    wire [1:0] _67;
    wire _69;
    wire _73;
    wire _221;
    wire _16;
    wire _222;
    wire _17;
    wire _59;
    wire _223;
    wire _18;
    wire [7:0] _224;
    wire [7:0] _19;
    wire _225;
    wire _20;
    wire [7:0] _226;
    wire [7:0] _21;
    wire [7:0] _169;
    wire [7:0] _170;
    wire _167;
    wire _168;
    wire _166;
    wire [9:0] _172;
    wire _227;
    wire _22;
    wire _133;
    wire _228;
    wire _23;
    wire _131;
    wire _130;
    wire _132;
    wire _134;
    wire _129;
    wire _135;
    wire [7:0] _229;
    wire [7:0] _24;
    wire _230;
    wire _25;
    wire _128;
    wire [9:0] _137;
    wire _138;
    wire _127;
    wire _231;
    wire _26;
    wire [7:0] _232;
    wire [7:0] _27;
    wire [7:0] _122;
    wire [7:0] _123;
    wire _233;
    wire _28;
    wire _119;
    wire _176;
    wire _177;
    wire [7:0] _234;
    wire [7:0] _29;
    wire _235;
    wire _30;
    wire _175;
    wire [9:0] _179;
    wire _236;
    wire _31;
    wire _117;
    wire _116;
    wire _118;
    wire _120;
    wire _115;
    wire _121;
    wire _114;
    wire [9:0] _125;
    wire [7:0] _126;
    wire _111;
    wire _112;
    wire [1:0] _141;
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
    wire [15:0] _257 = 16'b0000000000000000;
    wire [15:0] _256 = 16'b0000000000000000;
    wire [8:0] _255 = 9'b000000000;
    wire gnd = 1'b0;
    wire [15:0] _254 = 16'b1111111111111111;
    wire [15:0] _210;
    wire [15:0] _237;
    wire [15:0] _33;
    wire [15:0] _253;
    wire [8:0] _208;
    wire [8:0] _238;
    wire [8:0] _34;
    wire [8:0] _239;
    wire [8:0] _35;
    wire [8:0] _251;
    wire [8:0] _252;
    wire _248;
    wire _246;
    wire _240;
    wire _36;
    wire _247;
    wire _249;
    wire _244;
    wire _241;
    wire _37;
    wire _242;
    wire _38;
    wire _243;
    wire _245;
    wire _250;
    wire [15:0] _259;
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
    wire [73:0] _140;
    wire _260;
    wire _40;
    wire [7:0] _76;
    wire [7:0] _42;
    wire [3:0] _58;
    wire _57;
    wire [7:0] _44;
    wire _56;
    wire [304:0] _78;
    wire [7:0] _79;
    wire _142;
    wire _144;
    wire [1:0] _52 = 2'b00;
    wire [1:0] _51 = 2'b00;
    wire _46;
    wire vdd = 1'b1;
    wire _261;
    wire [1:0] _262;
    wire [1:0] _47;
    reg [1:0] _54;
    wire _55;
    wire _49;
    wire [73:0] _182;
    wire [5:0] _188;
    wire _263;
    wire [7:0] _267;

    /* logic */
    assign _184 = _78[7:4];
    assign _185 = { _141, _183, _184 };
    assign _190 = _78[3:0];
    assign _189 = _188[5:4];
    assign _187 = _186[5:4];
    assign _191 = { _187, _189, _190 };
    assign _266 = _223 | _260;
    assign _265 = _188[2:0];
    assign _186 = _140[42:37];
    assign _264 = _186[2:0];
    assign _192 = _140[62:55];
    assign _3 = _192;
    assign _180 = _179[9:9];
    assign _174 = _172[8:8];
    assign _173 = _172[7:0];
    assign _163 = _66[0:0];
    assign _164 = ~ _163;
    assign _183 = _182[44:43];
    assign _4 = _183;
    assign _161 = _4[0:0];
    assign _162 = ~ _161;
    assign _165 = _162 & _164;
    assign _156 = _99[0:0];
    always @(posedge _49 or negedge _55) begin
        if (_55 == 0)
            _159 <= _157;
        else
            _159 <= _156;
    end
    assign _155 = _99[0:0];
    assign _160 = { _155, _159 };
    assign _153 = _66[1:0];
    assign _154 = { _153, _99 };
    assign _152 = _78[164:133];
    assign _151 = _78[132:101];
    assign _150 = _78[100:93];
    assign _149 = _78[92:85];
    assign _148 = _78[84:77];
    assign _147 = _78[76:61];
    assign _146 = _78[60:45];
    assign _145 = _79[2:2];
    assign _143 = ~ _81;
    assign _5 = _39;
    assign _193 = _182[36:21];
    assign _6 = _193;
    assign _211 = _81 ? _210 : _6;
    assign _194 = _182[20:12];
    assign _7 = _194;
    assign _195 = _182[9:1];
    assign _8 = _195;
    assign _207 = _11 ? _7 : _8;
    assign _209 = _81 ? _208 : _207;
    assign _204 = _78[43:43];
    assign _202 = ~ _10;
    assign _196 = _182[0:0];
    assign _9 = _196;
    assign _203 = _11 ? _202 : _9;
    assign _205 = _81 ? _204 : _203;
    assign _200 = _78[41:41];
    assign _197 = _182[11:11];
    assign _10 = _197;
    assign _198 = _182[10:10];
    assign _11 = _198;
    assign _199 = _11 & _10;
    assign _201 = _81 ? _200 : _199;
    assign _206 = _201 | _205;
    RM_IHPSG13_1P_512x16_c2_bm_bist
        u_sram0
        ( .A_CLK(_49), .A_MEN(_206), .A_WEN(_201), .A_REN(_205), .A_ADDR(_209), .A_DIN(_211), .A_DLY(vdd), .A_BM(_212), .A_BIST_CLK(gnd), .A_BIST_EN(gnd), .A_BIST_MEN(gnd), .A_BIST_WEN(gnd), .A_BIST_REN(gnd), .A_BIST_ADDR(_214), .A_BIST_DIN(_215), .A_BIST_BM(_216), .A_DOUT(_218[15:0]) );
    assign _12 = _218;
    assign _13 = _12;
    assign _219 = _140[73:65];
    assign _14 = _219;
    assign _220 = _182[73:65];
    assign _15 = _220;
    assign _75 = ~ _31;
    assign _74 = ~ _23;
    assign _67 = _66[1:0];
    assign _69 = _67 == _68;
    assign _73 = _69 | _72;
    assign _221 = _140[64:64];
    assign _16 = _221;
    assign _222 = _182[64:64];
    assign _17 = _222;
    assign _59 = _17 | _16;
    assign _223 = _182[63:63];
    assign _18 = _223;
    assign _224 = _182[62:55];
    assign _19 = _224;
    assign _225 = _182[45:45];
    assign _20 = _225;
    assign _226 = _137[7:0];
    assign _21 = _226;
    assign _169 = _78[172:165];
    assign _170 = _134 ? _21 : _169;
    assign _167 = _78[173:173];
    assign _168 = _167 | _134;
    assign _166 = _79[2:2];
    jpe_fifo
        u_pee0_tx_fifo
        ( .clk(_49), .rst_n(_55), .clear(_166), .push(_168), .din(_170), .pop(_20), .full(_172[9:9]), .empty(_172[8:8]), .dout(_172[7:0]) );
    assign _227 = _172[9:9];
    assign _22 = _227;
    assign _133 = ~ _22;
    assign _228 = _137[8:8];
    assign _23 = _228;
    assign _131 = ~ _23;
    assign _130 = _79[7:7];
    assign _132 = _130 & _131;
    assign _134 = _132 & _133;
    assign _129 = _78[304:304];
    assign _135 = _129 | _134;
    assign _229 = _140[53:46];
    assign _24 = _229;
    assign _230 = _140[54:54];
    assign _25 = _230;
    assign _128 = _79[3:3];
    jpe_fifo
        u_pee1_rx_fifo
        ( .clk(_49), .rst_n(_55), .clear(_128), .push(_25), .din(_24), .pop(_135), .full(_137[9:9]), .empty(_137[8:8]), .dout(_137[7:0]) );
    assign _138 = _137[9:9];
    assign _127 = _125[8:8];
    assign _231 = _140[45:45];
    assign _26 = _231;
    assign _232 = _179[7:0];
    assign _27 = _232;
    assign _122 = _78[302:295];
    assign _123 = _120 ? _27 : _122;
    assign _233 = _125[9:9];
    assign _28 = _233;
    assign _119 = ~ _28;
    assign _176 = _78[174:174];
    assign _177 = _176 | _120;
    assign _234 = _182[53:46];
    assign _29 = _234;
    assign _235 = _182[54:54];
    assign _30 = _235;
    assign _175 = _79[2:2];
    jpe_fifo
        u_pee0_rx_fifo
        ( .clk(_49), .rst_n(_55), .clear(_175), .push(_30), .din(_29), .pop(_177), .full(_179[9:9]), .empty(_179[8:8]), .dout(_179[7:0]) );
    assign _236 = _179[8:8];
    assign _31 = _236;
    assign _117 = ~ _31;
    assign _116 = _79[6:6];
    assign _118 = _116 & _117;
    assign _120 = _118 & _119;
    assign _115 = _78[303:303];
    assign _121 = _115 | _120;
    assign _114 = _79[3:3];
    jpe_fifo
        u_pee1_tx_fifo
        ( .clk(_49), .rst_n(_55), .clear(_114), .push(_121), .din(_123), .pop(_26), .full(_125[9:9]), .empty(_125[8:8]), .dout(_125[7:0]) );
    assign _126 = _125[7:0];
    assign _111 = _66[2:2];
    assign _112 = ~ _111;
    assign _141 = _140[44:43];
    assign _32 = _141;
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
    assign _210 = _78[40:25];
    assign _237 = _140[36:21];
    assign _33 = _237;
    assign _253 = _81 ? _210 : _33;
    assign _208 = _78[24:16];
    assign _238 = _140[20:12];
    assign _34 = _238;
    assign _239 = _140[9:1];
    assign _35 = _239;
    assign _251 = _38 ? _34 : _35;
    assign _252 = _81 ? _208 : _251;
    assign _248 = _78[44:44];
    assign _246 = ~ _37;
    assign _240 = _140[0:0];
    assign _36 = _240;
    assign _247 = _38 ? _246 : _36;
    assign _249 = _81 ? _248 : _247;
    assign _244 = _78[42:42];
    assign _241 = _140[11:11];
    assign _37 = _241;
    assign _242 = _140[10:10];
    assign _38 = _242;
    assign _243 = _38 & _37;
    assign _245 = _81 ? _244 : _243;
    assign _250 = _245 | _249;
    RM_IHPSG13_1P_512x16_c2_bm_bist
        u_sram1
        ( .A_CLK(_49), .A_MEN(_250), .A_WEN(_245), .A_REN(_249), .A_ADDR(_252), .A_DIN(_253), .A_DLY(vdd), .A_BM(_254), .A_BIST_CLK(gnd), .A_BIST_EN(gnd), .A_BIST_MEN(gnd), .A_BIST_WEN(gnd), .A_BIST_REN(gnd), .A_BIST_ADDR(_255), .A_BIST_DIN(_256), .A_BIST_BM(_257), .A_DOUT(_259[15:0]) );
    assign _39 = _259;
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
        ( .clk(_49), .rst_n(_55), .run_en(_83), .soft_rst(_84), .cfg_reg(_85), .clkdiv_inc(_86), .lut_cfg(_87), .codec_ext(_88), .crc_width_ext(_89), .crc_poly(_90), .crc_seed(_91), .sram_dout(_39), .pins_in(_102), .rx_hist_pair(_108), .se0_detect(_72), .bus_collision(_113), .tx_fifo_dout(_126), .tx_fifo_empty(_127), .rx_fifo_full(_138), .mbox_in(_19), .pc_dbg(_140[73:65]), .stack_ovf(_140[64:64]), .irq_out(_140[63:63]), .mbox_out(_140[62:55]), .rx_fifo_push(_140[54:54]), .rx_fifo_din(_140[53:46]), .tx_fifo_pop(_140[45:45]), .pins_oe(_140[44:43]), .pins_out(_140[42:37]), .sram_data_wdata(_140[36:21]), .sram_data_addr(_140[20:12]), .sram_data_we(_140[11:11]), .sram_data_req(_140[10:10]), .sram_addr(_140[9:1]), .sram_ren(_140[0:0]) );
    assign _260 = _140[63:63];
    assign _40 = _260;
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
    assign _142 = _79[0:0];
    assign _144 = _142 & _143;
    assign _46 = rst_n;
    assign _261 = _54[0:0];
    assign _262 = { _261, vdd };
    assign _47 = _262;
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
        ( .clk(_49), .rst_n(_55), .run_en(_144), .soft_rst(_145), .cfg_reg(_146), .clkdiv_inc(_147), .lut_cfg(_148), .codec_ext(_149), .crc_width_ext(_150), .crc_poly(_151), .crc_seed(_152), .sram_dout(_12), .pins_in(_154), .rx_hist_pair(_160), .se0_detect(_69), .bus_collision(_165), .tx_fifo_dout(_173), .tx_fifo_empty(_174), .rx_fifo_full(_180), .mbox_in(_3), .pc_dbg(_182[73:65]), .stack_ovf(_182[64:64]), .irq_out(_182[63:63]), .mbox_out(_182[62:55]), .rx_fifo_push(_182[54:54]), .rx_fifo_din(_182[53:46]), .tx_fifo_pop(_182[45:45]), .pins_oe(_182[44:43]), .pins_out(_182[42:37]), .sram_data_wdata(_182[36:21]), .sram_data_addr(_182[20:12]), .sram_data_we(_182[11:11]), .sram_data_req(_182[10:10]), .sram_addr(_182[9:1]), .sram_ren(_182[0:0]) );
    assign _188 = _182[42:37];
    assign _263 = _188[3:3];
    assign _267 = { _263, _264, _265, _266 };

    /* aliases */

    /* output assignments */
    assign uo_out = _267;
    assign uio_out = _191;
    assign uio_oe = _185;

endmodule
