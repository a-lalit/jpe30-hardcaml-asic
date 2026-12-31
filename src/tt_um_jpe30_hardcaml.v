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
    rx_fifo_full,
    crc_seed,
    crc_poly,
    bus_collision,
    se0_detect,
    rx_hist_pair,
    lut_cfg,
    crc_width_ext,
    rx_pin_in,
    pins_in,
    tx_fifo_dout,
    tx_fifo_empty,
    mbox_in,
    sram_dout,
    rst_n,
    clk,
    codec_ext,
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
    tx_underrun,
    rx_overrun,
    bad_exec_sticky,
    pc_dbg
);

    input [15:0] clkdiv_inc;
    input rx_fifo_full;
    input [31:0] crc_seed;
    input [31:0] crc_poly;
    input bus_collision;
    input se0_detect;
    input [1:0] rx_hist_pair;
    input [7:0] lut_cfg;
    input [7:0] crc_width_ext;
    input rx_pin_in;
    input [7:0] pins_in;
    input [7:0] tx_fifo_dout;
    input tx_fifo_empty;
    input [7:0] mbox_in;
    input [15:0] sram_dout;
    input rst_n;
    input clk;
    input [7:0] codec_ext;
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
    output tx_underrun;
    output rx_overrun;
    output bad_exec_sticky;
    output [8:0] pc_dbg;

    /* signal declarations */
    wire _263 = 1'b0;
    wire _262 = 1'b0;
    wire _267 = 1'b0;
    wire _265 = 1'b1;
    wire _119 = 1'b0;
    wire _118 = 1'b0;
    wire _123 = 1'b0;
    wire _121 = 1'b1;
    wire _122;
    wire _124;
    wire _2;
    reg _120;
    wire _259;
    wire _260;
    wire _261;
    wire _266;
    wire _268;
    wire _3;
    reg _264;
    wire _273 = 1'b0;
    wire _272 = 1'b0;
    wire _503 = 1'b0;
    wire _492 = 1'b1;
    wire _493;
    wire _494;
    wire _495;
    wire _496;
    wire _484 = 1'b1;
    wire _485;
    wire _486;
    wire _487;
    wire _488;
    wire _476;
    wire _489;
    wire _474;
    wire _497;
    wire _498;
    wire _276;
    wire _499;
    wire _500;
    wire _501;
    wire _502;
    wire _504;
    wire _5;
    reg _274;
    wire _506 = 1'b0;
    wire _505 = 1'b0;
    wire _523 = 1'b0;
    wire _514 = 1'b1;
    wire _515;
    wire _516;
    wire _517;
    wire _518;
    wire _509;
    wire _519;
    wire _520;
    wire _521;
    wire _522;
    wire _524;
    wire _7;
    reg _507;
    wire _526 = 1'b0;
    wire _525 = 1'b0;
    wire _564 = 1'b0;
    wire _557 = 1'b1;
    wire _558;
    wire _559;
    wire _529;
    wire _560;
    wire _561;
    wire _562;
    wire _563;
    wire _565;
    wire _9;
    reg _527;
    wire _567 = 1'b0;
    wire _566 = 1'b0;
    wire _580 = 1'b0;
    wire _574;
    wire [2:0] _572 = 3'b100;
    wire _573;
    wire _575;
    wire _570;
    wire _576;
    wire _577;
    wire _578;
    wire _579;
    wire _581;
    wire _11;
    reg _568;
    wire [7:0] _583 = 8'b00000000;
    wire [7:0] _582 = 8'b00000000;
    wire [2:0] _589 = 3'b001;
    wire [2:0] _588;
    wire _590;
    wire [7:0] _594;
    wire [7:0] _595;
    wire _586;
    wire [7:0] _596;
    wire [7:0] _597;
    wire [7:0] _598;
    wire [7:0] _599;
    wire [7:0] _600;
    wire [7:0] _13;
    reg [7:0] _584;
    wire _611;
    wire [2:0] _608 = 3'b000;
    wire [2:0] _607;
    wire _609;
    wire _604;
    wire _605;
    wire [2:0] _601 = 3'b100;
    wire _602;
    wire _603;
    wire _606;
    wire _610;
    wire _612;
    wire _628;
    wire _626;
    wire _624;
    wire _625;
    wire _627;
    wire [7:0] _638;
    wire _654;
    wire _651;
    wire _650;
    wire _652;
    wire _653;
    wire _655;
    wire _648;
    wire [2:0] _645 = 3'b000;
    wire [2:0] _644;
    wire _646;
    wire _642;
    wire [2:0] _639 = 3'b100;
    wire _640;
    wire _641;
    wire _643;
    wire _647;
    wire _649;
    wire _656;
    wire [1:0] _754 = 2'b00;
    wire [1:0] _752 = 2'b11;
    wire _658 = 1'b0;
    wire _657 = 1'b0;
    wire _716 = 1'b0;
    wire _709 = 1'b1;
    wire _710;
    wire _707;
    wire _681 = 1'b1;
    wire _682;
    wire _680;
    wire _683;
    wire [2:0] _677 = 3'b001;
    wire _678;
    wire _708;
    wire _676;
    wire _711;
    wire _671 = 1'b1;
    wire _672;
    wire _667;
    wire _668;
    wire _665;
    wire _669;
    wire _663;
    wire _673;
    wire _661;
    wire _674;
    wire _660;
    wire _712;
    wire _713;
    wire _714;
    wire _715;
    wire _717;
    wire _18;
    reg _659;
    wire _719 = 1'b0;
    wire _718 = 1'b0;
    wire _745 = 1'b0;
    wire _738 = 1'b1;
    wire _739;
    wire _735 = 1'b1;
    wire _736;
    wire _734;
    wire _737;
    wire _733;
    wire _740;
    wire _729 = 1'b1;
    wire _730;
    wire _726;
    wire _725;
    wire _666;
    wire _727;
    wire [2:0] _664 = 3'b001;
    wire _724;
    wire _728;
    wire _723;
    wire _731;
    wire _722;
    wire _732;
    wire _721;
    wire _741;
    wire _742;
    wire _743;
    wire _744;
    wire _746;
    wire _19;
    reg _720;
    wire [1:0] _751;
    wire [1:0] _753;
    wire _747;
    wire [1:0] _755;
    wire [3:0] _951;
    wire [1:0] _950 = 2'b00;
    wire [5:0] _952;
    wire _757 = 1'b0;
    wire _756 = 1'b0;
    wire _781 = 1'b0;
    wire _774;
    wire _771;
    wire _770;
    wire _772;
    wire _768;
    wire _773;
    wire _767;
    wire _775;
    wire _765;
    wire _776;
    wire _762;
    wire _761;
    wire _763;
    wire _760;
    wire _764;
    wire _759;
    wire _777;
    wire _778;
    wire _779;
    wire _780;
    wire _782;
    wire _21;
    reg _758;
    wire _784 = 1'b0;
    wire _783 = 1'b0;
    wire _820 = 1'b0;
    wire _814;
    wire _812;
    wire _811;
    wire _813;
    wire _810;
    wire _815;
    wire _807;
    wire _806;
    wire _808;
    wire _803;
    wire _801;
    wire _799;
    wire _797;
    wire _800;
    wire _795;
    wire _802;
    wire [1:0] _792 = 2'b01;
    wire _793;
    wire _804;
    wire _805;
    wire _787;
    wire _809;
    wire _786;
    wire _816;
    wire _817;
    wire _818;
    wire _819;
    wire _821;
    wire _22;
    reg _785;
    wire _823 = 1'b0;
    wire _822 = 1'b0;
    wire _848 = 1'b0;
    wire _842;
    wire _840;
    wire _839;
    wire _841;
    wire _838;
    wire _843;
    wire _835;
    wire _834;
    wire _836;
    wire _831;
    wire _829;
    wire _828;
    wire _830;
    wire [1:0] _794 = 2'b10;
    wire _827;
    wire _832;
    wire _833;
    wire _826;
    wire _837;
    wire _825;
    wire _844;
    wire _845;
    wire _846;
    wire _847;
    wire _849;
    wire _23;
    reg _824;
    wire _851 = 1'b0;
    wire _850 = 1'b0;
    wire _873 = 1'b0;
    wire _867;
    wire _865;
    wire _864;
    wire _866;
    wire _863;
    wire _868;
    wire _860;
    wire _859;
    wire _861;
    wire _856;
    wire [1:0] _796 = 2'b11;
    wire _855;
    wire _857;
    wire [2:0] _788 = 3'b000;
    wire _789;
    wire _790;
    wire _858;
    wire _854;
    wire _862;
    wire _853;
    wire _869;
    wire _870;
    wire _871;
    wire _872;
    wire _874;
    wire _24;
    reg _852;
    wire _876 = 1'b0;
    wire _875 = 1'b0;
    wire _911 = 1'b0;
    wire _905;
    wire _903;
    wire _901;
    wire _899;
    wire _898;
    wire _900;
    wire _897;
    wire _902;
    wire _896;
    wire _904;
    wire _895;
    wire _906;
    wire _890 = 1'b0;
    wire _889;
    wire _891;
    wire _885;
    wire _892;
    wire _883;
    wire _882;
    wire _884;
    wire _880;
    wire _893;
    wire _879;
    wire _894;
    wire _878;
    wire _907;
    wire _908;
    wire _909;
    wire _910;
    wire _912;
    wire _25;
    reg _877;
    wire _914 = 1'b0;
    wire _913 = 1'b0;
    wire _947 = 1'b0;
    wire _940;
    wire _941;
    wire _938;
    wire _684;
    wire _706;
    wire _935;
    wire _936;
    wire _933;
    wire [2:0] _769 = 3'b111;
    wire _932;
    wire _934;
    wire [2:0] _679 = 3'b110;
    wire _931;
    wire _937;
    wire [2:0] _766 = 3'b101;
    wire _930;
    wire _939;
    wire [2:0] _675 = 3'b000;
    wire _929;
    wire _942;
    wire _924 = 1'b0;
    wire _922;
    wire _923;
    wire [4:0] _887 = 5'b00000;
    wire [4:0] _886;
    wire _888;
    wire _925;
    wire _926;
    wire _920;
    wire [2:0] _881 = 3'b101;
    wire _919;
    wire _921;
    wire [2:0] _662 = 3'b000;
    wire _918;
    wire _927;
    wire _917;
    wire _928;
    wire _916;
    wire _943;
    wire _944;
    wire _945;
    wire _946;
    wire _948;
    wire _26;
    reg _915;
    wire [5:0] _949;
    wire _749;
    wire _670;
    wire _748;
    wire _750;
    wire [5:0] _953;
    wire [7:0] _956;
    wire [7:0] _954 = 8'b00000000;
    wire [15:0] _957;
    wire [6:0] _962 = 7'b0000000;
    wire [6:0] _961 = 7'b0000000;
    wire [6:0] _1007 = 7'b0000000;
    wire [6:0] _996 = 7'b0000001;
    wire [6:0] _997;
    wire [6:0] _998;
    wire [6:0] _999;
    wire [6:0] _1000;
    wire [6:0] _990 = 7'b0000001;
    wire [6:0] _991;
    wire [6:0] _992;
    wire [6:0] _993;
    wire [6:0] _994;
    wire _989;
    wire [6:0] _995;
    wire _988;
    wire [6:0] _1001;
    wire [6:0] _1002;
    wire [6:0] _983 = 7'b0000001;
    wire [6:0] _984;
    wire [6:0] _985;
    wire [6:0] _986;
    wire [6:0] _977;
    wire _976;
    wire [6:0] _978;
    wire _973;
    wire [6:0] _979;
    wire _971;
    wire [6:0] _987;
    wire _970;
    wire [6:0] _1003;
    wire [6:0] _967 = 7'b0000001;
    wire [6:0] _968;
    wire [6:0] _964 = 7'b0000001;
    wire [6:0] _965;
    wire [6:0] _966;
    wire [6:0] _969;
    wire [6:0] _1004;
    wire [6:0] _1005;
    wire [6:0] _1006;
    wire [6:0] _1008;
    wire [6:0] _29;
    reg [6:0] _963;
    wire [1:0] _1009 = 2'b11;
    wire [8:0] _1010;
    wire _1021;
    wire [2:0] _1118 = 3'b100;
    wire _1119;
    wire _1120;
    wire [1:0] _1113 = 2'b00;
    wire _1114;
    wire _1115;
    wire [2:0] _1110 = 3'b100;
    wire [2:0] _1109;
    wire _1111;
    wire [2:0] _1106 = 3'b101;
    wire _1107;
    wire _1108;
    wire _1112;
    wire _1116;
    wire [1:0] _1101 = 2'b10;
    wire _1102;
    wire _1100;
    wire _1103;
    wire _1104;
    wire [2:0] _1096 = 3'b000;
    wire _1097;
    wire _1098;
    wire _1099;
    wire _1105;
    wire _1117;
    wire _1121;
    wire _1122;
    wire _1094;
    wire _1095;
    wire _1123;
    wire _1057;
    wire _1124;
    wire _1055;
    wire _1053;
    wire _1051;
    wire _1049;
    wire [16:0] _206 = 17'b00000000000000000;
    wire [16:0] _205 = 17'b00000000000000000;
    wire [16:0] _1750 = 17'b00000000000000000;
    wire [16:0] _1744 = 17'b01000000000000000;
    wire [2:0] _1742 = 3'b001;
    wire _1743;
    wire [16:0] _1745;
    wire _1741;
    wire [16:0] _1746;
    wire [16:0] _1739 = 17'b01000000000000000;
    wire [15:0] _35;
    wire [16:0] _1737;
    wire [15:0] _1735;
    wire [16:0] _1736;
    wire [16:0] _1738;
    wire _1731 = 1'b0;
    wire _1730 = 1'b0;
    wire _1129;
    wire _36;
    reg _1732;
    wire _1733;
    wire _1729;
    wire _1734;
    wire [16:0] _1740;
    wire [16:0] _1747;
    wire [2:0] _269 = 3'b000;
    wire [2:0] _136 = 3'b000;
    wire [2:0] _135 = 3'b000;
    wire [2:0] _1727 = 3'b000;
    wire [2:0] _1723 = 3'b001;
    wire [2:0] _1724;
    wire [2:0] _1720 = 3'b000;
    wire [2:0] _1718 = 3'b000;
    wire _1716;
    wire [1:0] _1715 = 2'b00;
    wire [2:0] _1717;
    wire [1:0] _1713;
    wire [2:0] _1714;
    wire [2:0] _798;
    wire [1:0] _791;
    reg [2:0] _1719;
    wire [2:0] _1711 = 3'b000;
    wire _1712;
    wire [2:0] _1721;
    wire _250;
    wire [3:0] _244 = 4'b0000;
    wire _245;
    wire [2:0] _227 = 3'b011;
    wire _228;
    wire _229;
    wire _236;
    wire _238;
    wire _240;
    wire _246;
    wire _251;
    wire _38;
    wire _223;
    wire _224;
    wire [2:0] _220 = 3'b000;
    wire [2:0] _219;
    wire _221;
    wire _217;
    wire [2:0] _214 = 3'b100;
    wire _215;
    wire _216;
    wire _218;
    wire _222;
    wire _225;
    wire _209;
    wire _201;
    wire _200;
    wire _199;
    wire _198;
    wire _197;
    wire _196;
    wire _195;
    wire [7:0] _192 = 8'b00000000;
    wire [7:0] _191 = 8'b00000000;
    wire [7:0] _1135 = 8'b00000000;
    wire [7:0] _1131;
    wire [7:0] _1132;
    wire [7:0] _1133;
    wire [7:0] _1130 = 8'b00000000;
    wire [7:0] _1134;
    wire [7:0] _1136;
    wire [7:0] _39;
    reg [7:0] _193;
    wire _194;
    reg _202;
    wire _189;
    wire _190;
    wire _203;
    wire _186;
    wire _185;
    wire _184;
    wire _183;
    wire _182;
    wire _181;
    wire _180;
    wire [7:0] _177 = 8'b00000000;
    wire [7:0] _176 = 8'b00000000;
    wire [7:0] _1142 = 8'b00000000;
    wire [7:0] _1138;
    wire [7:0] _1139;
    wire [7:0] _1140;
    wire [7:0] _1137 = 8'b00000000;
    wire [7:0] _1141;
    wire [7:0] _1143;
    wire [7:0] _40;
    reg [7:0] _178;
    wire _179;
    reg _187;
    wire _173;
    wire _172;
    wire _171;
    wire _170;
    wire _169;
    wire _168;
    wire _167;
    wire [7:0] _164 = 8'b00000000;
    wire [7:0] _163 = 8'b00000000;
    wire [7:0] _1144;
    wire [7:0] _41;
    reg [7:0] _165;
    wire _166;
    reg _174;
    wire _162;
    wire _175;
    wire _188;
    wire _204;
    wire _160;
    wire [2:0] _150;
    reg _159;
    wire _161;
    wire [1:0] _149;
    reg _210;
    wire _211;
    wire [2:0] _146 = 3'b001;
    wire _147;
    wire _148;
    wire _212;
    wire [2:0] _138 = 3'b000;
    wire _139;
    wire _140;
    wire _213;
    wire _226;
    wire _252;
    wire _256;
    wire _257;
    wire _126 = 1'b0;
    wire _125 = 1'b0;
    wire _1709 = 1'b0;
    wire _1702 = 1'b1;
    wire _1701;
    wire _1703;
    wire _1704;
    wire [15:0] _142 = 16'b0000000000000000;
    wire [15:0] _141 = 16'b0000000000000000;
    wire [15:0] _1146 = 16'b0000000000000000;
    wire [15:0] _1145;
    wire [15:0] _1147;
    wire [15:0] _42;
    reg [15:0] _143;
    wire _116 = 1'b0;
    wire _115 = 1'b0;
    wire _1696 = 1'b0;
    wire [8:0] _1693 = 9'b110000000;
    wire [8:0] _109 = 9'b000000000;
    wire [8:0] _108 = 9'b000000000;
    wire [8:0] _1223 = 9'b000000000;
    wire [8:0] _1215 = 9'b000000000;
    wire [8:0] _1214;
    wire [8:0] _1211 = 9'b110000000;
    wire [8:0] _1210;
    wire _1212;
    wire _1213;
    wire [8:0] _1216;
    wire [8:0] _1217;
    wire [8:0] _1218;
    wire [8:0] _1206 = 9'b000000000;
    wire [8:0] _1205;
    wire [7:0] _1201 = 8'b10000000;
    wire _1202;
    wire _1203;
    wire [8:0] _1207;
    wire _1200;
    wire [8:0] _1208;
    wire [8:0] _1154 = 9'b000000000;
    wire [8:0] _1153 = 9'b000000000;
    wire [8:0] _1176;
    wire [8:0] _1177;
    wire [8:0] _1178;
    wire [8:0] _1149 = 9'b000000000;
    wire [8:0] _1148 = 9'b000000000;
    wire [8:0] _1156;
    wire [8:0] _1157;
    wire [8:0] _1158;
    wire _1151;
    wire [8:0] _1159;
    wire [8:0] _1160;
    wire [8:0] _1161;
    wire [8:0] _1162;
    wire [8:0] _1163;
    wire [8:0] _43;
    reg [8:0] _1150;
    wire [8:0] _1173;
    wire _1169;
    wire [8:0] _1174;
    wire _1166;
    wire [8:0] _1175;
    wire _1164;
    wire [8:0] _1179;
    wire [8:0] _1180;
    wire [8:0] _1181;
    wire [8:0] _1182;
    wire [8:0] _1183;
    wire [8:0] _44;
    reg [8:0] _1155;
    wire [8:0] _1196;
    wire _1195;
    wire [8:0] _1197;
    wire _1194;
    wire [8:0] _1198;
    wire _1193;
    wire [8:0] _1209;
    wire _1192;
    wire [8:0] _1219;
    wire [8:0] _1189 = 9'b000000000;
    wire [8:0] _1187 = 9'b000000001;
    wire [8:0] _1188;
    wire [8:0] _1184 = 9'b101111111;
    wire _1185;
    wire _1186;
    wire [8:0] _1190;
    wire [8:0] _1191;
    wire [8:0] _1220;
    wire [8:0] _1221;
    wire [8:0] _1222;
    wire [8:0] _1224;
    wire [8:0] _45;
    reg [8:0] _111;
    wire _1694;
    wire _483;
    wire [3:0] _621 = 4'b0111;
    wire [3:0] _479 = 4'b0000;
    wire [3:0] _478 = 4'b0000;
    wire [3:0] _1259 = 4'b0000;
    wire [3:0] _1250 = 4'b0000;
    wire [3:0] _1248 = 4'b0001;
    wire [3:0] _1249;
    wire [3:0] _490 = 4'b0111;
    wire _491;
    wire [3:0] _1251;
    wire [3:0] _1252;
    wire [3:0] _1244 = 4'b0000;
    wire [3:0] _1242 = 4'b0001;
    wire [3:0] _1243;
    wire [3:0] _481 = 4'b0111;
    wire _482;
    wire [3:0] _1245;
    wire [3:0] _1246;
    wire _1241;
    wire [3:0] _1247;
    wire _1240;
    wire [3:0] _1253;
    wire [3:0] _1254;
    wire [3:0] _1236 = 4'b0000;
    wire [2:0] _1234 = 3'b000;
    wire [2:0] _1233;
    wire _1235;
    wire [3:0] _1237;
    wire [3:0] _1238;
    wire [3:0] _1230 = 4'b0000;
    wire _1229;
    wire [3:0] _1231;
    wire _1227;
    wire [3:0] _1232;
    wire _1226;
    wire [3:0] _1239;
    wire _1225;
    wire [3:0] _1255;
    wire [3:0] _1256;
    wire [3:0] _1257;
    wire [3:0] _1258;
    wire [3:0] _1260;
    wire [3:0] _46;
    reg [3:0] _480;
    wire _622;
    wire _477;
    wire _468;
    wire _466;
    wire [31:0] _48;
    wire [31:0] _50;
    wire [2:0] _461;
    wire [2:0] _458 = 3'b010;
    wire [2:0] _457;
    wire _459;
    wire _460;
    wire _456;
    wire _343;
    wire _341;
    wire _342;
    wire _344;
    wire _345;
    wire _338;
    wire _336;
    wire _337;
    wire _339;
    wire _340;
    wire _346;
    wire _331;
    wire _330;
    wire _332;
    wire _333;
    wire _327;
    wire _328;
    wire _329;
    wire _334;
    wire _320;
    wire _318;
    wire _51;
    wire [2:0] _313 = 3'b011;
    wire _314;
    wire _131 = 1'b0;
    wire _130 = 1'b0;
    wire _1668 = 1'b0;
    wire _1661 = 1'b0;
    wire _1662;
    wire _1663;
    wire _1658 = 1'b0;
    wire [2:0] _1199 = 3'b100;
    wire _1657;
    wire _1659;
    wire _1653 = 1'b0;
    wire [2:0] _1651 = 3'b110;
    wire _1652;
    wire _1654;
    wire _1649 = 1'b0;
    wire [2:0] _981 = 3'b110;
    wire [2:0] _980;
    wire _982;
    wire _1650;
    wire _1655;
    wire _1645 = 1'b0;
    wire [1:0] _1170 = 2'b00;
    wire [1:0] _552 = 2'b00;
    wire [1:0] _551 = 2'b00;
    wire [1:0] _1595 = 2'b00;
    wire [1:0] _1586 = 2'b01;
    wire [1:0] _1587;
    wire _1152;
    wire [1:0] _1588;
    wire [1:0] _554 = 2'b10;
    wire _555;
    wire _550;
    wire _556;
    wire [1:0] _1589;
    wire _53;
    wire _55;
    wire _158;
    wire _157;
    wire _156;
    wire _155;
    wire _154;
    wire _153;
    wire _152;
    wire _151;
    wire [2:0] _547;
    reg _548;
    wire [7:0] _544 = 8'b00000000;
    wire _545;
    wire _546;
    wire [7:0] _542 = 8'b00000000;
    wire _543;
    wire [7:0] _536 = 8'b00000000;
    wire _537;
    wire _538;
    wire [7:0] _534 = 8'b00000000;
    wire [7:0] _532 = 8'b00000000;
    wire [7:0] _531 = 8'b00000000;
    wire [7:0] _1570 = 8'b00000001;
    wire [7:0] _1571;
    wire [7:0] _1566 = 8'b00000000;
    wire _1567;
    wire _1568;
    wire [2:0] _1564 = 3'b010;
    wire _1565;
    wire _1569;
    wire [7:0] _1572;
    wire [2:0] _1560 = 3'b010;
    wire _1561;
    wire [7:0] _1562;
    wire _1335;
    wire _1334;
    wire _1333;
    wire _1332;
    wire _1331;
    wire _1330;
    wire _1329;
    wire _1328;
    wire [7:0] _1336;
    wire [7:0] _1326 = 8'b00000001;
    wire [7:0] _1327;
    wire [7:0] _1324 = 8'b00000001;
    wire [7:0] _1325;
    wire [7:0] _1323;
    wire [7:0] _1322;
    wire [7:0] _1321;
    wire [7:0] _1319 = 8'b00000000;
    wire [7:0] _1318;
    wire [7:0] _592 = 8'b00000000;
    wire [7:0] _591 = 8'b00000000;
    wire [7:0] _1360;
    wire [1:0] _57;
    wire [5:0] _1357;
    wire [7:0] _1358;
    wire [6:0] _635;
    wire [7:0] _636;
    wire _632;
    wire [1:0] _448 = 2'b11;
    wire [2:0] _449;
    reg _450;
    wire _451;
    wire _445 = 1'b0;
    wire _444 = 1'b0;
    wire _1271 = 1'b0;
    wire _1264;
    wire _1265;
    wire _1266;
    wire _1261;
    wire _1267;
    wire _1268;
    wire _1269;
    wire _1270;
    wire _1272;
    wire _58;
    reg _446;
    wire _447;
    wire _452;
    wire _441;
    wire _440;
    wire _439;
    wire _438;
    wire _437;
    wire _436;
    wire _435;
    wire _434;
    wire [1:0] _432 = 2'b10;
    wire [2:0] _433;
    reg _442;
    wire _443;
    wire _453;
    wire _429;
    wire _430;
    wire _425 = 1'b0;
    wire _424 = 1'b0;
    wire _1311 = 1'b0;
    wire _1263;
    wire _1304;
    wire _1305;
    wire _1306;
    wire _1300;
    wire _703;
    wire _702;
    wire _701;
    wire _700;
    wire _699;
    wire _698;
    wire _697;
    wire [7:0] _60;
    wire _696;
    wire [2:0] _695;
    reg _704;
    wire _692;
    wire _693;
    wire _690;
    wire _688;
    wire _419;
    wire _418;
    wire _417;
    wire _416;
    wire _415;
    wire _414;
    wire _413;
    wire _412;
    wire _411;
    wire _410;
    wire _409;
    wire _408;
    wire _407;
    wire _406;
    wire _405;
    wire _404;
    wire _403;
    wire _402;
    wire _401;
    wire _400;
    wire _399;
    wire _398;
    wire _397;
    wire _396;
    wire _395;
    wire _394;
    wire _393;
    wire _392;
    wire _391;
    wire _390;
    wire _389;
    wire [31:0] _61;
    wire _388;
    wire [5:0] _383 = 6'b000001;
    wire [5:0] _380 = 6'b001000;
    wire [5:0] _379 = 6'b000101;
    wire [5:0] _378 = 6'b010000;
    wire [5:0] _377 = 6'b100000;
    wire [1:0] _376;
    reg [5:0] _381;
    wire [5:0] _374 = 6'b100000;
    wire [5:0] _372 = 6'b100000;
    wire _373;
    wire [5:0] _375;
    wire [5:0] _370 = 6'b000000;
    wire [7:0] _63;
    wire [5:0] _369;
    wire _371;
    wire [5:0] _382;
    wire [5:0] _384;
    wire [4:0] _385;
    wire [4:0] _386;
    wire [4:0] _367 = 5'b00000;
    wire [4:0] _366 = 5'b00000;
    wire [4:0] _1289 = 5'b00000;
    wire [4:0] _1281 = 5'b00001;
    wire [4:0] _1282;
    wire [4:0] _1283;
    wire [4:0] _1284;
    wire [4:0] _1278 = 5'b00000;
    wire [2:0] _1276 = 3'b000;
    wire _1277;
    wire [4:0] _1279;
    wire _1275;
    wire [4:0] _1280;
    wire _1274;
    wire [4:0] _1285;
    wire [4:0] _1286;
    wire [4:0] _1287;
    wire [4:0] _1288;
    wire [4:0] _1290;
    wire [4:0] _64;
    reg [4:0] _368;
    wire _365;
    wire [4:0] _387;
    reg _420;
    wire _421;
    wire _363;
    wire [7:0] _361;
    wire _362;
    wire _364;
    wire _422;
    wire _686;
    wire _685;
    wire _687;
    wire _689;
    wire _691;
    wire _694;
    wire _705;
    wire _1301;
    wire _1302;
    wire _1296;
    wire [2:0] _1294 = 3'b011;
    wire _1295;
    wire _1297;
    wire _1293;
    wire _1298;
    wire _1292;
    wire _1303;
    wire _1291;
    wire _1307;
    wire _1308;
    wire _1309;
    wire _1310;
    wire _1312;
    wire _65;
    reg _426;
    wire _427;
    wire _428;
    wire _431;
    wire _454;
    wire _67;
    wire _423;
    wire _455;
    wire [2:0] _630 = 3'b101;
    wire _631;
    wire _633;
    wire [6:0] _629;
    wire [7:0] _634;
    wire [7:0] _637;
    wire [7:0] _69;
    wire [2:0] _1352 = 3'b111;
    wire _1353;
    wire [7:0] _1354;
    wire [2:0] _1350 = 3'b110;
    wire _1351;
    wire [7:0] _1355;
    wire [2:0] _475 = 3'b101;
    wire _1349;
    wire [7:0] _1356;
    wire [2:0] _1347 = 3'b100;
    wire _1348;
    wire [7:0] _1359;
    wire [2:0] _1345 = 3'b011;
    wire _1346;
    wire [7:0] _1361;
    wire [2:0] _1343 = 3'b010;
    wire _1344;
    wire [7:0] _1362;
    wire [2:0] _1341 = 3'b001;
    wire _1342;
    wire [7:0] _1363;
    wire [2:0] _473 = 3'b000;
    wire _1340;
    wire [7:0] _1364;
    wire [7:0] _1365;
    wire [2:0] _1228 = 3'b010;
    wire _1315;
    wire [7:0] _1338;
    wire _1314;
    wire [7:0] _1339;
    wire _1313;
    wire [7:0] _1366;
    wire [7:0] _1367;
    wire [7:0] _1368;
    wire [7:0] _1369;
    wire [7:0] _1370;
    wire [7:0] _70;
    reg [7:0] _593;
    wire [7:0] _540 = 8'b00000000;
    wire [7:0] _539 = 8'b00000000;
    wire [7:0] _1537 = 8'b00000001;
    wire [7:0] _1538;
    wire [7:0] _1533 = 8'b00000000;
    wire _1534;
    wire _1535;
    wire [2:0] _1531 = 3'b100;
    wire _1532;
    wire _1536;
    wire [7:0] _1539;
    wire [7:0] _355 = 8'b00000000;
    wire [7:0] _354 = 8'b00000000;
    wire [6:0] _1500;
    wire [7:0] _1501;
    wire [7:0] _358 = 8'b00000000;
    wire [7:0] _357 = 8'b00000000;
    wire [7:0] _1373 = 8'b00000000;
    wire [7:0] _1371;
    wire [7:0] _1372;
    wire [7:0] _1374;
    wire [7:0] _71;
    reg [7:0] _359;
    wire [7:0] _360;
    wire [6:0] _1498;
    wire [7:0] _1499;
    wire [7:0] _1502;
    wire [7:0] _1497 = 8'b00000000;
    wire [7:0] _1503;
    wire [6:0] _1494;
    wire [7:0] _1495;
    wire gnd = 1'b0;
    wire [6:0] _1492;
    wire [7:0] _1493;
    wire _349;
    wire [7:0] _1496;
    wire [3:0] _351 = 4'b0000;
    wire [3:0] _242 = 4'b0000;
    wire [3:0] _241 = 4'b0000;
    wire [3:0] _1460 = 4'b0000;
    wire [3:0] _1451 = 4'b0111;
    wire [3:0] _1450 = 4'b0000;
    wire _248 = 1'b0;
    wire _247 = 1'b0;
    wire _1399 = 1'b0;
    wire _1389 = 1'b0;
    wire _1390;
    wire _1391;
    wire _1392;
    wire _1393;
    wire _1394;
    wire _1386 = 1'b0;
    wire [2:0] _975 = 3'b101;
    wire _1385;
    wire _1387;
    wire _1384;
    wire _1388;
    wire _1383;
    wire _1395;
    wire _1381 = 1'b1;
    wire _959 = 1'b0;
    wire _958 = 1'b0;
    wire _1379 = 1'b0;
    wire _1377 = 1'b0;
    wire _1375 = 1'b1;
    wire _1126;
    wire _1045;
    wire _1043;
    wire _1041;
    wire _1039;
    wire _1037;
    wire _1035;
    wire _1033;
    wire _1034;
    wire _1036;
    wire _1038;
    wire _1040;
    wire _1042;
    wire _1044;
    wire _1046;
    wire _1127;
    wire _1376;
    wire _1378;
    wire _1380;
    wire _72;
    reg _960;
    wire _1382;
    wire _1396;
    wire _1397;
    wire _1398;
    wire _1400;
    wire _73;
    reg _249;
    wire _512;
    wire _239;
    wire _513;
    wire [3:0] _1452;
    wire [3:0] _1447 = 4'b0001;
    wire [3:0] _1448;
    wire [3:0] _1444 = 4'b0000;
    wire _1445;
    wire _1446;
    wire [3:0] _1449;
    wire [3:0] _1453;
    wire [3:0] _1454;
    wire [3:0] _1455;
    wire [3:0] _1439 = 4'b1000;
    wire [3:0] _1440;
    wire [3:0] _1436 = 4'b1000;
    wire [3:0] _1434 = 4'b1000;
    wire [3:0] _1432 = 4'b1000;
    wire [3:0] _1430 = 4'b1000;
    wire [3:0] _1428 = 4'b1000;
    wire [3:0] _1426 = 4'b1000;
    wire _1425;
    wire [3:0] _1427;
    wire _1423;
    wire [3:0] _1429;
    wire _1421;
    wire [3:0] _1431;
    wire _1419;
    wire [3:0] _1433;
    wire _1417;
    wire [3:0] _1435;
    wire _1415;
    wire [3:0] _1437;
    wire _1413;
    wire [3:0] _1441;
    wire [3:0] _1442;
    wire [3:0] _1408 = 4'b1000;
    wire _1407;
    wire [3:0] _1409;
    wire _1405;
    wire [3:0] _1410;
    wire _1404;
    wire [3:0] _1443;
    wire _1403;
    wire [3:0] _1456;
    wire [3:0] _1401 = 4'b1000;
    wire [3:0] _1402;
    wire [3:0] _1457;
    wire [3:0] _1458;
    wire [3:0] _1459;
    wire [3:0] _1461;
    wire [3:0] _74;
    reg [3:0] _243;
    wire _352;
    wire _237;
    wire _350;
    wire _353;
    wire [7:0] _1504;
    wire [7:0] _1505;
    wire [7:0] _1506;
    wire [7:0] _76;
    wire _78;
    wire _1438;
    wire [7:0] _1488;
    wire [7:0] _80;
    wire [7:0] _1485;
    wire [7:0] _1483;
    wire [7:0] _1481;
    wire [31:0] _1273;
    wire [7:0] _1479;
    wire [7:0] _1477 = 8'b00000000;
    wire [2:0] _1424 = 3'b111;
    wire _1476;
    wire [7:0] _1478;
    wire [2:0] _1422 = 3'b101;
    wire _1475;
    wire [7:0] _1480;
    wire [2:0] _1420 = 3'b100;
    wire _1474;
    wire [7:0] _1482;
    wire [2:0] _1418 = 3'b011;
    wire _1473;
    wire [7:0] _1484;
    wire [2:0] _1416 = 3'b010;
    wire _1472;
    wire [7:0] _1486;
    wire [2:0] _1414 = 3'b001;
    wire _1471;
    wire [7:0] _1487;
    wire [2:0] _1412 = 3'b000;
    wire [2:0] _1411;
    wire _1470;
    wire [7:0] _1489;
    wire _587;
    wire [7:0] _1490;
    wire [2:0] _1406 = 3'b011;
    wire _1467;
    wire [7:0] _1468;
    wire _1466;
    wire [7:0] _1469;
    wire _1465;
    wire [7:0] _1491;
    wire _1464;
    wire [7:0] _1507;
    wire [15:0] _82;
    wire [7:0] _1462;
    wire [7:0] _1463;
    wire [7:0] _1508;
    wire [7:0] _1509;
    wire [7:0] _1510;
    wire [7:0] _1511;
    wire [7:0] _83;
    reg [7:0] _356;
    wire [2:0] _1527 = 3'b011;
    wire _1528;
    wire [7:0] _1529;
    wire [2:0] _1523 = 3'b001;
    wire _1524;
    wire [7:0] _1525;
    wire [4:0] _1519;
    wire [2:0] _1518 = 3'b000;
    wire [7:0] _1520;
    wire [2:0] _1516 = 3'b011;
    wire _1517;
    wire [7:0] _1521;
    wire _1515;
    wire [7:0] _1522;
    wire _1514;
    wire [7:0] _1526;
    wire _1513;
    wire [7:0] _1530;
    wire _1512;
    wire [7:0] _1540;
    wire [7:0] _1541;
    wire [7:0] _1542;
    wire [7:0] _1543;
    wire [7:0] _1544;
    wire [7:0] _84;
    reg [7:0] _541;
    wire [2:0] _1317;
    reg [7:0] _1320;
    wire [2:0] _1316;
    reg [7:0] _1337;
    wire [2:0] _1556 = 3'b000;
    wire _1557;
    wire [7:0] _1558;
    wire [4:0] _1552;
    wire [2:0] _1551 = 3'b000;
    wire [7:0] _1553;
    wire [2:0] _1549 = 3'b010;
    wire [2:0] _571;
    wire _1550;
    wire [7:0] _1554;
    wire [2:0] _569 = 3'b110;
    wire _1548;
    wire [7:0] _1555;
    wire _1547;
    wire [7:0] _1559;
    wire _1546;
    wire [7:0] _1563;
    wire _1545;
    wire [7:0] _1573;
    wire [7:0] _1574;
    wire [7:0] _1575;
    wire [7:0] _1576;
    wire [7:0] _1577;
    wire [7:0] _85;
    reg [7:0] _533;
    wire _535;
    wire [2:0] _530;
    reg _549;
    wire [1:0] _1590;
    wire [1:0] _1581 = 2'b01;
    wire [1:0] _1582;
    wire [1:0] _1583;
    wire _1580;
    wire [1:0] _1584;
    wire _1579;
    wire [1:0] _1585;
    wire _1578;
    wire [1:0] _1591;
    wire [1:0] _1592;
    wire [1:0] _1593;
    wire [1:0] _1594;
    wire [1:0] _1596;
    wire [1:0] _86;
    reg [1:0] _553;
    wire _1171;
    wire _1172;
    wire _1646;
    wire [2:0] _1168 = 3'b100;
    wire [2:0] _1167;
    wire _1644;
    wire _1647;
    wire _1642 = 1'b0;
    wire [4:0] _1088 = 5'b00001;
    wire [4:0] _1086 = 5'b00000;
    wire [4:0] _1085 = 5'b00000;
    wire [4:0] _1613 = 5'b00000;
    wire [4:0] _1603 = 5'b00000;
    wire _1604;
    wire _1605;
    wire [4:0] _1606;
    wire [4:0] _1601 = 5'b00001;
    wire [4:0] _1602;
    wire [4:0] _1599 = 5'b00000;
    wire _1600;
    wire [4:0] _1607;
    wire _1598;
    wire [4:0] _1608;
    wire _1597;
    wire [4:0] _1609;
    wire [4:0] _1610;
    wire [4:0] _1611;
    wire [4:0] _1612;
    wire [4:0] _1614;
    wire [4:0] _87;
    reg [4:0] _1087;
    wire _1089;
    wire _1090;
    wire _1091;
    wire [4:0] _1080 = 5'b00000;
    wire _1081;
    wire _1082;
    wire _1083;
    wire _1084;
    wire _1092;
    wire [4:0] _1073 = 5'b00001;
    wire [4:0] _1071 = 5'b00000;
    wire [4:0] _1070 = 5'b00000;
    wire [4:0] _1631 = 5'b00000;
    wire [4:0] _1621 = 5'b00000;
    wire _1622;
    wire _1623;
    wire [4:0] _1624;
    wire [4:0] _1619 = 5'b00001;
    wire [4:0] _1620;
    wire [4:0] _1617 = 5'b00000;
    wire _1618;
    wire [4:0] _1625;
    wire _510;
    wire _511;
    wire _1616;
    wire [4:0] _1626;
    wire _1615;
    wire [4:0] _1627;
    wire [4:0] _1628;
    wire [4:0] _1629;
    wire [4:0] _1630;
    wire [4:0] _1632;
    wire [4:0] _88;
    reg [4:0] _1072;
    wire _1074;
    wire _1075;
    wire _1076;
    wire [4:0] _1066 = 5'b00000;
    wire [4:0] _1064 = 5'b11111;
    wire [4:0] _1062 = 5'b00001;
    wire [4:0] _1063;
    wire [4:0] _1060 = 5'b00000;
    wire [4:0] _1059;
    wire _1061;
    wire [4:0] _1065;
    wire _1067;
    wire _1068;
    wire [2:0] _347 = 3'b110;
    wire _348;
    wire [2:0] _233 = 3'b001;
    wire _234;
    wire [2:0] _231 = 3'b000;
    wire [2:0] _230;
    wire _232;
    wire _235;
    wire _1058;
    wire _1069;
    wire _1077;
    wire _1078;
    wire _1079;
    wire _1093;
    wire _1641;
    wire _1643;
    wire [2:0] _1165 = 3'b101;
    wire _1640;
    wire _1648;
    wire [2:0] _585 = 3'b100;
    wire _1639;
    wire _1656;
    wire _1638;
    wire _1660;
    wire [2:0] _528 = 3'b000;
    wire _1637;
    wire _1664;
    wire _1635 = 1'b0;
    wire _1633 = 1'b1;
    wire _1634;
    wire _1636;
    wire _1665;
    wire _1666;
    wire _1667;
    wire _1669;
    wire _89;
    reg _132;
    wire _133;
    wire _315;
    wire _316;
    wire _317;
    wire _319;
    wire _321;
    wire _322;
    wire _309;
    wire _307;
    wire _308;
    wire _310;
    wire _311;
    wire _305;
    wire [2:0] _302 = 3'b011;
    wire _303;
    wire _304;
    wire _306;
    wire _312;
    wire _323;
    wire _335;
    wire [2:0] _299 = 3'b000;
    wire [2:0] _298;
    wire _300;
    wire [2:0] _295 = 3'b111;
    wire _296;
    wire _297;
    wire _301;
    wire [33:0] _463;
    wire _464;
    wire [1:0] _291 = 2'b00;
    wire [1:0] _290;
    wire _292;
    wire _293;
    wire _289;
    wire _294;
    wire _465;
    wire _467;
    wire _469;
    wire _470;
    wire vdd = 1'b1;
    wire _286 = 1'b0;
    wire _285 = 1'b0;
    wire _91;
    wire _93;
    wire _1689 = 1'b0;
    wire _1682;
    wire _1683;
    wire _1262;
    wire _1684;
    wire _1678;
    wire _1679;
    wire _1299;
    wire _1680;
    wire _1675;
    wire [2:0] _1673 = 3'b100;
    wire [2:0] _974;
    wire _1674;
    wire _1676;
    wire [2:0] _972 = 3'b111;
    wire _1672;
    wire _1677;
    wire [2:0] _508 = 3'b011;
    wire _1671;
    wire _1681;
    wire [2:0] _275 = 3'b010;
    wire _1670;
    wire _1685;
    wire _1686;
    wire _1687;
    wire _1688;
    wire _1690;
    wire _94;
    reg _287;
    wire _281;
    wire _280;
    wire [7:0] _96;
    wire _279;
    wire _282;
    wire _283;
    wire _277;
    wire _278;
    wire _284;
    wire _288;
    wire _471;
    wire [2:0] _615 = 3'b101;
    wire _616;
    wire [2:0] _613 = 3'b000;
    wire [2:0] _472;
    wire _614;
    wire _617;
    wire [2:0] _324 = 3'b010;
    wire _325;
    wire _326;
    wire _618;
    wire _619;
    wire _620;
    wire _623;
    wire _955;
    wire [2:0] _1028 = 3'b110;
    wire [2:0] _1027;
    wire _1029;
    wire _1025;
    wire [2:0] _1022 = 3'b100;
    wire _1023;
    wire _1024;
    wire _1026;
    wire _1030;
    wire [2:0] _1018 = 3'b110;
    wire [2:0] _1017;
    wire _1019;
    wire _1014;
    wire _1015;
    wire [2:0] _1011 = 3'b100;
    wire _1012;
    wire _1013;
    wire _1016;
    wire _1020;
    wire _1031;
    wire _1032;
    wire _1128;
    wire _1691;
    wire _1692;
    wire _1695;
    wire _1697;
    wire _97;
    reg _117;
    wire [15:0] _144;
    wire [2:0] _145;
    wire _1700;
    wire _1705;
    wire _1698 = 1'b0;
    wire _1699;
    wire _1706;
    wire _1707;
    wire _1708;
    wire _1710;
    wire _98;
    reg _127;
    wire _128;
    wire _129;
    wire _134;
    wire _258;
    wire [2:0] _1722;
    wire [2:0] _1725;
    wire [2:0] _1726;
    wire [2:0] _1728;
    wire [2:0] _99;
    reg [2:0] _137;
    wire _270;
    wire _271;
    wire [16:0] _1748;
    wire [16:0] _1749;
    wire _114;
    wire [16:0] _1751;
    wire [16:0] _100;
    reg [16:0] _207;
    wire _208;
    wire _254;
    wire [15:0] _102;
    wire _253;
    wire _255;
    wire _1047;
    wire _104;
    wire _112;
    wire _106;
    wire _113;
    wire _1048;
    wire _1050;
    wire _1052;
    wire _1054;
    wire _1056;
    wire _1125;

    /* logic */
    assign _122 = _117 ? _121 : _120;
    assign _124 = _114 ? _123 : _122;
    assign _2 = _124;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _120 <= _118;
        else
            _120 <= _2;
    end
    assign _259 = _117 ? vdd : _120;
    assign _260 = ~ _259;
    assign _261 = _258 & _260;
    assign _266 = _261 ? _265 : _264;
    assign _268 = _114 ? _267 : _266;
    assign _3 = _268;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _264 <= _262;
        else
            _264 <= _3;
    end
    assign _493 = _38 ? _492 : _274;
    assign _494 = _483 ? _274 : _493;
    assign _495 = _491 ? _494 : _274;
    assign _496 = _477 ? _495 : _274;
    assign _485 = _38 ? _484 : _274;
    assign _486 = _483 ? _274 : _485;
    assign _487 = _482 ? _486 : _274;
    assign _488 = _477 ? _487 : _274;
    assign _476 = _472 == _475;
    assign _489 = _476 ? _488 : _274;
    assign _474 = _472 == _473;
    assign _497 = _474 ? _496 : _489;
    assign _498 = _471 ? _497 : _274;
    assign _276 = _145 == _275;
    assign _499 = _276 ? _498 : _274;
    assign _500 = _258 ? _499 : _274;
    assign _501 = _271 ? _274 : _500;
    assign _502 = _255 ? _274 : _501;
    assign _504 = _114 ? _503 : _502;
    assign _5 = _504;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _274 <= _272;
        else
            _274 <= _5;
    end
    assign _515 = _513 ? _507 : _514;
    assign _516 = _353 ? _515 : _507;
    assign _517 = _348 ? _507 : _516;
    assign _518 = _511 ? _517 : _507;
    assign _509 = _145 == _508;
    assign _519 = _509 ? _518 : _507;
    assign _520 = _258 ? _519 : _507;
    assign _521 = _271 ? _507 : _520;
    assign _522 = _255 ? _507 : _521;
    assign _524 = _114 ? _523 : _522;
    assign _7 = _524;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _507 <= _505;
        else
            _507 <= _7;
    end
    assign _558 = _556 ? _557 : _527;
    assign _559 = _549 ? _558 : _527;
    assign _529 = _145 == _528;
    assign _560 = _529 ? _559 : _527;
    assign _561 = _258 ? _560 : _527;
    assign _562 = _271 ? _527 : _561;
    assign _563 = _255 ? _527 : _562;
    assign _565 = _114 ? _564 : _563;
    assign _9 = _565;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _527 <= _525;
        else
            _527 <= _9;
    end
    assign _574 = _144[2:2];
    assign _573 = _571 == _572;
    assign _575 = _573 ? _574 : _568;
    assign _570 = _145 == _569;
    assign _576 = _570 ? _575 : _568;
    assign _577 = _258 ? _576 : _568;
    assign _578 = _271 ? _568 : _577;
    assign _579 = _255 ? _568 : _578;
    assign _581 = _114 ? _580 : _579;
    assign _11 = _581;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _568 <= _566;
        else
            _568 <= _11;
    end
    assign _588 = _144[6:4];
    assign _590 = _588 == _589;
    assign _594 = _590 ? _593 : _584;
    assign _595 = _587 ? _584 : _594;
    assign _586 = _145 == _585;
    assign _596 = _586 ? _595 : _584;
    assign _597 = _258 ? _596 : _584;
    assign _598 = _271 ? _584 : _597;
    assign _599 = _255 ? _584 : _598;
    assign _600 = _114 ? _584 : _599;
    assign _13 = _600;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _584 <= _582;
        else
            _584 <= _13;
    end
    assign _611 = ~ _38;
    assign _607 = _144[6:4];
    assign _609 = _607 == _608;
    assign _604 = _144[9:9];
    assign _605 = ~ _604;
    assign _602 = _145 == _601;
    assign _603 = _258 & _602;
    assign _606 = _603 & _605;
    assign _610 = _606 & _609;
    assign _612 = _610 & _611;
    assign _628 = _612 | _627;
    assign _626 = ~ _38;
    assign _624 = ~ _483;
    assign _625 = _623 & _624;
    assign _627 = _625 & _626;
    assign _638 = _627 ? _637 : _593;
    assign _654 = ~ _78;
    assign _651 = ~ _239;
    assign _650 = _304 & _353;
    assign _652 = _650 & _651;
    assign _653 = _652 & _511;
    assign _655 = _653 & _654;
    assign _648 = ~ _78;
    assign _644 = _144[6:4];
    assign _646 = _644 == _645;
    assign _642 = _144[9:9];
    assign _640 = _145 == _639;
    assign _641 = _258 & _640;
    assign _643 = _641 & _642;
    assign _647 = _643 & _646;
    assign _649 = _647 & _648;
    assign _656 = _649 | _655;
    assign _710 = _670 ? _709 : _659;
    assign _707 = ~ _706;
    assign _682 = _670 ? _681 : _659;
    assign _680 = _230 == _679;
    assign _683 = _680 ? _682 : _659;
    assign _678 = _230 == _677;
    assign _708 = _678 ? _707 : _683;
    assign _676 = _230 == _675;
    assign _711 = _676 ? _710 : _708;
    assign _672 = _670 ? _671 : _659;
    assign _667 = _144[2:2];
    assign _668 = _666 ? _659 : _667;
    assign _665 = _571 == _664;
    assign _669 = _665 ? _668 : _659;
    assign _663 = _571 == _662;
    assign _673 = _663 ? _672 : _669;
    assign _661 = _145 == _569;
    assign _674 = _661 ? _673 : _659;
    assign _660 = _145 == _508;
    assign _712 = _660 ? _711 : _674;
    assign _713 = _258 ? _712 : _659;
    assign _714 = _271 ? _659 : _713;
    assign _715 = _255 ? _659 : _714;
    assign _717 = _114 ? _716 : _715;
    assign _18 = _717;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _659 <= _657;
        else
            _659 <= _18;
    end
    assign _739 = _670 ? _738 : _720;
    assign _736 = _670 ? _735 : _720;
    assign _734 = _230 == _679;
    assign _737 = _734 ? _736 : _720;
    assign _733 = _230 == _675;
    assign _740 = _733 ? _739 : _737;
    assign _730 = _670 ? _729 : _720;
    assign _726 = _144[3:3];
    assign _725 = _144[3:3];
    assign _666 = _144[4:4];
    assign _727 = _666 ? _726 : _725;
    assign _724 = _571 == _664;
    assign _728 = _724 ? _727 : _720;
    assign _723 = _571 == _662;
    assign _731 = _723 ? _730 : _728;
    assign _722 = _145 == _569;
    assign _732 = _722 ? _731 : _720;
    assign _721 = _145 == _508;
    assign _741 = _721 ? _740 : _732;
    assign _742 = _258 ? _741 : _720;
    assign _743 = _271 ? _720 : _742;
    assign _744 = _255 ? _720 : _743;
    assign _746 = _114 ? _745 : _744;
    assign _19 = _746;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _720 <= _718;
        else
            _720 <= _19;
    end
    assign _751 = { _720, _659 };
    assign _753 = _750 ? _752 : _751;
    assign _747 = ~ _113;
    assign _755 = _747 ? _754 : _753;
    assign _951 = _949[3:0];
    assign _952 = { _950, _951 };
    assign _774 = _356[0:0];
    assign _771 = _356[0:0];
    assign _770 = _230 == _769;
    assign _772 = _770 ? _771 : _758;
    assign _768 = _230 == _679;
    assign _773 = _768 ? _706 : _772;
    assign _767 = _230 == _766;
    assign _775 = _767 ? _774 : _773;
    assign _765 = _230 == _675;
    assign _776 = _765 ? _706 : _775;
    assign _762 = _144[2:2];
    assign _761 = _571 == _662;
    assign _763 = _761 ? _762 : _758;
    assign _760 = _145 == _569;
    assign _764 = _760 ? _763 : _758;
    assign _759 = _145 == _508;
    assign _777 = _759 ? _776 : _764;
    assign _778 = _258 ? _777 : _758;
    assign _779 = _271 ? _758 : _778;
    assign _780 = _255 ? _758 : _779;
    assign _782 = _114 ? _781 : _780;
    assign _21 = _782;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _758 <= _756;
        else
            _758 <= _21;
    end
    assign _814 = _356[1:1];
    assign _812 = _356[1:1];
    assign _811 = _230 == _769;
    assign _813 = _811 ? _812 : _805;
    assign _810 = _230 == _766;
    assign _815 = _810 ? _814 : _813;
    assign _807 = _144[3:3];
    assign _806 = _571 == _662;
    assign _808 = _806 ? _807 : _805;
    assign _803 = _798[2:2];
    assign _801 = _798[1:1];
    assign _799 = _798[0:0];
    assign _797 = _791 == _796;
    assign _800 = _797 ? _799 : _785;
    assign _795 = _791 == _794;
    assign _802 = _795 ? _801 : _800;
    assign _793 = _791 == _792;
    assign _804 = _793 ? _803 : _802;
    assign _805 = _790 ? _804 : _785;
    assign _787 = _145 == _569;
    assign _809 = _787 ? _808 : _805;
    assign _786 = _145 == _508;
    assign _816 = _786 ? _815 : _809;
    assign _817 = _258 ? _816 : _785;
    assign _818 = _271 ? _785 : _817;
    assign _819 = _255 ? _785 : _818;
    assign _821 = _114 ? _820 : _819;
    assign _22 = _821;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _785 <= _783;
        else
            _785 <= _22;
    end
    assign _842 = _356[2:2];
    assign _840 = _356[2:2];
    assign _839 = _230 == _769;
    assign _841 = _839 ? _840 : _833;
    assign _838 = _230 == _766;
    assign _843 = _838 ? _842 : _841;
    assign _835 = _144[4:4];
    assign _834 = _571 == _662;
    assign _836 = _834 ? _835 : _833;
    assign _831 = _798[2:2];
    assign _829 = _798[1:1];
    assign _828 = _791 == _796;
    assign _830 = _828 ? _829 : _824;
    assign _827 = _791 == _794;
    assign _832 = _827 ? _831 : _830;
    assign _833 = _790 ? _832 : _824;
    assign _826 = _145 == _569;
    assign _837 = _826 ? _836 : _833;
    assign _825 = _145 == _508;
    assign _844 = _825 ? _843 : _837;
    assign _845 = _258 ? _844 : _824;
    assign _846 = _271 ? _824 : _845;
    assign _847 = _255 ? _824 : _846;
    assign _849 = _114 ? _848 : _847;
    assign _23 = _849;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _824 <= _822;
        else
            _824 <= _23;
    end
    assign _867 = _356[3:3];
    assign _865 = _356[3:3];
    assign _864 = _230 == _769;
    assign _866 = _864 ? _865 : _858;
    assign _863 = _230 == _766;
    assign _868 = _863 ? _867 : _866;
    assign _860 = _144[5:5];
    assign _859 = _571 == _662;
    assign _861 = _859 ? _860 : _858;
    assign _856 = _798[2:2];
    assign _855 = _791 == _796;
    assign _857 = _855 ? _856 : _852;
    assign _789 = _145 == _788;
    assign _790 = ~ _789;
    assign _858 = _790 ? _857 : _852;
    assign _854 = _145 == _569;
    assign _862 = _854 ? _861 : _858;
    assign _853 = _145 == _508;
    assign _869 = _853 ? _868 : _862;
    assign _870 = _258 ? _869 : _852;
    assign _871 = _271 ? _852 : _870;
    assign _872 = _255 ? _852 : _871;
    assign _874 = _114 ? _873 : _872;
    assign _24 = _874;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _852 <= _850;
        else
            _852 <= _24;
    end
    assign _905 = _670 ? _706 : _877;
    assign _903 = _356[4:4];
    assign _901 = _670 ? _706 : _877;
    assign _899 = _356[4:4];
    assign _898 = _230 == _769;
    assign _900 = _898 ? _899 : _877;
    assign _897 = _230 == _679;
    assign _902 = _897 ? _901 : _900;
    assign _896 = _230 == _766;
    assign _904 = _896 ? _903 : _902;
    assign _895 = _230 == _675;
    assign _906 = _895 ? _905 : _904;
    assign _889 = _144[2:2];
    assign _891 = _888 ? _890 : _889;
    assign _885 = _144[6:6];
    assign _892 = _670 ? _891 : _885;
    assign _883 = _144[2:2];
    assign _882 = _571 == _881;
    assign _884 = _882 ? _883 : _877;
    assign _880 = _571 == _662;
    assign _893 = _880 ? _892 : _884;
    assign _879 = _145 == _569;
    assign _894 = _879 ? _893 : _877;
    assign _878 = _145 == _508;
    assign _907 = _878 ? _906 : _894;
    assign _908 = _258 ? _907 : _877;
    assign _909 = _271 ? _877 : _908;
    assign _910 = _255 ? _877 : _909;
    assign _912 = _114 ? _911 : _910;
    assign _25 = _912;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _877 <= _875;
        else
            _877 <= _25;
    end
    assign _940 = ~ _706;
    assign _941 = _670 ? _940 : _915;
    assign _938 = _356[5:5];
    assign _684 = _144[0:0];
    assign _706 = _684 ? _705 : _422;
    assign _935 = ~ _706;
    assign _936 = _670 ? _935 : _915;
    assign _933 = _356[5:5];
    assign _932 = _230 == _769;
    assign _934 = _932 ? _933 : _915;
    assign _931 = _230 == _679;
    assign _937 = _931 ? _936 : _934;
    assign _930 = _230 == _766;
    assign _939 = _930 ? _938 : _937;
    assign _929 = _230 == _675;
    assign _942 = _929 ? _941 : _939;
    assign _922 = _144[2:2];
    assign _923 = ~ _922;
    assign _886 = _144[6:2];
    assign _888 = _886 == _887;
    assign _925 = _888 ? _924 : _923;
    assign _926 = _670 ? _925 : _915;
    assign _920 = _144[3:3];
    assign _919 = _571 == _881;
    assign _921 = _919 ? _920 : _915;
    assign _918 = _571 == _662;
    assign _927 = _918 ? _926 : _921;
    assign _917 = _145 == _569;
    assign _928 = _917 ? _927 : _915;
    assign _916 = _145 == _508;
    assign _943 = _916 ? _942 : _928;
    assign _944 = _258 ? _943 : _915;
    assign _945 = _271 ? _915 : _944;
    assign _946 = _255 ? _915 : _945;
    assign _948 = _114 ? _947 : _946;
    assign _26 = _948;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _915 <= _913;
        else
            _915 <= _26;
    end
    assign _949 = { _915, _877, _852, _824, _785, _758 };
    assign _749 = _102[10:10];
    assign _670 = _102[9:9];
    assign _748 = _113 & _670;
    assign _750 = _748 & _749;
    assign _953 = _750 ? _952 : _949;
    assign _956 = _955 ? _637 : _593;
    assign _957 = { _954, _956 };
    assign _997 = _963 + _996;
    assign _998 = _483 ? _997 : _969;
    assign _999 = _491 ? _998 : _969;
    assign _1000 = _477 ? _999 : _969;
    assign _991 = _963 + _990;
    assign _992 = _483 ? _991 : _969;
    assign _993 = _482 ? _992 : _969;
    assign _994 = _477 ? _993 : _969;
    assign _989 = _472 == _475;
    assign _995 = _989 ? _994 : _969;
    assign _988 = _472 == _473;
    assign _1001 = _988 ? _1000 : _995;
    assign _1002 = _471 ? _1001 : _969;
    assign _984 = _963 + _983;
    assign _985 = _982 ? _984 : _969;
    assign _986 = _587 ? _969 : _985;
    assign _977 = _144[6:0];
    assign _976 = _974 == _975;
    assign _978 = _976 ? _977 : _969;
    assign _973 = _145 == _972;
    assign _979 = _973 ? _978 : _969;
    assign _971 = _145 == _585;
    assign _987 = _971 ? _986 : _979;
    assign _970 = _145 == _275;
    assign _1003 = _970 ? _1002 : _987;
    assign _968 = _963 + _967;
    assign _965 = _963 + _964;
    assign _966 = _960 ? _965 : _963;
    assign _969 = _127 ? _968 : _966;
    assign _1004 = _258 ? _1003 : _969;
    assign _1005 = _271 ? _969 : _1004;
    assign _1006 = _255 ? _969 : _1005;
    assign _1008 = _114 ? _1007 : _1006;
    assign _29 = _1008;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _963 <= _961;
        else
            _963 <= _29;
    end
    assign _1010 = { _1009, _963 };
    assign _1021 = _1020 | _955;
    assign _1119 = _230 == _1118;
    assign _1120 = _304 & _1119;
    assign _1114 = _553 == _1113;
    assign _1115 = ~ _1114;
    assign _1109 = _144[9:7];
    assign _1111 = _1109 == _1110;
    assign _1107 = _145 == _1106;
    assign _1108 = _258 & _1107;
    assign _1112 = _1108 & _1111;
    assign _1116 = _1112 & _1115;
    assign _1102 = _553 == _1101;
    assign _1100 = _144[12:12];
    assign _1103 = _1100 & _1102;
    assign _1104 = ~ _1103;
    assign _1097 = _145 == _1096;
    assign _1098 = _258 & _1097;
    assign _1099 = _1098 & _549;
    assign _1105 = _1099 & _1104;
    assign _1117 = _1105 | _1116;
    assign _1121 = _1117 | _1120;
    assign _1122 = ~ _1121;
    assign _1094 = ~ _1093;
    assign _1095 = _258 & _1094;
    assign _1123 = _1095 & _1122;
    assign _1057 = ~ _133;
    assign _1124 = _1057 | _1123;
    assign _1055 = ~ _955;
    assign _1053 = ~ _1030;
    assign _1051 = ~ _1020;
    assign _1049 = ~ _127;
    assign _1743 = _974 == _1742;
    assign _1745 = _1743 ? _1744 : _1740;
    assign _1741 = _145 == _972;
    assign _1746 = _1741 ? _1745 : _1740;
    assign _35 = clkdiv_inc;
    assign _1737 = { gnd, _35 };
    assign _1735 = _207[15:0];
    assign _1736 = { gnd, _1735 };
    assign _1738 = _1736 + _1737;
    assign _1129 = _114 ? _67 : _67;
    assign _36 = _1129;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _1732 <= _1730;
        else
            _1732 <= _36;
    end
    assign _1733 = _67 ^ _1732;
    assign _1729 = _102[5:5];
    assign _1734 = _1729 & _1733;
    assign _1740 = _1734 ? _1739 : _1738;
    assign _1747 = _258 ? _1746 : _1740;
    assign _1724 = _137 - _1723;
    assign _1716 = _798[0:0];
    assign _1717 = { _1715, _1716 };
    assign _1713 = _798[1:0];
    assign _1714 = { gnd, _1713 };
    assign _798 = _144[12:10];
    assign _791 = _102[1:0];
    always @* begin
        case (_791)
        0: _1719 <= _798;
        1: _1719 <= _1714;
        2: _1719 <= _1717;
        default: _1719 <= _1718;
        endcase
    end
    assign _1712 = _145 == _1711;
    assign _1721 = _1712 ? _1720 : _1719;
    assign _250 = ~ _249;
    assign _245 = _243 == _244;
    assign _228 = _145 == _227;
    assign _229 = _133 & _228;
    assign _236 = _229 & _235;
    assign _238 = _236 & _237;
    assign _240 = _238 & _239;
    assign _246 = _240 & _245;
    assign _251 = _246 & _250;
    assign _38 = rx_fifo_full;
    assign _223 = _144[9:9];
    assign _224 = _223 ? _78 : _38;
    assign _219 = _144[6:4];
    assign _221 = _219 == _220;
    assign _217 = _144[8:8];
    assign _215 = _145 == _214;
    assign _216 = _133 & _215;
    assign _218 = _216 & _217;
    assign _222 = _218 & _221;
    assign _225 = _222 & _224;
    assign _209 = _55 == _160;
    assign _201 = _193[7:7];
    assign _200 = _193[6:6];
    assign _199 = _193[5:5];
    assign _198 = _193[4:4];
    assign _197 = _193[3:3];
    assign _196 = _193[2:2];
    assign _195 = _193[1:1];
    assign _1131 = ~ _165;
    assign _1132 = _69 & _1131;
    assign _1133 = _193 | _1132;
    assign _1134 = _255 ? _1133 : _1130;
    assign _1136 = _114 ? _1135 : _1134;
    assign _39 = _1136;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _193 <= _191;
        else
            _193 <= _39;
    end
    assign _194 = _193[0:0];
    always @* begin
        case (_150)
        0: _202 <= _194;
        1: _202 <= _195;
        2: _202 <= _196;
        3: _202 <= _197;
        4: _202 <= _198;
        5: _202 <= _199;
        6: _202 <= _200;
        default: _202 <= _201;
        endcase
    end
    assign _189 = ~ _174;
    assign _190 = _159 & _189;
    assign _203 = _190 | _202;
    assign _186 = _178[7:7];
    assign _185 = _178[6:6];
    assign _184 = _178[5:5];
    assign _183 = _178[4:4];
    assign _182 = _178[3:3];
    assign _181 = _178[2:2];
    assign _180 = _178[1:1];
    assign _1138 = ~ _69;
    assign _1139 = _1138 & _165;
    assign _1140 = _178 | _1139;
    assign _1141 = _255 ? _1140 : _1137;
    assign _1143 = _114 ? _1142 : _1141;
    assign _40 = _1143;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _178 <= _176;
        else
            _178 <= _40;
    end
    assign _179 = _178[0:0];
    always @* begin
        case (_150)
        0: _187 <= _179;
        1: _187 <= _180;
        2: _187 <= _181;
        3: _187 <= _182;
        4: _187 <= _183;
        5: _187 <= _184;
        6: _187 <= _185;
        default: _187 <= _186;
        endcase
    end
    assign _173 = _165[7:7];
    assign _172 = _165[6:6];
    assign _171 = _165[5:5];
    assign _170 = _165[4:4];
    assign _169 = _165[3:3];
    assign _168 = _165[2:2];
    assign _167 = _165[1:1];
    assign _1144 = _114 ? _69 : _69;
    assign _41 = _1144;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _165 <= _163;
        else
            _165 <= _41;
    end
    assign _166 = _165[0:0];
    always @* begin
        case (_150)
        0: _174 <= _166;
        1: _174 <= _167;
        2: _174 <= _168;
        3: _174 <= _169;
        4: _174 <= _170;
        5: _174 <= _171;
        6: _174 <= _172;
        default: _174 <= _173;
        endcase
    end
    assign _162 = ~ _159;
    assign _175 = _162 & _174;
    assign _188 = _175 | _187;
    assign _204 = _160 ? _203 : _188;
    assign _160 = _144[9:9];
    assign _150 = _144[6:4];
    always @* begin
        case (_150)
        0: _159 <= _151;
        1: _159 <= _152;
        2: _159 <= _153;
        3: _159 <= _154;
        4: _159 <= _155;
        5: _159 <= _156;
        6: _159 <= _157;
        default: _159 <= _158;
        endcase
    end
    assign _161 = _159 == _160;
    assign _149 = _144[8:7];
    always @* begin
        case (_149)
        0: _210 <= _161;
        1: _210 <= _204;
        2: _210 <= _208;
        default: _210 <= _209;
        endcase
    end
    assign _211 = ~ _210;
    assign _147 = _145 == _146;
    assign _148 = _133 & _147;
    assign _212 = _148 & _211;
    assign _139 = _137 == _138;
    assign _140 = ~ _139;
    assign _213 = _140 | _212;
    assign _226 = _213 | _225;
    assign _252 = _226 | _251;
    assign _256 = _252 | _255;
    assign _257 = ~ _256;
    assign _1701 = _1411 == _1651;
    assign _1703 = _1701 ? _1702 : _1699;
    assign _1704 = _587 ? _1703 : _1699;
    assign _1145 = _117 ? _82 : _143;
    assign _1147 = _114 ? _1146 : _1145;
    assign _42 = _1147;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _143 <= _141;
        else
            _143 <= _42;
    end
    assign _1214 = _144[8:0];
    assign _1210 = _144[8:0];
    assign _1212 = _1210 < _1211;
    assign _1213 = ~ _1212;
    assign _1216 = _1213 ? _1215 : _1214;
    assign _1217 = _556 ? _1191 : _1216;
    assign _1218 = _549 ? _1217 : _1191;
    assign _1205 = { gnd, _356 };
    assign _1202 = _356 < _1201;
    assign _1203 = ~ _1202;
    assign _1207 = _1203 ? _1206 : _1205;
    assign _1200 = _230 == _1199;
    assign _1208 = _1200 ? _1207 : _1191;
    assign _1176 = _1152 ? _111 : _1155;
    assign _1177 = _556 ? _1155 : _1176;
    assign _1178 = _549 ? _1177 : _1155;
    assign _1156 = _1152 ? _1155 : _1150;
    assign _1157 = _556 ? _1150 : _1156;
    assign _1158 = _549 ? _1157 : _1150;
    assign _1151 = _145 == _528;
    assign _1159 = _1151 ? _1158 : _1150;
    assign _1160 = _258 ? _1159 : _1150;
    assign _1161 = _271 ? _1150 : _1160;
    assign _1162 = _255 ? _1150 : _1161;
    assign _1163 = _114 ? _1150 : _1162;
    assign _43 = _1163;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _1150 <= _1148;
        else
            _1150 <= _43;
    end
    assign _1173 = _1172 ? _1150 : _1155;
    assign _1169 = _1167 == _1168;
    assign _1174 = _1169 ? _1173 : _1155;
    assign _1166 = _145 == _1165;
    assign _1175 = _1166 ? _1174 : _1155;
    assign _1164 = _145 == _528;
    assign _1179 = _1164 ? _1178 : _1175;
    assign _1180 = _258 ? _1179 : _1155;
    assign _1181 = _271 ? _1155 : _1180;
    assign _1182 = _255 ? _1155 : _1181;
    assign _1183 = _114 ? _1155 : _1182;
    assign _44 = _1183;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _1155 <= _1153;
        else
            _1155 <= _44;
    end
    assign _1196 = _1172 ? _1155 : _1191;
    assign _1195 = _1167 == _1168;
    assign _1197 = _1195 ? _1196 : _1191;
    assign _1194 = _145 == _1165;
    assign _1198 = _1194 ? _1197 : _1191;
    assign _1193 = _145 == _508;
    assign _1209 = _1193 ? _1208 : _1198;
    assign _1192 = _145 == _528;
    assign _1219 = _1192 ? _1218 : _1209;
    assign _1188 = _111 + _1187;
    assign _1185 = _111 < _1184;
    assign _1186 = ~ _1185;
    assign _1190 = _1186 ? _1189 : _1188;
    assign _1191 = _1125 ? _1190 : _111;
    assign _1220 = _258 ? _1219 : _1191;
    assign _1221 = _271 ? _1191 : _1220;
    assign _1222 = _255 ? _1191 : _1221;
    assign _1224 = _114 ? _1223 : _1222;
    assign _45 = _1224;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _111 <= _108;
        else
            _111 <= _45;
    end
    assign _1694 = _111 < _1693;
    assign _483 = _63[7:7];
    assign _1249 = _480 + _1248;
    assign _491 = _480 == _490;
    assign _1251 = _491 ? _1250 : _1249;
    assign _1252 = _477 ? _1251 : _480;
    assign _1243 = _480 + _1242;
    assign _482 = _480 == _481;
    assign _1245 = _482 ? _1244 : _1243;
    assign _1246 = _477 ? _1245 : _480;
    assign _1241 = _472 == _475;
    assign _1247 = _1241 ? _1246 : _480;
    assign _1240 = _472 == _473;
    assign _1253 = _1240 ? _1252 : _1247;
    assign _1254 = _471 ? _1253 : _480;
    assign _1233 = _144[6:4];
    assign _1235 = _1233 == _1234;
    assign _1237 = _1235 ? _1236 : _480;
    assign _1238 = _587 ? _480 : _1237;
    assign _1229 = _1167 == _1228;
    assign _1231 = _1229 ? _1230 : _480;
    assign _1227 = _145 == _1165;
    assign _1232 = _1227 ? _1231 : _480;
    assign _1226 = _145 == _585;
    assign _1239 = _1226 ? _1238 : _1232;
    assign _1225 = _145 == _275;
    assign _1255 = _1225 ? _1254 : _1239;
    assign _1256 = _258 ? _1255 : _480;
    assign _1257 = _271 ? _480 : _1256;
    assign _1258 = _255 ? _480 : _1257;
    assign _1260 = _114 ? _1259 : _1258;
    assign _46 = _1260;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _480 <= _478;
        else
            _480 <= _46;
    end
    assign _622 = _480 == _621;
    assign _477 = _63[6:6];
    assign _468 = ~ _282;
    assign _466 = _144[0:0];
    assign _48 = crc_seed;
    assign _50 = crc_poly;
    assign _461 = _96[6:4];
    assign _457 = _144[9:7];
    assign _459 = _457 == _458;
    assign _460 = _297 & _459;
    assign _456 = _326 ? _455 : _422;
    assign _343 = ~ _282;
    assign _341 = _144[0:0];
    assign _342 = _326 & _341;
    assign _344 = _342 & _343;
    assign _345 = _344 & _294;
    assign _338 = ~ _282;
    assign _336 = _144[0:0];
    assign _337 = _304 & _336;
    assign _339 = _337 & _338;
    assign _340 = _339 & _294;
    assign _346 = _340 | _345;
    assign _331 = _144[0:0];
    assign _330 = _294 & _51;
    assign _332 = _330 & _331;
    assign _333 = ~ _332;
    assign _327 = _144[1:1];
    assign _328 = _326 & _327;
    assign _329 = _328 & _288;
    assign _334 = _329 & _333;
    assign _320 = ~ _282;
    assign _318 = _144[0:0];
    assign _51 = _464;
    assign _314 = _145 == _313;
    assign _1662 = _556 ? _1643 : _1661;
    assign _1663 = _549 ? _1662 : _1643;
    assign _1657 = _230 == _1199;
    assign _1659 = _1657 ? _1658 : _1643;
    assign _1652 = _1411 == _1651;
    assign _1654 = _1652 ? _1653 : _1643;
    assign _980 = _144[6:4];
    assign _982 = _980 == _981;
    assign _1650 = _982 ? _1649 : _1643;
    assign _1655 = _587 ? _1654 : _1650;
    assign _1587 = _553 + _1586;
    assign _1152 = _144[12:12];
    assign _1588 = _1152 ? _1587 : _553;
    assign _555 = _553 == _554;
    assign _550 = _144[12:12];
    assign _556 = _550 & _555;
    assign _1589 = _556 ? _553 : _1588;
    assign _53 = bus_collision;
    assign _55 = se0_detect;
    assign _158 = _69[7:7];
    assign _157 = _69[6:6];
    assign _156 = _69[5:5];
    assign _155 = _69[4:4];
    assign _154 = _69[3:3];
    assign _153 = _69[2:2];
    assign _152 = _69[1:1];
    assign _151 = _69[0:0];
    assign _547 = _102[8:6];
    always @* begin
        case (_547)
        0: _548 <= _151;
        1: _548 <= _152;
        2: _548 <= _153;
        3: _548 <= _154;
        4: _548 <= _155;
        5: _548 <= _156;
        6: _548 <= _157;
        default: _548 <= _158;
        endcase
    end
    assign _545 = _541 == _544;
    assign _546 = ~ _545;
    assign _543 = _541 == _542;
    assign _537 = _533 == _536;
    assign _538 = ~ _537;
    assign _1571 = _533 - _1570;
    assign _1567 = _533 == _1566;
    assign _1568 = ~ _1567;
    assign _1565 = _530 == _1564;
    assign _1569 = _1565 & _1568;
    assign _1572 = _1569 ? _1571 : _533;
    assign _1561 = _230 == _1560;
    assign _1562 = _1561 ? _356 : _533;
    assign _1335 = _1320[7:7];
    assign _1334 = _1320[6:6];
    assign _1333 = _1320[5:5];
    assign _1332 = _1320[4:4];
    assign _1331 = _1320[3:3];
    assign _1330 = _1320[2:2];
    assign _1329 = _1320[1:1];
    assign _1328 = _1320[0:0];
    assign _1336 = { _1328, _1329, _1330, _1331, _1332, _1333, _1334, _1335 };
    assign _1327 = _1320 - _1326;
    assign _1325 = _1320 + _1324;
    assign _1323 = _533 & _1320;
    assign _1322 = _533 ^ _1320;
    assign _1321 = ~ _1320;
    assign _1318 = _1273[7:0];
    assign _1360 = _1273[7:0];
    assign _57 = rx_hist_pair;
    assign _1357 = _593[5:0];
    assign _1358 = { _1357, _57 };
    assign _635 = _593[7:1];
    assign _636 = { _633, _635 };
    assign _632 = _69[6:6];
    assign _449 = { _426, _448 };
    always @* begin
        case (_449)
        0: _450 <= _434;
        1: _450 <= _435;
        2: _450 <= _436;
        3: _450 <= _437;
        4: _450 <= _438;
        5: _450 <= _439;
        6: _450 <= _440;
        default: _450 <= _441;
        endcase
    end
    assign _451 = _67 == _450;
    assign _1264 = _1263 ? _67 : _446;
    assign _1265 = _282 ? _1264 : _446;
    assign _1266 = _1262 ? _1265 : _446;
    assign _1261 = _145 == _275;
    assign _1267 = _1261 ? _1266 : _446;
    assign _1268 = _258 ? _1267 : _446;
    assign _1269 = _271 ? _446 : _1268;
    assign _1270 = _255 ? _446 : _1269;
    assign _1272 = _114 ? _1271 : _1270;
    assign _58 = _1272;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _446 <= _444;
        else
            _446 <= _58;
    end
    assign _447 = _446 == _442;
    assign _452 = _447 & _451;
    assign _441 = _60[7:7];
    assign _440 = _60[6:6];
    assign _439 = _60[5:5];
    assign _438 = _60[4:4];
    assign _437 = _60[3:3];
    assign _436 = _60[2:2];
    assign _435 = _60[1:1];
    assign _434 = _60[0:0];
    assign _433 = { _426, _432 };
    always @* begin
        case (_433)
        0: _442 <= _434;
        1: _442 <= _435;
        2: _442 <= _436;
        3: _442 <= _437;
        4: _442 <= _438;
        5: _442 <= _439;
        6: _442 <= _440;
        default: _442 <= _441;
        endcase
    end
    assign _443 = _67 == _442;
    assign _453 = _282 ? _452 : _443;
    assign _429 = ~ _287;
    assign _430 = _67 ^ _429;
    assign _1263 = ~ _287;
    assign _1304 = _1263 ? _426 : _67;
    assign _1305 = _282 ? _1304 : _67;
    assign _1306 = _1262 ? _1305 : _426;
    assign _1300 = _287 ? _705 : _426;
    assign _703 = _60[7:7];
    assign _702 = _60[6:6];
    assign _701 = _60[5:5];
    assign _700 = _60[4:4];
    assign _699 = _60[3:3];
    assign _698 = _60[2:2];
    assign _697 = _60[1:1];
    assign _60 = lut_cfg;
    assign _696 = _60[0:0];
    assign _695 = { _426, _689, _287 };
    always @* begin
        case (_695)
        0: _704 <= _696;
        1: _704 <= _697;
        2: _704 <= _698;
        3: _704 <= _699;
        4: _704 <= _700;
        5: _704 <= _701;
        6: _704 <= _702;
        default: _704 <= _703;
        endcase
    end
    assign _692 = ~ _287;
    assign _693 = _422 ^ _692;
    assign _690 = ~ _426;
    assign _688 = _463[33:33];
    assign _419 = _61[31:31];
    assign _418 = _61[30:30];
    assign _417 = _61[29:29];
    assign _416 = _61[28:28];
    assign _415 = _61[27:27];
    assign _414 = _61[26:26];
    assign _413 = _61[25:25];
    assign _412 = _61[24:24];
    assign _411 = _61[23:23];
    assign _410 = _61[22:22];
    assign _409 = _61[21:21];
    assign _408 = _61[20:20];
    assign _407 = _61[19:19];
    assign _406 = _61[18:18];
    assign _405 = _61[17:17];
    assign _404 = _61[16:16];
    assign _403 = _61[15:15];
    assign _402 = _61[14:14];
    assign _401 = _61[13:13];
    assign _400 = _61[12:12];
    assign _399 = _61[11:11];
    assign _398 = _61[10:10];
    assign _397 = _61[9:9];
    assign _396 = _61[8:8];
    assign _395 = _61[7:7];
    assign _394 = _61[6:6];
    assign _393 = _61[5:5];
    assign _392 = _61[4:4];
    assign _391 = _61[3:3];
    assign _390 = _61[2:2];
    assign _389 = _61[1:1];
    assign _61 = _1273;
    assign _388 = _61[0:0];
    assign _376 = _102[12:11];
    always @* begin
        case (_376)
        0: _381 <= _377;
        1: _381 <= _378;
        2: _381 <= _379;
        default: _381 <= _380;
        endcase
    end
    assign _373 = _372 < _369;
    assign _375 = _373 ? _374 : _369;
    assign _63 = crc_width_ext;
    assign _369 = _63[5:0];
    assign _371 = _369 == _370;
    assign _382 = _371 ? _381 : _375;
    assign _384 = _382 - _383;
    assign _385 = _384[4:0];
    assign _386 = _385 - _368;
    assign _1282 = _368 + _1281;
    assign _1283 = _348 ? _1282 : _368;
    assign _1284 = _511 ? _1283 : _368;
    assign _1277 = _974 == _1276;
    assign _1279 = _1277 ? _1278 : _368;
    assign _1275 = _145 == _972;
    assign _1280 = _1275 ? _1279 : _368;
    assign _1274 = _145 == _508;
    assign _1285 = _1274 ? _1284 : _1280;
    assign _1286 = _258 ? _1285 : _368;
    assign _1287 = _271 ? _368 : _1286;
    assign _1288 = _255 ? _368 : _1287;
    assign _1290 = _114 ? _1289 : _1288;
    assign _64 = _1290;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _368 <= _366;
        else
            _368 <= _64;
    end
    assign _365 = _96[7:7];
    assign _387 = _365 ? _386 : _368;
    always @* begin
        case (_387)
        0: _420 <= _388;
        1: _420 <= _389;
        2: _420 <= _390;
        3: _420 <= _391;
        4: _420 <= _392;
        5: _420 <= _393;
        6: _420 <= _394;
        7: _420 <= _395;
        8: _420 <= _396;
        9: _420 <= _397;
        10: _420 <= _398;
        11: _420 <= _399;
        12: _420 <= _400;
        13: _420 <= _401;
        14: _420 <= _402;
        15: _420 <= _403;
        16: _420 <= _404;
        17: _420 <= _405;
        18: _420 <= _406;
        19: _420 <= _407;
        20: _420 <= _408;
        21: _420 <= _409;
        22: _420 <= _410;
        23: _420 <= _411;
        24: _420 <= _412;
        25: _420 <= _413;
        26: _420 <= _414;
        27: _420 <= _415;
        28: _420 <= _416;
        29: _420 <= _417;
        30: _420 <= _418;
        default: _420 <= _419;
        endcase
    end
    assign _421 = ~ _420;
    assign _363 = _361[0:0];
    assign _361 = _353 ? _360 : _356;
    assign _362 = _361[7:7];
    assign _364 = _349 ? _363 : _362;
    assign _422 = _348 ? _421 : _364;
    assign _686 = ~ _282;
    assign _685 = _294 & _464;
    assign _687 = _685 & _686;
    assign _689 = _687 ? _688 : _422;
    assign _691 = _689 ? _426 : _690;
    assign _694 = _280 ? _693 : _691;
    assign _705 = _279 ? _704 : _694;
    assign _1301 = _282 ? _1300 : _705;
    assign _1302 = _1299 ? _1301 : _426;
    assign _1296 = _144[0:0];
    assign _1295 = _974 == _1294;
    assign _1297 = _1295 ? _1296 : _426;
    assign _1293 = _145 == _972;
    assign _1298 = _1293 ? _1297 : _426;
    assign _1292 = _145 == _508;
    assign _1303 = _1292 ? _1302 : _1298;
    assign _1291 = _145 == _275;
    assign _1307 = _1291 ? _1306 : _1303;
    assign _1308 = _258 ? _1307 : _426;
    assign _1309 = _271 ? _426 : _1308;
    assign _1310 = _255 ? _426 : _1309;
    assign _1312 = _114 ? _1311 : _1310;
    assign _65 = _1312;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _426 <= _424;
        else
            _426 <= _65;
    end
    assign _427 = _67 ^ _426;
    assign _428 = ~ _427;
    assign _431 = _282 ? _430 : _428;
    assign _454 = _279 ? _453 : _431;
    assign _67 = rx_pin_in;
    assign _423 = _144[0:0];
    assign _455 = _423 ? _454 : _67;
    assign _631 = _472 == _630;
    assign _633 = _631 ? _632 : _455;
    assign _629 = _593[6:0];
    assign _634 = { _629, _633 };
    assign _637 = _349 ? _636 : _634;
    assign _69 = pins_in;
    assign _1353 = _472 == _1352;
    assign _1354 = _1353 ? _69 : _593;
    assign _1351 = _472 == _1350;
    assign _1355 = _1351 ? _69 : _1354;
    assign _1349 = _472 == _475;
    assign _1356 = _1349 ? _637 : _1355;
    assign _1348 = _472 == _1347;
    assign _1359 = _1348 ? _1358 : _1356;
    assign _1346 = _472 == _1345;
    assign _1361 = _1346 ? _1360 : _1359;
    assign _1344 = _472 == _1343;
    assign _1362 = _1344 ? _541 : _1361;
    assign _1342 = _472 == _1341;
    assign _1363 = _1342 ? _533 : _1362;
    assign _1340 = _472 == _473;
    assign _1364 = _1340 ? _637 : _1363;
    assign _1365 = _471 ? _1364 : _593;
    assign _1315 = _1167 == _1228;
    assign _1338 = _1315 ? _1337 : _593;
    assign _1314 = _145 == _1165;
    assign _1339 = _1314 ? _1338 : _593;
    assign _1313 = _145 == _275;
    assign _1366 = _1313 ? _1365 : _1339;
    assign _1367 = _258 ? _1366 : _593;
    assign _1368 = _271 ? _593 : _1367;
    assign _1369 = _255 ? _593 : _1368;
    assign _1370 = _114 ? _593 : _1369;
    assign _70 = _1370;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _593 <= _591;
        else
            _593 <= _70;
    end
    assign _1538 = _541 - _1537;
    assign _1534 = _541 == _1533;
    assign _1535 = ~ _1534;
    assign _1532 = _530 == _1531;
    assign _1536 = _1532 & _1535;
    assign _1539 = _1536 ? _1538 : _541;
    assign _1500 = _360[7:1];
    assign _1501 = { gnd, _1500 };
    assign _1371 = _82[7:0];
    assign _1372 = _960 ? _1371 : _359;
    assign _1374 = _114 ? _1373 : _1372;
    assign _71 = _1374;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _359 <= _357;
        else
            _359 <= _71;
    end
    assign _360 = _239 ? _359 : _76;
    assign _1498 = _360[6:0];
    assign _1499 = { _1498, gnd };
    assign _1502 = _349 ? _1501 : _1499;
    assign _1503 = _513 ? _1502 : _1497;
    assign _1494 = _356[7:1];
    assign _1495 = { gnd, _1494 };
    assign _1492 = _356[6:0];
    assign _1493 = { _1492, gnd };
    assign _349 = _102[2:2];
    assign _1496 = _349 ? _1495 : _1493;
    assign _1390 = _239 ? _1389 : _1382;
    assign _1391 = _513 ? _1390 : _1382;
    assign _1392 = _353 ? _1391 : _1382;
    assign _1393 = _348 ? _1382 : _1392;
    assign _1394 = _511 ? _1393 : _1382;
    assign _1385 = _974 == _975;
    assign _1387 = _1385 ? _1386 : _1382;
    assign _1384 = _145 == _972;
    assign _1388 = _1384 ? _1387 : _1382;
    assign _1383 = _145 == _508;
    assign _1395 = _1383 ? _1394 : _1388;
    assign _1126 = ~ _1125;
    assign _1045 = ~ _955;
    assign _1043 = ~ _1030;
    assign _1041 = ~ _1020;
    assign _1039 = ~ _127;
    assign _1037 = ~ _960;
    assign _1035 = ~ _249;
    assign _1033 = _113 & _237;
    assign _1034 = _1033 & _239;
    assign _1036 = _1034 & _1035;
    assign _1038 = _1036 & _1037;
    assign _1040 = _1038 & _1039;
    assign _1042 = _1040 & _1041;
    assign _1044 = _1042 & _1043;
    assign _1046 = _1044 & _1045;
    assign _1127 = _1046 & _1126;
    assign _1376 = _1127 ? _1375 : _960;
    assign _1378 = _960 ? _1377 : _1376;
    assign _1380 = _114 ? _1379 : _1378;
    assign _72 = _1380;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _960 <= _958;
        else
            _960 <= _72;
    end
    assign _1382 = _960 ? _1381 : _249;
    assign _1396 = _258 ? _1395 : _1382;
    assign _1397 = _271 ? _1382 : _1396;
    assign _1398 = _255 ? _1382 : _1397;
    assign _1400 = _114 ? _1399 : _1398;
    assign _73 = _1400;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _249 <= _247;
        else
            _249 <= _73;
    end
    assign _512 = ~ _78;
    assign _239 = _102[15:15];
    assign _513 = _239 ? _249 : _512;
    assign _1452 = _513 ? _1451 : _1450;
    assign _1448 = _243 - _1447;
    assign _1445 = _243 == _1444;
    assign _1446 = ~ _1445;
    assign _1449 = _1446 ? _1448 : _1402;
    assign _1453 = _353 ? _1452 : _1449;
    assign _1454 = _348 ? _1402 : _1453;
    assign _1455 = _511 ? _1454 : _1402;
    assign _1440 = _1438 ? _1439 : _1402;
    assign _1425 = _1411 == _1424;
    assign _1427 = _1425 ? _1426 : _1402;
    assign _1423 = _1411 == _1422;
    assign _1429 = _1423 ? _1428 : _1427;
    assign _1421 = _1411 == _1420;
    assign _1431 = _1421 ? _1430 : _1429;
    assign _1419 = _1411 == _1418;
    assign _1433 = _1419 ? _1432 : _1431;
    assign _1417 = _1411 == _1416;
    assign _1435 = _1417 ? _1434 : _1433;
    assign _1415 = _1411 == _1414;
    assign _1437 = _1415 ? _1436 : _1435;
    assign _1413 = _1411 == _1412;
    assign _1441 = _1413 ? _1440 : _1437;
    assign _1442 = _587 ? _1441 : _1402;
    assign _1407 = _1167 == _1406;
    assign _1409 = _1407 ? _1408 : _1402;
    assign _1405 = _145 == _1165;
    assign _1410 = _1405 ? _1409 : _1402;
    assign _1404 = _145 == _585;
    assign _1443 = _1404 ? _1442 : _1410;
    assign _1403 = _145 == _508;
    assign _1456 = _1403 ? _1455 : _1443;
    assign _1402 = _127 ? _1401 : _243;
    assign _1457 = _258 ? _1456 : _1402;
    assign _1458 = _271 ? _1402 : _1457;
    assign _1459 = _255 ? _1402 : _1458;
    assign _1461 = _114 ? _1460 : _1459;
    assign _74 = _1461;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _243 <= _241;
        else
            _243 <= _74;
    end
    assign _352 = _243 == _351;
    assign _237 = _102[14:14];
    assign _350 = _237 & _235;
    assign _353 = _350 & _352;
    assign _1504 = _353 ? _1503 : _1496;
    assign _1505 = _348 ? _1463 : _1504;
    assign _1506 = _511 ? _1505 : _1463;
    assign _76 = tx_fifo_dout;
    assign _78 = tx_fifo_empty;
    assign _1438 = ~ _78;
    assign _1488 = _1438 ? _76 : _1463;
    assign _80 = mbox_in;
    assign _1485 = _1273[7:0];
    assign _1483 = _1273[15:8];
    assign _1481 = _1273[23:16];
    assign _1273 = _463[31:0];
    assign _1479 = _1273[31:24];
    assign _1476 = _1411 == _1424;
    assign _1478 = _1476 ? _1477 : _1463;
    assign _1475 = _1411 == _1422;
    assign _1480 = _1475 ? _1479 : _1478;
    assign _1474 = _1411 == _1420;
    assign _1482 = _1474 ? _1481 : _1480;
    assign _1473 = _1411 == _1418;
    assign _1484 = _1473 ? _1483 : _1482;
    assign _1472 = _1411 == _1416;
    assign _1486 = _1472 ? _1485 : _1484;
    assign _1471 = _1411 == _1414;
    assign _1487 = _1471 ? _80 : _1486;
    assign _1411 = _144[6:4];
    assign _1470 = _1411 == _1412;
    assign _1489 = _1470 ? _1488 : _1487;
    assign _587 = _144[9:9];
    assign _1490 = _587 ? _1489 : _1463;
    assign _1467 = _1167 == _1406;
    assign _1468 = _1467 ? _1337 : _1463;
    assign _1466 = _145 == _1165;
    assign _1469 = _1466 ? _1468 : _1463;
    assign _1465 = _145 == _585;
    assign _1491 = _1465 ? _1490 : _1469;
    assign _1464 = _145 == _508;
    assign _1507 = _1464 ? _1506 : _1491;
    assign _82 = sram_dout;
    assign _1462 = _82[7:0];
    assign _1463 = _127 ? _1462 : _356;
    assign _1508 = _258 ? _1507 : _1463;
    assign _1509 = _271 ? _1463 : _1508;
    assign _1510 = _255 ? _1463 : _1509;
    assign _1511 = _114 ? _356 : _1510;
    assign _83 = _1511;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _356 <= _354;
        else
            _356 <= _83;
    end
    assign _1528 = _230 == _1527;
    assign _1529 = _1528 ? _356 : _541;
    assign _1524 = _1167 == _1523;
    assign _1525 = _1524 ? _1337 : _541;
    assign _1519 = _144[6:2];
    assign _1520 = { _1518, _1519 };
    assign _1517 = _571 == _1516;
    assign _1521 = _1517 ? _1520 : _541;
    assign _1515 = _145 == _569;
    assign _1522 = _1515 ? _1521 : _541;
    assign _1514 = _145 == _1165;
    assign _1526 = _1514 ? _1525 : _1522;
    assign _1513 = _145 == _508;
    assign _1530 = _1513 ? _1529 : _1526;
    assign _1512 = _145 == _528;
    assign _1540 = _1512 ? _1539 : _1530;
    assign _1541 = _258 ? _1540 : _541;
    assign _1542 = _271 ? _541 : _1541;
    assign _1543 = _255 ? _541 : _1542;
    assign _1544 = _114 ? _541 : _1543;
    assign _84 = _1544;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _541 <= _539;
        else
            _541 <= _84;
    end
    assign _1317 = _144[3:1];
    always @* begin
        case (_1317)
        0: _1320 <= _533;
        1: _1320 <= _541;
        2: _1320 <= _593;
        3: _1320 <= _356;
        4: _1320 <= _69;
        5: _1320 <= _1318;
        6: _1320 <= _80;
        default: _1320 <= _1319;
        endcase
    end
    assign _1316 = _144[6:4];
    always @* begin
        case (_1316)
        0: _1337 <= _1320;
        1: _1337 <= _1321;
        2: _1337 <= _1322;
        3: _1337 <= _1323;
        4: _1337 <= _1325;
        5: _1337 <= _1327;
        6: _1337 <= _1336;
        default: _1337 <= _1320;
        endcase
    end
    assign _1557 = _1167 == _1556;
    assign _1558 = _1557 ? _1337 : _533;
    assign _1552 = _144[6:2];
    assign _1553 = { _1551, _1552 };
    assign _571 = _144[9:7];
    assign _1550 = _571 == _1549;
    assign _1554 = _1550 ? _1553 : _533;
    assign _1548 = _145 == _569;
    assign _1555 = _1548 ? _1554 : _533;
    assign _1547 = _145 == _1165;
    assign _1559 = _1547 ? _1558 : _1555;
    assign _1546 = _145 == _508;
    assign _1563 = _1546 ? _1562 : _1559;
    assign _1545 = _145 == _528;
    assign _1573 = _1545 ? _1572 : _1563;
    assign _1574 = _258 ? _1573 : _533;
    assign _1575 = _271 ? _533 : _1574;
    assign _1576 = _255 ? _533 : _1575;
    assign _1577 = _114 ? _533 : _1576;
    assign _85 = _1577;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _533 <= _531;
        else
            _533 <= _85;
    end
    assign _535 = _533 == _534;
    assign _530 = _144[11:9];
    always @* begin
        case (_530)
        0: _549 <= vdd;
        1: _549 <= _535;
        2: _549 <= _538;
        3: _549 <= _543;
        4: _549 <= _546;
        5: _549 <= _548;
        6: _549 <= _55;
        default: _549 <= _53;
        endcase
    end
    assign _1590 = _549 ? _1589 : _553;
    assign _1582 = _553 - _1581;
    assign _1583 = _1172 ? _1582 : _553;
    assign _1580 = _1167 == _1168;
    assign _1584 = _1580 ? _1583 : _553;
    assign _1579 = _145 == _1165;
    assign _1585 = _1579 ? _1584 : _553;
    assign _1578 = _145 == _528;
    assign _1591 = _1578 ? _1590 : _1585;
    assign _1592 = _258 ? _1591 : _553;
    assign _1593 = _271 ? _553 : _1592;
    assign _1594 = _255 ? _553 : _1593;
    assign _1596 = _114 ? _1595 : _1594;
    assign _86 = _1596;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _553 <= _551;
        else
            _553 <= _86;
    end
    assign _1171 = _553 == _1170;
    assign _1172 = ~ _1171;
    assign _1646 = _1172 ? _1645 : _1643;
    assign _1167 = _144[9:7];
    assign _1644 = _1167 == _1168;
    assign _1647 = _1644 ? _1646 : _1643;
    assign _1604 = _1065 == _1603;
    assign _1605 = ~ _1604;
    assign _1606 = _1605 ? _1065 : _1087;
    assign _1602 = _1087 - _1601;
    assign _1600 = _1087 == _1599;
    assign _1607 = _1600 ? _1606 : _1602;
    assign _1598 = _617 & _471;
    assign _1608 = _1598 ? _1607 : _1087;
    assign _1597 = _145 == _275;
    assign _1609 = _1597 ? _1608 : _1087;
    assign _1610 = _258 ? _1609 : _1087;
    assign _1611 = _271 ? _1087 : _1610;
    assign _1612 = _255 ? _1087 : _1611;
    assign _1614 = _114 ? _1613 : _1612;
    assign _87 = _1614;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _1087 <= _1085;
        else
            _1087 <= _87;
    end
    assign _1089 = _1087 == _1088;
    assign _1090 = _1089 & _471;
    assign _1091 = ~ _1090;
    assign _1081 = _1065 == _1080;
    assign _1082 = ~ _1081;
    assign _1083 = _617 & _1082;
    assign _1084 = _326 & _1083;
    assign _1092 = _1084 & _1091;
    assign _1622 = _1065 == _1621;
    assign _1623 = ~ _1622;
    assign _1624 = _1623 ? _1065 : _1072;
    assign _1620 = _1072 - _1619;
    assign _1618 = _1072 == _1617;
    assign _1625 = _1618 ? _1624 : _1620;
    assign _510 = ~ _321;
    assign _511 = _311 & _510;
    assign _1616 = _1058 & _511;
    assign _1626 = _1616 ? _1625 : _1072;
    assign _1615 = _145 == _508;
    assign _1627 = _1615 ? _1626 : _1072;
    assign _1628 = _258 ? _1627 : _1072;
    assign _1629 = _271 ? _1072 : _1628;
    assign _1630 = _255 ? _1072 : _1629;
    assign _1632 = _114 ? _1631 : _1630;
    assign _88 = _1632;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _1072 <= _1070;
        else
            _1072 <= _88;
    end
    assign _1074 = _1072 == _1073;
    assign _1075 = _1074 & _511;
    assign _1076 = ~ _1075;
    assign _1063 = _1059 - _1062;
    assign _1059 = _144[6:2];
    assign _1061 = _1059 == _1060;
    assign _1065 = _1061 ? _1064 : _1063;
    assign _1067 = _1065 == _1066;
    assign _1068 = ~ _1067;
    assign _348 = _230 == _347;
    assign _234 = _230 == _233;
    assign _230 = _144[9:7];
    assign _232 = _230 == _231;
    assign _235 = _232 | _234;
    assign _1058 = _235 | _348;
    assign _1069 = _1058 & _1068;
    assign _1077 = _1069 & _1076;
    assign _1078 = _321 | _1077;
    assign _1079 = _304 & _1078;
    assign _1093 = _1079 | _1092;
    assign _1641 = ~ _1093;
    assign _1643 = _1641 ? _1642 : _1636;
    assign _1640 = _145 == _1165;
    assign _1648 = _1640 ? _1647 : _1643;
    assign _1639 = _145 == _585;
    assign _1656 = _1639 ? _1655 : _1648;
    assign _1638 = _145 == _508;
    assign _1660 = _1638 ? _1659 : _1656;
    assign _1637 = _145 == _528;
    assign _1664 = _1637 ? _1663 : _1660;
    assign _1634 = _117 ? _1633 : _132;
    assign _1636 = _127 ? _1635 : _1634;
    assign _1665 = _258 ? _1664 : _1636;
    assign _1666 = _271 ? _1636 : _1665;
    assign _1667 = _255 ? _1636 : _1666;
    assign _1669 = _114 ? _1668 : _1667;
    assign _89 = _1669;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _132 <= _130;
        else
            _132 <= _89;
    end
    assign _133 = _117 | _132;
    assign _315 = _133 & _314;
    assign _316 = _315 & _294;
    assign _317 = _316 & _51;
    assign _319 = _317 & _318;
    assign _321 = _319 & _320;
    assign _322 = ~ _321;
    assign _309 = ~ _282;
    assign _307 = _144[0:0];
    assign _308 = ~ _307;
    assign _310 = _308 | _309;
    assign _311 = _310 | _287;
    assign _305 = _144[1:1];
    assign _303 = _145 == _302;
    assign _304 = _258 & _303;
    assign _306 = _304 & _305;
    assign _312 = _306 & _311;
    assign _323 = _312 & _322;
    assign _335 = _323 | _334;
    assign _298 = _144[9:7];
    assign _300 = _298 == _299;
    assign _296 = _145 == _295;
    assign _297 = _258 & _296;
    assign _301 = _297 & _300;
    jpe_crc
        jpe_crc
        ( .clk(_93), .rst_n(_91), .crc_init(_301), .crc_step(_335), .stuff_step(_346), .bit_in(_456), .stuff_en(_289), .stuff_clr(_460), .crc_width(_376), .crc_width_ext(_369), .crc_msb_first(_365), .stuff_mode_ext(_290), .stuff_len(_461), .poly(_50), .seed(_48), .stuff_bit(_463[33:33]), .stuff_hit(_463[32:32]), .crc_val(_463[31:0]) );
    assign _464 = _463[32:32];
    assign _290 = _96[3:2];
    assign _292 = _290 == _291;
    assign _293 = ~ _292;
    assign _289 = _102[4:4];
    assign _294 = _289 | _293;
    assign _465 = _294 & _464;
    assign _467 = _465 & _466;
    assign _469 = _467 & _468;
    assign _470 = ~ _469;
    assign _91 = rst_n;
    assign _93 = clk;
    assign _1682 = ~ _287;
    assign _1683 = _282 ? _1682 : _287;
    assign _1262 = _144[0:0];
    assign _1684 = _1262 ? _1683 : _287;
    assign _1678 = ~ _287;
    assign _1679 = _282 ? _1678 : _287;
    assign _1299 = _144[0:0];
    assign _1680 = _1299 ? _1679 : _287;
    assign _1675 = _144[0:0];
    assign _974 = _144[9:7];
    assign _1674 = _974 == _1673;
    assign _1676 = _1674 ? _1675 : _287;
    assign _1672 = _145 == _972;
    assign _1677 = _1672 ? _1676 : _287;
    assign _1671 = _145 == _508;
    assign _1681 = _1671 ? _1680 : _1677;
    assign _1670 = _145 == _275;
    assign _1685 = _1670 ? _1684 : _1681;
    assign _1686 = _258 ? _1685 : _287;
    assign _1687 = _271 ? _287 : _1686;
    assign _1688 = _255 ? _287 : _1687;
    assign _1690 = _114 ? _1689 : _1688;
    assign _94 = _1690;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _287 <= _285;
        else
            _287 <= _94;
    end
    assign _281 = _96[1:1];
    assign _280 = _102[3:3];
    assign _96 = codec_ext;
    assign _279 = _96[0:0];
    assign _282 = _279 ? _281 : _280;
    assign _283 = ~ _282;
    assign _277 = _144[0:0];
    assign _278 = ~ _277;
    assign _284 = _278 | _283;
    assign _288 = _284 | _287;
    assign _471 = _288 & _470;
    assign _616 = _472 == _615;
    assign _472 = _144[9:7];
    assign _614 = _472 == _613;
    assign _617 = _614 | _616;
    assign _325 = _145 == _324;
    assign _326 = _258 & _325;
    assign _618 = _326 & _617;
    assign _619 = _618 & _471;
    assign _620 = _619 & _477;
    assign _623 = _620 & _622;
    assign _955 = _623 & _483;
    assign _1027 = _144[6:4];
    assign _1029 = _1027 == _1028;
    assign _1025 = _144[9:9];
    assign _1023 = _145 == _1022;
    assign _1024 = _258 & _1023;
    assign _1026 = _1024 & _1025;
    assign _1030 = _1026 & _1029;
    assign _1017 = _144[6:4];
    assign _1019 = _1017 == _1018;
    assign _1014 = _144[9:9];
    assign _1015 = ~ _1014;
    assign _1012 = _145 == _1011;
    assign _1013 = _258 & _1012;
    assign _1016 = _1013 & _1015;
    assign _1020 = _1016 & _1019;
    assign _1031 = _1020 | _1030;
    assign _1032 = _1031 | _955;
    assign _1128 = _1032 | _1127;
    assign _1691 = ~ _1128;
    assign _1692 = _1125 & _1691;
    assign _1695 = _1692 & _1694;
    assign _1697 = _114 ? _1696 : _1695;
    assign _97 = _1697;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _117 <= _115;
        else
            _117 <= _97;
    end
    assign _144 = _117 ? _82 : _143;
    assign _145 = _144[15:13];
    assign _1700 = _145 == _585;
    assign _1705 = _1700 ? _1704 : _1699;
    assign _1699 = _127 ? _1698 : _127;
    assign _1706 = _258 ? _1705 : _1699;
    assign _1707 = _271 ? _1699 : _1706;
    assign _1708 = _255 ? _1699 : _1707;
    assign _1710 = _114 ? _1709 : _1708;
    assign _98 = _1710;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _127 <= _125;
        else
            _127 <= _98;
    end
    assign _128 = ~ _127;
    assign _129 = _113 & _128;
    assign _134 = _129 & _133;
    assign _258 = _134 & _257;
    assign _1722 = _258 ? _1721 : _137;
    assign _1725 = _271 ? _1724 : _1722;
    assign _1726 = _255 ? _137 : _1725;
    assign _1728 = _114 ? _1727 : _1726;
    assign _99 = _1728;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _137 <= _135;
        else
            _137 <= _99;
    end
    assign _270 = _137 == _269;
    assign _271 = ~ _270;
    assign _1748 = _271 ? _1740 : _1747;
    assign _1749 = _255 ? _1740 : _1748;
    assign _114 = ~ _113;
    assign _1751 = _114 ? _1750 : _1749;
    assign _100 = _1751;
    always @(posedge _93 or negedge _91) begin
        if (_91 == 0)
            _207 <= _205;
        else
            _207 <= _100;
    end
    assign _208 = _207[16:16];
    assign _254 = ~ _208;
    assign _102 = cfg_reg;
    assign _253 = _102[13:13];
    assign _255 = _253 & _254;
    assign _1047 = ~ _255;
    assign _104 = soft_rst;
    assign _112 = ~ _104;
    assign _106 = run_en;
    assign _113 = _106 & _112;
    assign _1048 = _113 & _1047;
    assign _1050 = _1048 & _1049;
    assign _1052 = _1050 & _1051;
    assign _1054 = _1052 & _1053;
    assign _1056 = _1054 & _1055;
    assign _1125 = _1056 & _1124;

    /* aliases */

    /* output assignments */
    assign sram_ren = _1125;
    assign sram_addr = _111;
    assign sram_data_req = _1128;
    assign sram_data_we = _1021;
    assign sram_data_addr = _1010;
    assign sram_data_wdata = _957;
    assign pins_out = _953;
    assign pins_oe = _755;
    assign tx_fifo_pop = _656;
    assign rx_fifo_din = _638;
    assign rx_fifo_push = _628;
    assign mbox_out = _584;
    assign irq_out = _568;
    assign stack_ovf = _527;
    assign tx_underrun = _507;
    assign rx_overrun = _274;
    assign bad_exec_sticky = _264;
    assign pc_dbg = _111;

endmodule
module jpe_host (
    sys_status,
    pee0_status,
    pee1_status,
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
    pee0_io_ext,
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
    pee1_io_ext,
    pee1_crc_poly,
    pee1_crc_seed,
    pee1_tx_din,
    pee1_tx_push,
    pee1_rx_pop
);

    input [7:0] sys_status;
    input [7:0] pee0_status;
    input [7:0] pee1_status;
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
    output [7:0] pee0_io_ext;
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
    output [7:0] pee1_io_ext;
    output [31:0] pee1_crc_poly;
    output [31:0] pee1_crc_seed;
    output [7:0] pee1_tx_din;
    output pee1_tx_push;
    output pee1_rx_pop;

    /* signal declarations */
    wire _156 = 1'b0;
    wire _155 = 1'b0;
    wire _148 = 1'b1;
    wire [6:0] _146 = 7'b1000100;
    wire _147;
    wire _149;
    wire _150;
    wire _151;
    wire _152;
    wire _123 = 1'b0;
    wire _153;
    wire _154;
    wire _1;
    reg _157;
    wire _169 = 1'b0;
    wire _168 = 1'b0;
    wire _161 = 1'b1;
    wire _160;
    wire _162;
    wire _163;
    wire _164;
    wire _165;
    wire _158 = 1'b0;
    wire _166;
    wire _167;
    wire _3;
    reg _170;
    wire [7:0] _172 = 8'b00000000;
    wire [7:0] _171 = 8'b00000000;
    wire [6:0] _159 = 7'b1000000;
    wire _174;
    wire [7:0] _187;
    wire [7:0] _188;
    wire [7:0] _189;
    wire [7:0] _190;
    wire [7:0] _191;
    wire [7:0] _192;
    wire [7:0] _5;
    reg [7:0] _173;
    wire [31:0] _194 = 32'b00000000000000000000000000000000;
    wire [7:0] _221;
    wire [7:0] _220;
    wire [7:0] _219;
    wire [31:0] _222;
    wire [7:0] _216;
    wire [7:0] _215;
    wire [7:0] _214;
    wire [31:0] _217;
    wire [7:0] _211;
    wire [7:0] _210;
    wire [7:0] _209;
    wire [31:0] _212;
    wire [7:0] _206;
    wire [7:0] _205;
    wire [7:0] _204;
    wire [31:0] _207;
    wire [6:0] _202 = 7'b0111111;
    wire _203;
    wire [31:0] _208;
    wire [6:0] _200 = 7'b0111110;
    wire _201;
    wire [31:0] _213;
    wire [6:0] _198 = 7'b0111101;
    wire _199;
    wire [31:0] _218;
    wire [6:0] _196 = 7'b0111100;
    wire _197;
    wire [31:0] _223;
    wire [31:0] _224;
    wire [31:0] _225;
    wire [31:0] _226;
    wire [31:0] _227;
    wire [31:0] _228;
    wire [31:0] _7;
    reg [31:0] _195;
    wire [31:0] _230 = 32'b00000000000000000000000000000000;
    wire [7:0] _257;
    wire [7:0] _256;
    wire [7:0] _255;
    wire [31:0] _258;
    wire [7:0] _252;
    wire [7:0] _251;
    wire [7:0] _250;
    wire [31:0] _253;
    wire [7:0] _247;
    wire [7:0] _246;
    wire [7:0] _245;
    wire [31:0] _248;
    wire [7:0] _242;
    wire [7:0] _241;
    wire [7:0] _240;
    wire [31:0] _243;
    wire [6:0] _238 = 7'b0111011;
    wire _239;
    wire [31:0] _244;
    wire [6:0] _236 = 7'b0111010;
    wire _237;
    wire [31:0] _249;
    wire [6:0] _234 = 7'b0111001;
    wire _235;
    wire [31:0] _254;
    wire [6:0] _232 = 7'b0111000;
    wire _233;
    wire [31:0] _259;
    wire [31:0] _260;
    wire [31:0] _261;
    wire [31:0] _262;
    wire [31:0] _263;
    wire [31:0] _264;
    wire [31:0] _9;
    reg [31:0] _231;
    wire [7:0] _266 = 8'b00000000;
    wire [7:0] _265 = 8'b00000000;
    wire [6:0] _268 = 7'b0110111;
    wire _269;
    wire [7:0] _270;
    wire [7:0] _271;
    wire [7:0] _272;
    wire [7:0] _273;
    wire [7:0] _274;
    wire [7:0] _275;
    wire [7:0] _11;
    reg [7:0] _267;
    wire [7:0] _277 = 8'b00000000;
    wire [7:0] _276 = 8'b00000000;
    wire [6:0] _279 = 7'b0110110;
    wire _280;
    wire [7:0] _281;
    wire [7:0] _282;
    wire [7:0] _283;
    wire [7:0] _284;
    wire [7:0] _285;
    wire [7:0] _286;
    wire [7:0] _13;
    reg [7:0] _278;
    wire [7:0] _288 = 8'b00000000;
    wire [7:0] _287 = 8'b00000000;
    wire [6:0] _290 = 7'b0110011;
    wire _291;
    wire [7:0] _292;
    wire [7:0] _293;
    wire [7:0] _294;
    wire [7:0] _295;
    wire [7:0] _296;
    wire [7:0] _297;
    wire [7:0] _15;
    reg [7:0] _289;
    wire [7:0] _299 = 8'b00000000;
    wire [7:0] _298 = 8'b00000000;
    wire [6:0] _301 = 7'b0110010;
    wire _302;
    wire [7:0] _303;
    wire [7:0] _304;
    wire [7:0] _305;
    wire [7:0] _306;
    wire [7:0] _307;
    wire [7:0] _308;
    wire [7:0] _17;
    reg [7:0] _300;
    wire [15:0] _310 = 16'b0000000000000000;
    wire [7:0] _319;
    wire [15:0] _320;
    wire [7:0] _316;
    wire [15:0] _317;
    wire [6:0] _314 = 7'b0110101;
    wire _315;
    wire [15:0] _318;
    wire [6:0] _312 = 7'b0110100;
    wire _313;
    wire [15:0] _321;
    wire [15:0] _322;
    wire [15:0] _323;
    wire [15:0] _324;
    wire [15:0] _325;
    wire [15:0] _326;
    wire [15:0] _19;
    reg [15:0] _311;
    wire [15:0] _328 = 16'b0000000000000000;
    wire [15:0] _327 = 16'b0000000000000000;
    wire [7:0] _337;
    wire [15:0] _338;
    wire [7:0] _334;
    wire [15:0] _335;
    wire [6:0] _332 = 7'b0110001;
    wire _333;
    wire [15:0] _336;
    wire [6:0] _330 = 7'b0110000;
    wire _331;
    wire [15:0] _339;
    wire [15:0] _340;
    wire [15:0] _341;
    wire [15:0] _342;
    wire [15:0] _343;
    wire [15:0] _344;
    wire [15:0] _21;
    reg [15:0] _329;
    wire _356 = 1'b0;
    wire _355 = 1'b0;
    wire _348 = 1'b1;
    wire [6:0] _346 = 7'b0100100;
    wire _347;
    wire _349;
    wire _350;
    wire _351;
    wire _352;
    wire _345 = 1'b0;
    wire _353;
    wire _354;
    wire _23;
    reg _357;
    wire _369 = 1'b0;
    wire _368 = 1'b0;
    wire _361 = 1'b1;
    wire _360;
    wire _362;
    wire _363;
    wire _364;
    wire _365;
    wire _358 = 1'b0;
    wire _366;
    wire _367;
    wire _25;
    reg _370;
    wire [7:0] _372 = 8'b00000000;
    wire [7:0] _371 = 8'b00000000;
    wire [6:0] _359 = 7'b0100000;
    wire _374;
    wire [7:0] _375;
    wire [7:0] _376;
    wire [7:0] _377;
    wire [7:0] _378;
    wire [7:0] _379;
    wire [7:0] _380;
    wire [7:0] _27;
    reg [7:0] _373;
    wire [31:0] _381 = 32'b00000000000000000000000000000000;
    wire [31:0] _193 = 32'b11111111111111111111111111111111;
    wire [7:0] _408;
    wire [7:0] _407;
    wire [7:0] _406;
    wire [31:0] _409;
    wire [7:0] _403;
    wire [7:0] _402;
    wire [7:0] _401;
    wire [31:0] _404;
    wire [7:0] _398;
    wire [7:0] _397;
    wire [7:0] _396;
    wire [31:0] _399;
    wire [7:0] _393;
    wire [7:0] _392;
    wire [7:0] _391;
    wire [31:0] _394;
    wire [6:0] _389 = 7'b0011111;
    wire _390;
    wire [31:0] _395;
    wire [6:0] _387 = 7'b0011110;
    wire _388;
    wire [31:0] _400;
    wire [6:0] _385 = 7'b0011101;
    wire _386;
    wire [31:0] _405;
    wire [6:0] _383 = 7'b0011100;
    wire _384;
    wire [31:0] _410;
    wire [31:0] _411;
    wire [31:0] _412;
    wire [31:0] _413;
    wire [31:0] _414;
    wire [31:0] _415;
    wire [31:0] _29;
    reg [31:0] _382;
    wire [31:0] _416 = 32'b00000000000000000000000000000000;
    wire [31:0] _229 = 32'b11101101101110001000001100100000;
    wire [7:0] _443;
    wire [7:0] _442;
    wire [7:0] _441;
    wire [31:0] _444;
    wire [7:0] _438;
    wire [7:0] _437;
    wire [7:0] _436;
    wire [31:0] _439;
    wire [7:0] _433;
    wire [7:0] _432;
    wire [7:0] _431;
    wire [31:0] _434;
    wire [7:0] _428;
    wire [7:0] _427;
    wire [7:0] _426;
    wire [31:0] _429;
    wire [6:0] _424 = 7'b0011011;
    wire _425;
    wire [31:0] _430;
    wire [6:0] _422 = 7'b0011010;
    wire _423;
    wire [31:0] _435;
    wire [6:0] _420 = 7'b0011001;
    wire _421;
    wire [31:0] _440;
    wire [6:0] _418 = 7'b0011000;
    wire _419;
    wire [31:0] _445;
    wire [31:0] _446;
    wire [31:0] _447;
    wire [31:0] _448;
    wire [31:0] _449;
    wire [31:0] _450;
    wire [31:0] _31;
    reg [31:0] _417;
    wire [7:0] _452 = 8'b00000000;
    wire [7:0] _451 = 8'b00000000;
    wire [6:0] _454 = 7'b0010111;
    wire _455;
    wire [7:0] _456;
    wire [7:0] _457;
    wire [7:0] _458;
    wire [7:0] _459;
    wire [7:0] _460;
    wire [7:0] _461;
    wire [7:0] _33;
    reg [7:0] _453;
    wire [7:0] _463 = 8'b00000000;
    wire [7:0] _462 = 8'b00000000;
    wire [6:0] _465 = 7'b0010110;
    wire _466;
    wire [7:0] _467;
    wire [7:0] _468;
    wire [7:0] _469;
    wire [7:0] _470;
    wire [7:0] _471;
    wire [7:0] _472;
    wire [7:0] _35;
    reg [7:0] _464;
    wire [7:0] _474 = 8'b00000000;
    wire [7:0] _473 = 8'b00000000;
    wire [6:0] _476 = 7'b0010011;
    wire _477;
    wire [7:0] _478;
    wire [7:0] _479;
    wire [7:0] _480;
    wire [7:0] _481;
    wire [7:0] _482;
    wire [7:0] _483;
    wire [7:0] _37;
    reg [7:0] _475;
    wire [7:0] _485 = 8'b00000000;
    wire [7:0] _484 = 8'b00000000;
    wire [6:0] _487 = 7'b0010010;
    wire _488;
    wire [7:0] _489;
    wire [7:0] _490;
    wire [7:0] _491;
    wire [7:0] _492;
    wire [7:0] _493;
    wire [7:0] _494;
    wire [7:0] _39;
    reg [7:0] _486;
    wire [15:0] _495 = 16'b0000000000000000;
    wire [15:0] _309 = 16'b0000000100000000;
    wire [7:0] _504;
    wire [15:0] _505;
    wire [7:0] _501;
    wire [15:0] _502;
    wire [6:0] _499 = 7'b0010101;
    wire _500;
    wire [15:0] _503;
    wire [6:0] _497 = 7'b0010100;
    wire _498;
    wire [15:0] _506;
    wire [15:0] _507;
    wire [15:0] _508;
    wire [15:0] _509;
    wire [15:0] _510;
    wire [15:0] _511;
    wire [15:0] _41;
    reg [15:0] _496;
    wire [15:0] _513 = 16'b0000000000000000;
    wire [15:0] _512 = 16'b0000000000000000;
    wire [7:0] _522;
    wire [15:0] _523;
    wire [7:0] _519;
    wire [15:0] _520;
    wire [6:0] _517 = 7'b0010001;
    wire _518;
    wire [15:0] _521;
    wire [6:0] _515 = 7'b0010000;
    wire _516;
    wire [15:0] _524;
    wire [15:0] _525;
    wire [15:0] _526;
    wire [15:0] _527;
    wire [15:0] _528;
    wire [15:0] _529;
    wire [15:0] _43;
    reg [15:0] _514;
    wire [15:0] _559 = 16'b0000000000000000;
    wire [15:0] _558 = 16'b0000000000000000;
    wire [7:0] _543 = 8'b00000000;
    wire [7:0] _542 = 8'b00000000;
    wire [7:0] _551;
    wire _546;
    wire [7:0] _552;
    wire [7:0] _553;
    wire [7:0] _554;
    wire [7:0] _555;
    wire [7:0] _556;
    wire [7:0] _557;
    wire [7:0] _49;
    reg [7:0] _544;
    wire [15:0] _562;
    wire [15:0] _563;
    wire _561;
    wire [15:0] _564;
    wire [15:0] _565;
    wire [15:0] _566;
    wire [15:0] _567;
    wire [15:0] _568;
    wire [15:0] _569;
    wire [15:0] _50;
    reg [15:0] _560;
    wire [8:0] _613 = 9'b000000000;
    wire [8:0] _612 = 9'b000000000;
    wire _624;
    wire [8:0] _625;
    wire [7:0] _621;
    wire _620;
    wire [8:0] _622;
    wire _619;
    wire [8:0] _623;
    wire _618;
    wire [8:0] _626;
    wire [8:0] _627;
    wire [8:0] _628;
    wire [8:0] _629;
    wire [8:0] _615 = 9'b000000001;
    wire [8:0] _616;
    wire _537 = 1'b0;
    wire _536 = 1'b0;
    wire _575;
    wire _571;
    wire _576;
    wire _577;
    wire _578;
    wire _579;
    wire _570 = 1'b0;
    wire _580;
    wire _581;
    wire _52;
    reg _538;
    wire _540 = 1'b0;
    wire _539 = 1'b0;
    wire _603;
    wire _548 = 1'b0;
    wire _547 = 1'b0;
    wire _599 = 1'b0;
    wire _593 = 1'b0;
    wire _591 = 1'b0;
    wire _588 = 1'b1;
    wire _587 = 1'b0;
    wire _589;
    wire _586;
    wire _590;
    wire _585;
    wire _592;
    wire [6:0] _582 = 7'b0001000;
    wire _583;
    wire _594;
    wire _595;
    wire _596;
    wire _597;
    wire _598;
    wire _600;
    wire _53;
    reg _549;
    wire _550;
    wire _604;
    wire [6:0] _545 = 7'b0001100;
    wire _602;
    wire _605;
    wire _606;
    wire _607;
    wire _608;
    wire _601 = 1'b0;
    wire _609;
    wire _610;
    wire _54;
    reg _541;
    wire _611;
    wire [8:0] _617;
    wire [8:0] _630;
    wire [8:0] _631;
    wire [8:0] _55;
    reg [8:0] _614;
    wire [3:0] _658 = 4'b0000;
    wire [3:0] _657 = 4'b0000;
    wire [3:0] _672 = 4'b0000;
    wire [3:0] _668 = 4'b1111;
    wire _639 = 1'b0;
    wire _638 = 1'b0;
    wire _655 = 1'b0;
    wire _651 = 1'b0;
    wire _652;
    wire _653;
    wire _645 = 1'b1;
    wire _644 = 1'b0;
    wire _646;
    wire _643 = 1'b0;
    wire _647;
    wire _648;
    wire _649;
    wire _650;
    wire _654;
    wire _656;
    wire _58;
    reg _640;
    wire [3:0] _669;
    wire [3:0] _670;
    wire [3:0] _662 = 4'b0000;
    wire [3:0] _661 = 4'b0010;
    wire [3:0] _663;
    wire [3:0] _660 = 4'b0000;
    wire [3:0] _664;
    wire [3:0] _665;
    wire [3:0] _666;
    wire [3:0] _667;
    wire [3:0] _671;
    wire [3:0] _673;
    wire [3:0] _59;
    reg [3:0] _659;
    wire [3:0] _844 = 4'b0000;
    wire [3:0] _843 = 4'b0000;
    wire [3:0] _849;
    wire [7:0] _785 = 8'b00000000;
    wire [7:0] _784 = 8'b00000000;
    wire [3:0] _796 = 4'b0000;
    wire [3:0] _795;
    wire [7:0] _797;
    wire gnd = 1'b0;
    wire [6:0] _792;
    wire [7:0] _794;
    wire [7:0] _798;
    wire [7:0] _707;
    wire [7:0] _705;
    wire [7:0] _700;
    wire [7:0] _698;
    wire [7:0] _695 = 8'b10100101;
    wire [6:0] _693 = 7'b1000100;
    wire _694;
    wire [7:0] _696;
    wire [6:0] _691 = 7'b0100100;
    wire _692;
    wire [7:0] _697;
    wire [6:0] _689 = 7'b0001111;
    wire _690;
    wire [7:0] _699;
    wire [6:0] _687 = 7'b0001110;
    wire _688;
    wire [7:0] _701;
    wire [6:0] _685 = 7'b0001011;
    wire _686;
    wire [7:0] _706;
    wire [6:0] _683 = 7'b0001010;
    wire _684;
    wire [7:0] _708;
    wire [6:0] _681 = 7'b0000111;
    wire _682;
    wire [7:0] _709;
    wire [6:0] _679 = 7'b0000110;
    wire _680;
    wire [7:0] _710;
    wire [6:0] _677 = 7'b0000100;
    wire _678;
    wire [7:0] _711;
    wire [6:0] _675 = 7'b0000000;
    wire _676;
    wire [7:0] _712;
    wire [7:0] _61;
    wire _641;
    wire _642;
    wire [7:0] _788;
    wire [7:0] _63;
    wire [7:0] _65;
    wire [7:0] _67;
    wire [7:0] _778;
    wire [15:0] _703 = 16'b0000000000000000;
    wire [15:0] _702 = 16'b0000000000000000;
    wire [15:0] _69;
    wire [15:0] _71;
    wire _573 = 1'b0;
    wire _572 = 1'b0;
    wire _714;
    wire _713;
    wire _715;
    wire _716;
    wire _717;
    wire _718;
    wire _719;
    wire _720;
    wire _72;
    reg _574;
    wire [15:0] _747;
    wire _745 = 1'b0;
    wire _744 = 1'b0;
    wire _531 = 1'b0;
    wire _530 = 1'b0;
    wire _724;
    wire _725;
    wire _722;
    wire _726;
    wire _727;
    wire _728;
    wire _729;
    wire _721 = 1'b0;
    wire _730;
    wire _731;
    wire _73;
    reg _532;
    wire _534 = 1'b0;
    wire _533 = 1'b0;
    wire _734;
    wire _735;
    wire _723;
    wire _736;
    wire [6:0] _584 = 7'b0001001;
    wire _733;
    wire _737;
    wire _738;
    wire _739;
    wire _740;
    wire _732 = 1'b0;
    wire _741;
    wire _742;
    wire _74;
    reg _535;
    wire _743;
    wire _75;
    reg _746;
    wire [15:0] _748;
    wire [15:0] _76;
    reg [15:0] _704;
    wire [7:0] _776;
    wire [8:0] _78;
    wire [7:0] _774;
    wire [8:0] _80;
    wire [7:0] _772;
    wire [7:0] _82;
    wire [7:0] _84;
    wire [7:0] _769 = 8'b10100101;
    wire [6:0] _767 = 7'b1000100;
    wire _768;
    wire [7:0] _770;
    wire [6:0] _765 = 7'b0100100;
    wire _766;
    wire [7:0] _771;
    wire [6:0] _763 = 7'b0001111;
    wire _764;
    wire [7:0] _773;
    wire [6:0] _761 = 7'b0001110;
    wire _762;
    wire [7:0] _775;
    wire [6:0] _759 = 7'b0001011;
    wire _760;
    wire [7:0] _777;
    wire [6:0] _757 = 7'b0001010;
    wire _758;
    wire [7:0] _779;
    wire [6:0] _755 = 7'b0000111;
    wire _756;
    wire [7:0] _780;
    wire [6:0] _753 = 7'b0000110;
    wire _754;
    wire [7:0] _781;
    wire [6:0] _751 = 7'b0000100;
    wire _752;
    wire [7:0] _782;
    wire [6:0] _749 = 7'b0000000;
    wire _750;
    wire [7:0] _783;
    wire [7:0] _85;
    wire [7:0] _787;
    wire [7:0] _789;
    wire [7:0] _790;
    wire [7:0] _791;
    wire [7:0] _799;
    wire [7:0] _800;
    wire [7:0] _86;
    reg [7:0] _786;
    wire _847;
    wire [1:0] _846 = 2'b00;
    wire [3:0] _848;
    wire [3:0] _850;
    wire _636;
    wire _137 = 1'b0;
    wire _136 = 1'b0;
    wire _837 = 1'b0;
    wire _833 = 1'b1;
    wire _834;
    wire [2:0] _133 = 3'b001;
    wire _134;
    wire [2:0] _131 = 3'b111;
    wire [2:0] _129 = 3'b000;
    wire [2:0] _128 = 3'b000;
    wire [2:0] _806 = 3'b000;
    wire [2:0] _803 = 3'b000;
    wire [2:0] _801 = 3'b001;
    wire [2:0] _802;
    wire [2:0] _804;
    wire [2:0] _805;
    wire [2:0] _807;
    wire [2:0] _87;
    reg [2:0] _130;
    wire _132;
    wire [7:0] _125 = 8'b00000000;
    wire [7:0] _124 = 8'b00000000;
    wire [6:0] _825 = 7'b0000000;
    wire [6:0] _144 = 7'b0000000;
    wire [6:0] _143 = 7'b0000000;
    wire [6:0] _674;
    wire [6:0] _808;
    wire [6:0] _809;
    wire [6:0] _810;
    wire [6:0] _811;
    wire [6:0] _88;
    reg [6:0] _145;
    wire _826;
    wire [7:0] _827;
    wire _141 = 1'b0;
    wire _140 = 1'b0;
    wire [3:0] _184;
    wire [7:0] _185;
    wire [3:0] _180 = 4'b0000;
    wire [3:0] _179 = 4'b0000;
    wire [3:0] _816 = 4'b0000;
    wire [3:0] _815 = 4'b0000;
    wire [3:0] _813 = 4'b0000;
    wire [3:0] _812 = 4'b0000;
    wire [3:0] _90;
    wire [3:0] _91;
    reg [3:0] _814;
    wire [3:0] _92;
    reg [3:0] _817;
    wire [3:0] _93;
    reg [3:0] _181;
    wire _182;
    wire [7:0] _176 = 8'b00000000;
    wire [7:0] _175 = 8'b00000000;
    wire [7:0] _818;
    wire [7:0] _819;
    wire [7:0] _94;
    reg [7:0] _177;
    wire [6:0] _178;
    wire [7:0] _183;
    wire [7:0] _186;
    wire _820;
    wire _821;
    wire _822;
    wire _823;
    wire _824;
    wire _95;
    reg _142;
    wire [7:0] _828;
    wire _139;
    wire [7:0] _829;
    wire [7:0] _830;
    wire [7:0] _831;
    wire [7:0] _832;
    wire [7:0] _96;
    reg [7:0] _126;
    wire _127;
    wire _135;
    wire _835;
    wire [1:0] _121 = 2'b01;
    wire [1:0] _120;
    wire _122;
    wire _836;
    wire _838;
    wire _97;
    reg _138;
    wire [1:0] _633 = 2'b10;
    wire [2:0] _118 = 3'b000;
    wire [2:0] _117 = 3'b000;
    wire _99;
    wire [1:0] _839;
    wire [2:0] _840;
    wire [2:0] _100;
    reg [2:0] _119;
    wire [1:0] _632;
    wire _634;
    wire _635;
    wire _637;
    wire [3:0] _851;
    wire vdd = 1'b1;
    wire [2:0] _111 = 3'b000;
    wire [2:0] _110 = 3'b111;
    wire _102;
    wire _104;
    wire _106;
    wire [1:0] _841;
    wire [2:0] _842;
    wire [2:0] _107;
    reg [2:0] _113;
    wire _114;
    wire _115;
    wire _116;
    wire [3:0] _852;
    wire [3:0] _108;
    reg [3:0] _845;

    /* logic */
    assign _147 = _145 == _146;
    assign _149 = _147 ? _148 : _123;
    assign _150 = _142 ? _123 : _149;
    assign _151 = _139 ? _123 : _150;
    assign _152 = _135 ? _151 : _123;
    assign _153 = _122 ? _152 : _123;
    assign _154 = _116 ? _123 : _153;
    assign _1 = _154;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _157 <= _155;
        else
            _157 <= _1;
    end
    assign _160 = _145 == _159;
    assign _162 = _160 ? _161 : _158;
    assign _163 = _142 ? _162 : _158;
    assign _164 = _139 ? _158 : _163;
    assign _165 = _135 ? _164 : _158;
    assign _166 = _122 ? _165 : _158;
    assign _167 = _116 ? _158 : _166;
    assign _3 = _167;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _170 <= _168;
        else
            _170 <= _3;
    end
    assign _174 = _145 == _159;
    assign _187 = _174 ? _186 : _173;
    assign _188 = _142 ? _187 : _173;
    assign _189 = _139 ? _173 : _188;
    assign _190 = _135 ? _189 : _173;
    assign _191 = _122 ? _190 : _173;
    assign _192 = _116 ? _173 : _191;
    assign _5 = _192;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _173 <= _171;
        else
            _173 <= _5;
    end
    assign _221 = _195[15:8];
    assign _220 = _195[23:16];
    assign _219 = _195[31:24];
    assign _222 = { _219, _220, _221, _186 };
    assign _216 = _195[7:0];
    assign _215 = _195[23:16];
    assign _214 = _195[31:24];
    assign _217 = { _214, _215, _186, _216 };
    assign _211 = _195[7:0];
    assign _210 = _195[15:8];
    assign _209 = _195[31:24];
    assign _212 = { _209, _186, _210, _211 };
    assign _206 = _195[7:0];
    assign _205 = _195[15:8];
    assign _204 = _195[23:16];
    assign _207 = { _186, _204, _205, _206 };
    assign _203 = _145 == _202;
    assign _208 = _203 ? _207 : _195;
    assign _201 = _145 == _200;
    assign _213 = _201 ? _212 : _208;
    assign _199 = _145 == _198;
    assign _218 = _199 ? _217 : _213;
    assign _197 = _145 == _196;
    assign _223 = _197 ? _222 : _218;
    assign _224 = _142 ? _223 : _195;
    assign _225 = _139 ? _195 : _224;
    assign _226 = _135 ? _225 : _195;
    assign _227 = _122 ? _226 : _195;
    assign _228 = _116 ? _195 : _227;
    assign _7 = _228;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _195 <= _193;
        else
            _195 <= _7;
    end
    assign _257 = _231[15:8];
    assign _256 = _231[23:16];
    assign _255 = _231[31:24];
    assign _258 = { _255, _256, _257, _186 };
    assign _252 = _231[7:0];
    assign _251 = _231[23:16];
    assign _250 = _231[31:24];
    assign _253 = { _250, _251, _186, _252 };
    assign _247 = _231[7:0];
    assign _246 = _231[15:8];
    assign _245 = _231[31:24];
    assign _248 = { _245, _186, _246, _247 };
    assign _242 = _231[7:0];
    assign _241 = _231[15:8];
    assign _240 = _231[23:16];
    assign _243 = { _186, _240, _241, _242 };
    assign _239 = _145 == _238;
    assign _244 = _239 ? _243 : _231;
    assign _237 = _145 == _236;
    assign _249 = _237 ? _248 : _244;
    assign _235 = _145 == _234;
    assign _254 = _235 ? _253 : _249;
    assign _233 = _145 == _232;
    assign _259 = _233 ? _258 : _254;
    assign _260 = _142 ? _259 : _231;
    assign _261 = _139 ? _231 : _260;
    assign _262 = _135 ? _261 : _231;
    assign _263 = _122 ? _262 : _231;
    assign _264 = _116 ? _231 : _263;
    assign _9 = _264;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _231 <= _229;
        else
            _231 <= _9;
    end
    assign _269 = _145 == _268;
    assign _270 = _269 ? _186 : _267;
    assign _271 = _142 ? _270 : _267;
    assign _272 = _139 ? _267 : _271;
    assign _273 = _135 ? _272 : _267;
    assign _274 = _122 ? _273 : _267;
    assign _275 = _116 ? _267 : _274;
    assign _11 = _275;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _267 <= _265;
        else
            _267 <= _11;
    end
    assign _280 = _145 == _279;
    assign _281 = _280 ? _186 : _278;
    assign _282 = _142 ? _281 : _278;
    assign _283 = _139 ? _278 : _282;
    assign _284 = _135 ? _283 : _278;
    assign _285 = _122 ? _284 : _278;
    assign _286 = _116 ? _278 : _285;
    assign _13 = _286;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _278 <= _276;
        else
            _278 <= _13;
    end
    assign _291 = _145 == _290;
    assign _292 = _291 ? _186 : _289;
    assign _293 = _142 ? _292 : _289;
    assign _294 = _139 ? _289 : _293;
    assign _295 = _135 ? _294 : _289;
    assign _296 = _122 ? _295 : _289;
    assign _297 = _116 ? _289 : _296;
    assign _15 = _297;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _289 <= _287;
        else
            _289 <= _15;
    end
    assign _302 = _145 == _301;
    assign _303 = _302 ? _186 : _300;
    assign _304 = _142 ? _303 : _300;
    assign _305 = _139 ? _300 : _304;
    assign _306 = _135 ? _305 : _300;
    assign _307 = _122 ? _306 : _300;
    assign _308 = _116 ? _300 : _307;
    assign _17 = _308;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _300 <= _298;
        else
            _300 <= _17;
    end
    assign _319 = _311[15:8];
    assign _320 = { _319, _186 };
    assign _316 = _311[7:0];
    assign _317 = { _186, _316 };
    assign _315 = _145 == _314;
    assign _318 = _315 ? _317 : _311;
    assign _313 = _145 == _312;
    assign _321 = _313 ? _320 : _318;
    assign _322 = _142 ? _321 : _311;
    assign _323 = _139 ? _311 : _322;
    assign _324 = _135 ? _323 : _311;
    assign _325 = _122 ? _324 : _311;
    assign _326 = _116 ? _311 : _325;
    assign _19 = _326;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _311 <= _309;
        else
            _311 <= _19;
    end
    assign _337 = _329[15:8];
    assign _338 = { _337, _186 };
    assign _334 = _329[7:0];
    assign _335 = { _186, _334 };
    assign _333 = _145 == _332;
    assign _336 = _333 ? _335 : _329;
    assign _331 = _145 == _330;
    assign _339 = _331 ? _338 : _336;
    assign _340 = _142 ? _339 : _329;
    assign _341 = _139 ? _329 : _340;
    assign _342 = _135 ? _341 : _329;
    assign _343 = _122 ? _342 : _329;
    assign _344 = _116 ? _329 : _343;
    assign _21 = _344;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _329 <= _327;
        else
            _329 <= _21;
    end
    assign _347 = _145 == _346;
    assign _349 = _347 ? _348 : _345;
    assign _350 = _142 ? _345 : _349;
    assign _351 = _139 ? _345 : _350;
    assign _352 = _135 ? _351 : _345;
    assign _353 = _122 ? _352 : _345;
    assign _354 = _116 ? _345 : _353;
    assign _23 = _354;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _357 <= _355;
        else
            _357 <= _23;
    end
    assign _360 = _145 == _359;
    assign _362 = _360 ? _361 : _358;
    assign _363 = _142 ? _362 : _358;
    assign _364 = _139 ? _358 : _363;
    assign _365 = _135 ? _364 : _358;
    assign _366 = _122 ? _365 : _358;
    assign _367 = _116 ? _358 : _366;
    assign _25 = _367;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _370 <= _368;
        else
            _370 <= _25;
    end
    assign _374 = _145 == _359;
    assign _375 = _374 ? _186 : _373;
    assign _376 = _142 ? _375 : _373;
    assign _377 = _139 ? _373 : _376;
    assign _378 = _135 ? _377 : _373;
    assign _379 = _122 ? _378 : _373;
    assign _380 = _116 ? _373 : _379;
    assign _27 = _380;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _373 <= _371;
        else
            _373 <= _27;
    end
    assign _408 = _382[15:8];
    assign _407 = _382[23:16];
    assign _406 = _382[31:24];
    assign _409 = { _406, _407, _408, _186 };
    assign _403 = _382[7:0];
    assign _402 = _382[23:16];
    assign _401 = _382[31:24];
    assign _404 = { _401, _402, _186, _403 };
    assign _398 = _382[7:0];
    assign _397 = _382[15:8];
    assign _396 = _382[31:24];
    assign _399 = { _396, _186, _397, _398 };
    assign _393 = _382[7:0];
    assign _392 = _382[15:8];
    assign _391 = _382[23:16];
    assign _394 = { _186, _391, _392, _393 };
    assign _390 = _145 == _389;
    assign _395 = _390 ? _394 : _382;
    assign _388 = _145 == _387;
    assign _400 = _388 ? _399 : _395;
    assign _386 = _145 == _385;
    assign _405 = _386 ? _404 : _400;
    assign _384 = _145 == _383;
    assign _410 = _384 ? _409 : _405;
    assign _411 = _142 ? _410 : _382;
    assign _412 = _139 ? _382 : _411;
    assign _413 = _135 ? _412 : _382;
    assign _414 = _122 ? _413 : _382;
    assign _415 = _116 ? _382 : _414;
    assign _29 = _415;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _382 <= _193;
        else
            _382 <= _29;
    end
    assign _443 = _417[15:8];
    assign _442 = _417[23:16];
    assign _441 = _417[31:24];
    assign _444 = { _441, _442, _443, _186 };
    assign _438 = _417[7:0];
    assign _437 = _417[23:16];
    assign _436 = _417[31:24];
    assign _439 = { _436, _437, _186, _438 };
    assign _433 = _417[7:0];
    assign _432 = _417[15:8];
    assign _431 = _417[31:24];
    assign _434 = { _431, _186, _432, _433 };
    assign _428 = _417[7:0];
    assign _427 = _417[15:8];
    assign _426 = _417[23:16];
    assign _429 = { _186, _426, _427, _428 };
    assign _425 = _145 == _424;
    assign _430 = _425 ? _429 : _417;
    assign _423 = _145 == _422;
    assign _435 = _423 ? _434 : _430;
    assign _421 = _145 == _420;
    assign _440 = _421 ? _439 : _435;
    assign _419 = _145 == _418;
    assign _445 = _419 ? _444 : _440;
    assign _446 = _142 ? _445 : _417;
    assign _447 = _139 ? _417 : _446;
    assign _448 = _135 ? _447 : _417;
    assign _449 = _122 ? _448 : _417;
    assign _450 = _116 ? _417 : _449;
    assign _31 = _450;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _417 <= _229;
        else
            _417 <= _31;
    end
    assign _455 = _145 == _454;
    assign _456 = _455 ? _186 : _453;
    assign _457 = _142 ? _456 : _453;
    assign _458 = _139 ? _453 : _457;
    assign _459 = _135 ? _458 : _453;
    assign _460 = _122 ? _459 : _453;
    assign _461 = _116 ? _453 : _460;
    assign _33 = _461;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _453 <= _451;
        else
            _453 <= _33;
    end
    assign _466 = _145 == _465;
    assign _467 = _466 ? _186 : _464;
    assign _468 = _142 ? _467 : _464;
    assign _469 = _139 ? _464 : _468;
    assign _470 = _135 ? _469 : _464;
    assign _471 = _122 ? _470 : _464;
    assign _472 = _116 ? _464 : _471;
    assign _35 = _472;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _464 <= _462;
        else
            _464 <= _35;
    end
    assign _477 = _145 == _476;
    assign _478 = _477 ? _186 : _475;
    assign _479 = _142 ? _478 : _475;
    assign _480 = _139 ? _475 : _479;
    assign _481 = _135 ? _480 : _475;
    assign _482 = _122 ? _481 : _475;
    assign _483 = _116 ? _475 : _482;
    assign _37 = _483;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _475 <= _473;
        else
            _475 <= _37;
    end
    assign _488 = _145 == _487;
    assign _489 = _488 ? _186 : _486;
    assign _490 = _142 ? _489 : _486;
    assign _491 = _139 ? _486 : _490;
    assign _492 = _135 ? _491 : _486;
    assign _493 = _122 ? _492 : _486;
    assign _494 = _116 ? _486 : _493;
    assign _39 = _494;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _486 <= _484;
        else
            _486 <= _39;
    end
    assign _504 = _496[15:8];
    assign _505 = { _504, _186 };
    assign _501 = _496[7:0];
    assign _502 = { _186, _501 };
    assign _500 = _145 == _499;
    assign _503 = _500 ? _502 : _496;
    assign _498 = _145 == _497;
    assign _506 = _498 ? _505 : _503;
    assign _507 = _142 ? _506 : _496;
    assign _508 = _139 ? _496 : _507;
    assign _509 = _135 ? _508 : _496;
    assign _510 = _122 ? _509 : _496;
    assign _511 = _116 ? _496 : _510;
    assign _41 = _511;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _496 <= _309;
        else
            _496 <= _41;
    end
    assign _522 = _514[15:8];
    assign _523 = { _522, _186 };
    assign _519 = _514[7:0];
    assign _520 = { _186, _519 };
    assign _518 = _145 == _517;
    assign _521 = _518 ? _520 : _514;
    assign _516 = _145 == _515;
    assign _524 = _516 ? _523 : _521;
    assign _525 = _142 ? _524 : _514;
    assign _526 = _139 ? _514 : _525;
    assign _527 = _135 ? _526 : _514;
    assign _528 = _122 ? _527 : _514;
    assign _529 = _116 ? _514 : _528;
    assign _43 = _529;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _514 <= _512;
        else
            _514 <= _43;
    end
    assign _551 = _550 ? _186 : _544;
    assign _546 = _145 == _545;
    assign _552 = _546 ? _551 : _544;
    assign _553 = _142 ? _552 : _544;
    assign _554 = _139 ? _544 : _553;
    assign _555 = _135 ? _554 : _544;
    assign _556 = _122 ? _555 : _544;
    assign _557 = _116 ? _544 : _556;
    assign _49 = _557;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _544 <= _542;
        else
            _544 <= _49;
    end
    assign _562 = { _186, _544 };
    assign _563 = _550 ? _560 : _562;
    assign _561 = _145 == _545;
    assign _564 = _561 ? _563 : _560;
    assign _565 = _142 ? _564 : _560;
    assign _566 = _139 ? _560 : _565;
    assign _567 = _135 ? _566 : _560;
    assign _568 = _122 ? _567 : _560;
    assign _569 = _116 ? _560 : _568;
    assign _50 = _569;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _560 <= _558;
        else
            _560 <= _50;
    end
    assign _624 = _614[8:8];
    assign _625 = { _624, _186 };
    assign _621 = _614[7:0];
    assign _620 = _186[0:0];
    assign _622 = { _620, _621 };
    assign _619 = _145 == _584;
    assign _623 = _619 ? _622 : _617;
    assign _618 = _145 == _582;
    assign _626 = _618 ? _625 : _623;
    assign _627 = _142 ? _626 : _617;
    assign _628 = _139 ? _617 : _627;
    assign _629 = _135 ? _628 : _617;
    assign _616 = _614 + _615;
    assign _575 = _550 ? _570 : _574;
    assign _571 = _145 == _545;
    assign _576 = _571 ? _575 : _570;
    assign _577 = _142 ? _576 : _570;
    assign _578 = _139 ? _570 : _577;
    assign _579 = _135 ? _578 : _570;
    assign _580 = _122 ? _579 : _570;
    assign _581 = _116 ? _570 : _580;
    assign _52 = _581;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _538 <= _536;
        else
            _538 <= _52;
    end
    assign _603 = ~ _574;
    assign _589 = _550 ? _588 : _587;
    assign _586 = _145 == _545;
    assign _590 = _586 ? _589 : _549;
    assign _585 = _145 == _584;
    assign _592 = _585 ? _591 : _590;
    assign _583 = _145 == _582;
    assign _594 = _583 ? _593 : _592;
    assign _595 = _142 ? _594 : _549;
    assign _596 = _139 ? _549 : _595;
    assign _597 = _135 ? _596 : _549;
    assign _598 = _122 ? _597 : _549;
    assign _600 = _116 ? _599 : _598;
    assign _53 = _600;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _549 <= _547;
        else
            _549 <= _53;
    end
    assign _550 = ~ _549;
    assign _604 = _550 ? _601 : _603;
    assign _602 = _145 == _545;
    assign _605 = _602 ? _604 : _601;
    assign _606 = _142 ? _605 : _601;
    assign _607 = _139 ? _601 : _606;
    assign _608 = _135 ? _607 : _601;
    assign _609 = _122 ? _608 : _601;
    assign _610 = _116 ? _601 : _609;
    assign _54 = _610;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _541 <= _539;
        else
            _541 <= _54;
    end
    assign _611 = _541 | _538;
    assign _617 = _611 ? _616 : _614;
    assign _630 = _122 ? _629 : _617;
    assign _631 = _116 ? _617 : _630;
    assign _55 = _631;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _614 <= _612;
        else
            _614 <= _55;
    end
    assign _652 = _640 ? _651 : _650;
    assign _653 = _127 ? _652 : _650;
    assign _646 = _127 ? _645 : _644;
    assign _647 = _642 ? _646 : _643;
    assign _648 = _139 ? _647 : _640;
    assign _649 = _135 ? _648 : _640;
    assign _650 = _122 ? _649 : _640;
    assign _654 = _637 ? _653 : _650;
    assign _656 = _116 ? _655 : _654;
    assign _58 = _656;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _640 <= _638;
        else
            _640 <= _58;
    end
    assign _669 = _640 ? _668 : _667;
    assign _670 = _127 ? _669 : _667;
    assign _663 = _127 ? _662 : _661;
    assign _664 = _642 ? _663 : _660;
    assign _665 = _139 ? _664 : _659;
    assign _666 = _135 ? _665 : _659;
    assign _667 = _122 ? _666 : _659;
    assign _671 = _637 ? _670 : _667;
    assign _673 = _116 ? _672 : _671;
    assign _59 = _673;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _659 <= _657;
        else
            _659 <= _59;
    end
    assign _849 = _786[7:4];
    assign _795 = _786[3:0];
    assign _797 = { _795, _796 };
    assign _792 = _786[6:0];
    assign _794 = { _792, gnd };
    assign _798 = _127 ? _797 : _794;
    assign _707 = _704[7:0];
    assign _705 = _704[15:8];
    assign _700 = _78[7:0];
    assign _698 = _80[7:0];
    assign _694 = _674 == _693;
    assign _696 = _694 ? _84 : _695;
    assign _692 = _674 == _691;
    assign _697 = _692 ? _82 : _696;
    assign _690 = _674 == _689;
    assign _699 = _690 ? _698 : _697;
    assign _688 = _674 == _687;
    assign _701 = _688 ? _700 : _699;
    assign _686 = _674 == _685;
    assign _706 = _686 ? _705 : _701;
    assign _684 = _674 == _683;
    assign _708 = _684 ? _707 : _706;
    assign _682 = _674 == _681;
    assign _709 = _682 ? _67 : _708;
    assign _680 = _674 == _679;
    assign _710 = _680 ? _65 : _709;
    assign _678 = _674 == _677;
    assign _711 = _678 ? _63 : _710;
    assign _676 = _674 == _675;
    assign _712 = _676 ? _126 : _711;
    assign _61 = _712;
    assign _641 = _186[7:7];
    assign _642 = ~ _641;
    assign _788 = _642 ? _61 : _786;
    assign _63 = sys_status;
    assign _65 = pee0_status;
    assign _67 = pee1_status;
    assign _778 = _704[7:0];
    assign _69 = sram1_rdata;
    assign _71 = sram0_rdata;
    assign _714 = _186[1:1];
    assign _713 = _145 == _584;
    assign _715 = _713 ? _714 : _574;
    assign _716 = _142 ? _715 : _574;
    assign _717 = _139 ? _574 : _716;
    assign _718 = _135 ? _717 : _574;
    assign _719 = _122 ? _718 : _574;
    assign _720 = _116 ? _574 : _719;
    assign _72 = _720;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _574 <= _572;
        else
            _574 <= _72;
    end
    assign _747 = _574 ? _69 : _71;
    assign _724 = _186[1:1];
    assign _725 = _723 ? _724 : _721;
    assign _722 = _145 == _584;
    assign _726 = _722 ? _725 : _721;
    assign _727 = _142 ? _726 : _721;
    assign _728 = _139 ? _721 : _727;
    assign _729 = _135 ? _728 : _721;
    assign _730 = _122 ? _729 : _721;
    assign _731 = _116 ? _721 : _730;
    assign _73 = _731;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _532 <= _530;
        else
            _532 <= _73;
    end
    assign _734 = _186[1:1];
    assign _735 = ~ _734;
    assign _723 = _186[7:7];
    assign _736 = _723 ? _735 : _732;
    assign _733 = _145 == _584;
    assign _737 = _733 ? _736 : _732;
    assign _738 = _142 ? _737 : _732;
    assign _739 = _139 ? _732 : _738;
    assign _740 = _135 ? _739 : _732;
    assign _741 = _122 ? _740 : _732;
    assign _742 = _116 ? _732 : _741;
    assign _74 = _742;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _535 <= _533;
        else
            _535 <= _74;
    end
    assign _743 = _535 | _532;
    assign _75 = _743;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _746 <= _744;
        else
            _746 <= _75;
    end
    assign _748 = _746 ? _747 : _704;
    assign _76 = _748;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _704 <= _702;
        else
            _704 <= _76;
    end
    assign _776 = _704[15:8];
    assign _78 = pee0_pc;
    assign _774 = _78[7:0];
    assign _80 = pee1_pc;
    assign _772 = _80[7:0];
    assign _82 = pee0_rx_dout;
    assign _84 = pee1_rx_dout;
    assign _768 = _145 == _767;
    assign _770 = _768 ? _84 : _769;
    assign _766 = _145 == _765;
    assign _771 = _766 ? _82 : _770;
    assign _764 = _145 == _763;
    assign _773 = _764 ? _772 : _771;
    assign _762 = _145 == _761;
    assign _775 = _762 ? _774 : _773;
    assign _760 = _145 == _759;
    assign _777 = _760 ? _776 : _775;
    assign _758 = _145 == _757;
    assign _779 = _758 ? _778 : _777;
    assign _756 = _145 == _755;
    assign _780 = _756 ? _67 : _779;
    assign _754 = _145 == _753;
    assign _781 = _754 ? _65 : _780;
    assign _752 = _145 == _751;
    assign _782 = _752 ? _63 : _781;
    assign _750 = _145 == _749;
    assign _783 = _750 ? _126 : _782;
    assign _85 = _783;
    assign _787 = _142 ? _786 : _85;
    assign _789 = _139 ? _788 : _787;
    assign _790 = _135 ? _789 : _786;
    assign _791 = _122 ? _790 : _786;
    assign _799 = _637 ? _798 : _791;
    assign _800 = _116 ? _786 : _799;
    assign _86 = _800;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _786 <= _784;
        else
            _786 <= _86;
    end
    assign _847 = _786[7:7];
    assign _848 = { _846, _847, gnd };
    assign _850 = _127 ? _849 : _848;
    assign _636 = ~ _142;
    assign _834 = _139 ? _833 : _138;
    assign _134 = _130 == _133;
    assign _802 = _130 + _801;
    assign _804 = _135 ? _803 : _802;
    assign _805 = _122 ? _804 : _130;
    assign _807 = _116 ? _806 : _805;
    assign _87 = _807;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _130 <= _128;
        else
            _130 <= _87;
    end
    assign _132 = _130 == _131;
    assign _674 = _186[6:0];
    assign _808 = _139 ? _674 : _145;
    assign _809 = _135 ? _808 : _145;
    assign _810 = _122 ? _809 : _145;
    assign _811 = _116 ? _145 : _810;
    assign _88 = _811;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _145 <= _143;
        else
            _145 <= _88;
    end
    assign _826 = _145 == _825;
    assign _827 = _826 ? _186 : _126;
    assign _184 = _177[3:0];
    assign _185 = { _184, _181 };
    assign _90 = host_io_in;
    assign _91 = _90;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _814 <= _812;
        else
            _814 <= _91;
    end
    assign _92 = _814;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _817 <= _815;
        else
            _817 <= _92;
    end
    assign _93 = _817;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _181 <= _179;
        else
            _181 <= _93;
    end
    assign _182 = _181[0:0];
    assign _818 = _122 ? _186 : _177;
    assign _819 = _116 ? _177 : _818;
    assign _94 = _819;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _177 <= _175;
        else
            _177 <= _94;
    end
    assign _178 = _177[6:0];
    assign _183 = { _178, _182 };
    assign _186 = _127 ? _185 : _183;
    assign _820 = _186[7:7];
    assign _821 = _139 ? _820 : _142;
    assign _822 = _135 ? _821 : _142;
    assign _823 = _122 ? _822 : _142;
    assign _824 = _116 ? _142 : _823;
    assign _95 = _824;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _142 <= _140;
        else
            _142 <= _95;
    end
    assign _828 = _142 ? _827 : _126;
    assign _139 = ~ _138;
    assign _829 = _139 ? _126 : _828;
    assign _830 = _135 ? _829 : _126;
    assign _831 = _122 ? _830 : _126;
    assign _832 = _116 ? _126 : _831;
    assign _96 = _832;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _126 <= _124;
        else
            _126 <= _96;
    end
    assign _127 = _126[5:5];
    assign _135 = _127 ? _134 : _132;
    assign _835 = _135 ? _834 : _138;
    assign _120 = _119[2:1];
    assign _122 = _120 == _121;
    assign _836 = _122 ? _835 : _138;
    assign _838 = _116 ? _837 : _836;
    assign _97 = _838;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _138 <= _136;
        else
            _138 <= _97;
    end
    assign _99 = host_sclk;
    assign _839 = _119[1:0];
    assign _840 = { _839, _99 };
    assign _100 = _840;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _119 <= _117;
        else
            _119 <= _100;
    end
    assign _632 = _119[2:1];
    assign _634 = _632 == _633;
    assign _635 = _634 & _138;
    assign _637 = _635 & _636;
    assign _851 = _637 ? _850 : _845;
    assign _102 = rst_n;
    assign _104 = clk;
    assign _106 = host_cs_n;
    assign _841 = _113[1:0];
    assign _842 = { _841, _106 };
    assign _107 = _842;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _113 <= _110;
        else
            _113 <= _107;
    end
    assign _114 = _113[2:2];
    assign _115 = ~ _114;
    assign _116 = ~ _115;
    assign _852 = _116 ? _845 : _851;
    assign _108 = _852;
    always @(posedge _104 or negedge _102) begin
        if (_102 == 0)
            _845 <= _843;
        else
            _845 <= _108;
    end

    /* aliases */

    /* output assignments */
    assign host_io_out = _845;
    assign host_io_oe = _659;
    assign sys_ctrl = _126;
    assign sram_addr = _614;
    assign sram_wdata = _560;
    assign sram0_we = _541;
    assign sram1_we = _538;
    assign sram0_re = _535;
    assign sram1_re = _532;
    assign pee0_cfg = _514;
    assign pee0_clkdiv = _496;
    assign pee0_lut_cfg = _486;
    assign pee0_codec_ext = _475;
    assign pee0_crc_width_ext = _464;
    assign pee0_io_ext = _453;
    assign pee0_crc_poly = _417;
    assign pee0_crc_seed = _382;
    assign pee0_tx_din = _373;
    assign pee0_tx_push = _370;
    assign pee0_rx_pop = _357;
    assign pee1_cfg = _329;
    assign pee1_clkdiv = _311;
    assign pee1_lut_cfg = _300;
    assign pee1_codec_ext = _289;
    assign pee1_crc_width_ext = _278;
    assign pee1_io_ext = _267;
    assign pee1_crc_poly = _231;
    assign pee1_crc_seed = _195;
    assign pee1_tx_din = _173;
    assign pee1_tx_push = _170;
    assign pee1_rx_pop = _157;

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
    wire [3:0] _234;
    wire [7:0] _235;
    wire [3:0] _240;
    wire [1:0] _239;
    wire [1:0] _237;
    wire [7:0] _241;
    wire _327;
    wire [2:0] _326;
    wire [5:0] _236;
    wire [2:0] _325;
    wire [7:0] _242;
    wire [7:0] _3;
    wire _230;
    wire _225;
    wire [7:0] _224;
    wire _215;
    wire _216;
    wire [1:0] _233;
    wire [1:0] _4;
    wire _213;
    wire _214;
    wire _217;
    wire _210 = 1'b0;
    wire _209 = 1'b0;
    wire _208;
    reg _211;
    wire _207;
    wire [1:0] _212;
    wire _205;
    wire _204;
    wire _203;
    wire _202;
    wire _201;
    wire _200;
    wire _199;
    wire _198;
    wire _197;
    wire _196;
    wire [7:0] _194;
    wire [3:0] _195;
    reg _206;
    wire [1:0] _192;
    wire [7:0] _193;
    wire [31:0] _191;
    wire [31:0] _190;
    wire [7:0] _189;
    wire [7:0] _188;
    wire [7:0] _187;
    wire [15:0] _186;
    wire [15:0] _185;
    wire _184;
    wire _182;
    wire [15:0] _5;
    wire [15:0] _265 = 16'b0000000000000000;
    wire [15:0] _264 = 16'b0000000000000000;
    wire [8:0] _263 = 9'b000000000;
    wire [15:0] _262 = 16'b1111111111111111;
    wire [15:0] _243;
    wire [15:0] _6;
    wire [15:0] _261;
    wire [8:0] _244;
    wire [8:0] _7;
    wire [8:0] _245;
    wire [8:0] _8;
    wire [8:0] _257;
    wire [8:0] _259;
    wire _254;
    wire _252;
    wire _246;
    wire _9;
    wire _253;
    wire _255;
    wire _250;
    wire _247;
    wire _10;
    wire _248;
    wire _11;
    wire _249;
    wire _251;
    wire _256;
    wire [15:0] _267;
    wire [15:0] _12;
    wire [15:0] _13;
    wire _274;
    wire _273;
    wire _272;
    wire _270;
    wire [2:0] _268 = 3'b000;
    wire [7:0] _275;
    wire [7:0] _14;
    wire _282;
    wire _281;
    wire _280;
    wire _278;
    wire [2:0] _276 = 3'b000;
    wire [7:0] _283;
    wire [7:0] _15;
    wire [8:0] _269;
    wire [8:0] _16;
    wire [8:0] _277;
    wire [8:0] _17;
    wire _81;
    wire _80;
    wire [1:0] _74 = 2'b00;
    wire [1:0] _73;
    wire _75;
    wire _79;
    wire _271;
    wire _18;
    wire _279;
    wire _19;
    wire _65;
    wire _284;
    wire _20;
    wire [7:0] _285;
    wire [7:0] _21;
    wire _170;
    wire _168;
    wire _286;
    wire _22;
    wire [7:0] _287;
    wire [7:0] _23;
    wire [7:0] _220;
    wire [7:0] _221;
    wire _167;
    wire _219;
    wire _218;
    wire [9:0] _223;
    wire _288;
    wire _24;
    wire _165;
    wire _289;
    wire _25;
    wire _163;
    wire _162;
    wire _164;
    wire _166;
    wire _169;
    wire _171;
    wire _172;
    wire _161;
    wire _173;
    wire [7:0] _290;
    wire [7:0] _26;
    wire _291;
    wire _27;
    wire _160;
    wire [9:0] _175;
    wire _176;
    wire _159;
    wire _292;
    wire _28;
    wire [7:0] _293;
    wire [7:0] _29;
    wire [7:0] _154;
    wire [7:0] _155;
    wire _149;
    wire _150;
    wire _147;
    wire _148;
    wire _151;
    wire _145;
    wire _142;
    wire _294;
    wire _30;
    wire _140;
    wire _144;
    wire _227;
    wire [7:0] _295;
    wire [7:0] _31;
    wire _296;
    wire _32;
    wire _226;
    wire [9:0] _229;
    wire _297;
    wire _33;
    wire _138;
    wire _137;
    wire _139;
    wire _141;
    wire _143;
    wire _146;
    wire _152;
    wire _136;
    wire _153;
    wire _135;
    wire [9:0] _157;
    wire [7:0] _158;
    wire _132;
    wire _133;
    wire [1:0] _179;
    wire [1:0] _34;
    wire _130;
    wire _131;
    wire _134;
    wire [1:0] _77 = 2'b00;
    wire [1:0] _76;
    wire _78;
    wire _127 = 1'b0;
    wire _126 = 1'b0;
    wire _125;
    reg _128;
    wire _124;
    wire [1:0] _129;
    wire _121;
    wire _120;
    wire _119;
    wire _118;
    wire _117;
    wire _116;
    wire _115;
    wire _114;
    wire _113;
    wire _112;
    wire [7:0] _110;
    wire [3:0] _111;
    reg _123;
    wire [2:0] _108;
    wire [5:0] _105 = 6'b000000;
    wire [5:0] _104 = 6'b000000;
    wire [5:0] _102 = 6'b000000;
    wire [5:0] _101 = 6'b000000;
    wire [5:0] _100;
    reg [5:0] _103;
    reg [5:0] _106;
    wire [2:0] _107;
    wire [3:0] _71 = 4'b0000;
    wire [3:0] _70 = 4'b0000;
    wire [3:0] _68 = 4'b0000;
    wire [3:0] _67 = 4'b0000;
    wire [3:0] _66;
    reg [3:0] _69;
    reg [3:0] _72;
    wire [1:0] _99;
    wire [7:0] _109;
    wire [15:0] _318 = 16'b0000000000000000;
    wire [15:0] _317 = 16'b0000000000000000;
    wire [8:0] _316 = 9'b000000000;
    wire gnd = 1'b0;
    wire [15:0] _315 = 16'b1111111111111111;
    wire [15:0] _260;
    wire [15:0] _298;
    wire [15:0] _35;
    wire [15:0] _314;
    wire [8:0] _258;
    wire [8:0] _299;
    wire [8:0] _36;
    wire [8:0] _300;
    wire [8:0] _37;
    wire [8:0] _312;
    wire [8:0] _313;
    wire _309;
    wire _307;
    wire _301;
    wire _38;
    wire _308;
    wire _310;
    wire _305;
    wire _302;
    wire _39;
    wire _303;
    wire _40;
    wire _304;
    wire _306;
    wire _311;
    wire [15:0] _320;
    wire [15:0] _41;
    wire [31:0] _98;
    wire [31:0] _97;
    wire [7:0] _96;
    wire [7:0] _95;
    wire [7:0] _94;
    wire [15:0] _93;
    wire [15:0] _92;
    wire _91;
    wire _88;
    wire _89;
    wire _86;
    wire _87;
    wire _90;
    wire [76:0] _178;
    wire _321;
    wire _42;
    wire [7:0] _82;
    wire [7:0] _44;
    wire [3:0] _64;
    wire _63;
    wire _61;
    wire [7:0] _46;
    wire _60;
    wire _62;
    wire [320:0] _84;
    wire [7:0] _85;
    wire _180;
    wire _48;
    wire _181;
    wire _183;
    wire [1:0] _56 = 2'b00;
    wire [1:0] _55 = 2'b00;
    wire _50;
    wire vdd = 1'b1;
    wire _322;
    wire [1:0] _323;
    wire [1:0] _51;
    reg [1:0] _58;
    wire _59;
    wire _53;
    wire [76:0] _232;
    wire [5:0] _238;
    wire _324;
    wire [7:0] _328;

    /* logic */
    assign _234 = _84[7:4];
    assign _235 = { _179, _233, _234 };
    assign _240 = _84[3:0];
    assign _239 = _238[5:4];
    assign _237 = _236[5:4];
    assign _241 = { _237, _239, _240 };
    assign _327 = _284 | _321;
    assign _326 = _238[2:0];
    assign _236 = _178[42:37];
    assign _325 = _236[2:0];
    assign _242 = _178[62:55];
    assign _3 = _242;
    assign _230 = _229[9:9];
    assign _225 = _223[8:8];
    assign _224 = _223[7:0];
    assign _215 = _72[0:0];
    assign _216 = ~ _215;
    assign _233 = _232[44:43];
    assign _4 = _233;
    assign _213 = _4[0:0];
    assign _214 = ~ _213;
    assign _217 = _214 & _216;
    assign _208 = _106[0:0];
    always @(posedge _53 or negedge _59) begin
        if (_59 == 0)
            _211 <= _209;
        else
            _211 <= _208;
    end
    assign _207 = _106[0:0];
    assign _212 = { _207, _211 };
    assign _205 = _72[3:3];
    assign _204 = _72[2:2];
    assign _203 = _72[1:1];
    assign _202 = _72[0:0];
    assign _201 = _106[5:5];
    assign _200 = _106[4:4];
    assign _199 = _106[3:3];
    assign _198 = _106[2:2];
    assign _197 = _106[1:1];
    assign _196 = _106[0:0];
    assign _194 = _84[108:101];
    assign _195 = _194[3:0];
    always @* begin
        case (_195)
        0: _206 <= _196;
        1: _206 <= _197;
        2: _206 <= _198;
        3: _206 <= _199;
        4: _206 <= _200;
        5: _206 <= _201;
        6: _206 <= _202;
        7: _206 <= _203;
        8: _206 <= _204;
        9: _206 <= _205;
        10: _206 <= gnd;
        11: _206 <= gnd;
        12: _206 <= gnd;
        13: _206 <= gnd;
        14: _206 <= gnd;
        default: _206 <= gnd;
        endcase
    end
    assign _192 = _72[1:0];
    assign _193 = { _192, _106 };
    assign _191 = _84[172:141];
    assign _190 = _84[140:109];
    assign _189 = _84[100:93];
    assign _188 = _84[92:85];
    assign _187 = _84[84:77];
    assign _186 = _84[76:61];
    assign _185 = _84[60:45];
    assign _184 = _85[2:2];
    assign _182 = ~ _88;
    assign _5 = _41;
    assign _243 = _232[36:21];
    assign _6 = _243;
    assign _261 = _88 ? _260 : _6;
    assign _244 = _232[20:12];
    assign _7 = _244;
    assign _245 = _232[9:1];
    assign _8 = _245;
    assign _257 = _11 ? _7 : _8;
    assign _259 = _88 ? _258 : _257;
    assign _254 = _84[43:43];
    assign _252 = ~ _10;
    assign _246 = _232[0:0];
    assign _9 = _246;
    assign _253 = _11 ? _252 : _9;
    assign _255 = _88 ? _254 : _253;
    assign _250 = _84[41:41];
    assign _247 = _232[11:11];
    assign _10 = _247;
    assign _248 = _232[10:10];
    assign _11 = _248;
    assign _249 = _11 & _10;
    assign _251 = _88 ? _250 : _249;
    assign _256 = _251 | _255;
    RM_IHPSG13_1P_512x16_c2_bm_bist
        u_sram0
        ( .A_CLK(_53), .A_MEN(_256), .A_WEN(_251), .A_REN(_255), .A_ADDR(_259), .A_DIN(_261), .A_DLY(vdd), .A_BM(_262), .A_BIST_CLK(gnd), .A_BIST_EN(gnd), .A_BIST_MEN(gnd), .A_BIST_WEN(gnd), .A_BIST_REN(gnd), .A_BIST_ADDR(_263), .A_BIST_DIN(_264), .A_BIST_BM(_265), .A_DOUT(_267[15:0]) );
    assign _12 = _267;
    assign _13 = _12;
    assign _274 = _178[65:65];
    assign _273 = _178[66:66];
    assign _272 = _178[67:67];
    assign _270 = _269[8:8];
    assign _275 = { _268, _270, _271, _272, _273, _274 };
    assign _14 = _275;
    assign _282 = _232[65:65];
    assign _281 = _232[66:66];
    assign _280 = _232[67:67];
    assign _278 = _277[8:8];
    assign _283 = { _276, _278, _279, _280, _281, _282 };
    assign _15 = _283;
    assign _269 = _178[76:68];
    assign _16 = _269;
    assign _277 = _232[76:68];
    assign _17 = _277;
    assign _81 = ~ _33;
    assign _80 = ~ _25;
    assign _73 = _72[1:0];
    assign _75 = _73 == _74;
    assign _79 = _75 | _78;
    assign _271 = _178[64:64];
    assign _18 = _271;
    assign _279 = _232[64:64];
    assign _19 = _279;
    assign _65 = _19 | _18;
    assign _284 = _232[63:63];
    assign _20 = _284;
    assign _285 = _232[62:55];
    assign _21 = _285;
    assign _170 = ~ _161;
    assign _168 = ~ _167;
    assign _286 = _232[45:45];
    assign _22 = _286;
    assign _287 = _175[7:0];
    assign _23 = _287;
    assign _220 = _84[180:173];
    assign _221 = _172 ? _23 : _220;
    assign _167 = _84[181:181];
    assign _219 = _167 | _172;
    assign _218 = _85[2:2];
    jpe_fifo
        u_pee0_tx_fifo
        ( .clk(_53), .rst_n(_59), .clear(_218), .push(_219), .din(_221), .pop(_22), .full(_223[9:9]), .empty(_223[8:8]), .dout(_223[7:0]) );
    assign _288 = _223[9:9];
    assign _24 = _288;
    assign _165 = ~ _24;
    assign _289 = _175[8:8];
    assign _25 = _289;
    assign _163 = ~ _25;
    assign _162 = _85[7:7];
    assign _164 = _162 & _163;
    assign _166 = _164 & _165;
    assign _169 = _166 & _168;
    assign _171 = _169 & _170;
    assign _172 = _171 & _151;
    assign _161 = _84[320:320];
    assign _173 = _161 | _172;
    assign _290 = _178[53:46];
    assign _26 = _290;
    assign _291 = _178[54:54];
    assign _27 = _291;
    assign _160 = _85[3:3];
    jpe_fifo
        u_pee1_rx_fifo
        ( .clk(_53), .rst_n(_59), .clear(_160), .push(_27), .din(_26), .pop(_173), .full(_175[9:9]), .empty(_175[8:8]), .dout(_175[7:0]) );
    assign _176 = _175[9:9];
    assign _159 = _157[8:8];
    assign _292 = _178[45:45];
    assign _28 = _292;
    assign _293 = _229[7:0];
    assign _29 = _293;
    assign _154 = _84[318:311];
    assign _155 = _152 ? _29 : _154;
    assign _149 = _85[3:3];
    assign _150 = ~ _149;
    assign _147 = _85[2:2];
    assign _148 = ~ _147;
    assign _151 = _148 & _150;
    assign _145 = ~ _144;
    assign _142 = ~ _136;
    assign _294 = _157[9:9];
    assign _30 = _294;
    assign _140 = ~ _30;
    assign _144 = _84[182:182];
    assign _227 = _144 | _152;
    assign _295 = _232[53:46];
    assign _31 = _295;
    assign _296 = _232[54:54];
    assign _32 = _296;
    assign _226 = _85[2:2];
    jpe_fifo
        u_pee0_rx_fifo
        ( .clk(_53), .rst_n(_59), .clear(_226), .push(_32), .din(_31), .pop(_227), .full(_229[9:9]), .empty(_229[8:8]), .dout(_229[7:0]) );
    assign _297 = _229[8:8];
    assign _33 = _297;
    assign _138 = ~ _33;
    assign _137 = _85[6:6];
    assign _139 = _137 & _138;
    assign _141 = _139 & _140;
    assign _143 = _141 & _142;
    assign _146 = _143 & _145;
    assign _152 = _146 & _151;
    assign _136 = _84[319:319];
    assign _153 = _136 | _152;
    assign _135 = _85[3:3];
    jpe_fifo
        u_pee1_tx_fifo
        ( .clk(_53), .rst_n(_59), .clear(_135), .push(_153), .din(_155), .pop(_28), .full(_157[9:9]), .empty(_157[8:8]), .dout(_157[7:0]) );
    assign _158 = _157[7:0];
    assign _132 = _72[2:2];
    assign _133 = ~ _132;
    assign _179 = _178[44:43];
    assign _34 = _179;
    assign _130 = _34[0:0];
    assign _131 = ~ _130;
    assign _134 = _131 & _133;
    assign _76 = _72[3:2];
    assign _78 = _76 == _77;
    assign _125 = _106[3:3];
    always @(posedge _53 or negedge _59) begin
        if (_59 == 0)
            _128 <= _126;
        else
            _128 <= _125;
    end
    assign _124 = _106[3:3];
    assign _129 = { _124, _128 };
    assign _121 = _72[1:1];
    assign _120 = _72[0:0];
    assign _119 = _72[3:3];
    assign _118 = _72[2:2];
    assign _117 = _106[2:2];
    assign _116 = _106[1:1];
    assign _115 = _106[0:0];
    assign _114 = _106[5:5];
    assign _113 = _106[4:4];
    assign _112 = _106[3:3];
    assign _110 = _84[246:239];
    assign _111 = _110[3:0];
    always @* begin
        case (_111)
        0: _123 <= _112;
        1: _123 <= _113;
        2: _123 <= _114;
        3: _123 <= _115;
        4: _123 <= _116;
        5: _123 <= _117;
        6: _123 <= _118;
        7: _123 <= _119;
        8: _123 <= _120;
        9: _123 <= _121;
        10: _123 <= gnd;
        11: _123 <= gnd;
        12: _123 <= gnd;
        13: _123 <= gnd;
        14: _123 <= gnd;
        default: _123 <= gnd;
        endcase
    end
    assign _108 = _106[5:3];
    assign _100 = _46[7:2];
    always @(posedge _53 or negedge _59) begin
        if (_59 == 0)
            _103 <= _101;
        else
            _103 <= _100;
    end
    always @(posedge _53 or negedge _59) begin
        if (_59 == 0)
            _106 <= _104;
        else
            _106 <= _103;
    end
    assign _107 = _106[2:0];
    assign _66 = _44[7:4];
    always @(posedge _53 or negedge _59) begin
        if (_59 == 0)
            _69 <= _67;
        else
            _69 <= _66;
    end
    always @(posedge _53 or negedge _59) begin
        if (_59 == 0)
            _72 <= _70;
        else
            _72 <= _69;
    end
    assign _99 = _72[3:2];
    assign _109 = { _99, _107, _108 };
    assign _260 = _84[40:25];
    assign _298 = _178[36:21];
    assign _35 = _298;
    assign _314 = _88 ? _260 : _35;
    assign _258 = _84[24:16];
    assign _299 = _178[20:12];
    assign _36 = _299;
    assign _300 = _178[9:1];
    assign _37 = _300;
    assign _312 = _40 ? _36 : _37;
    assign _313 = _88 ? _258 : _312;
    assign _309 = _84[44:44];
    assign _307 = ~ _39;
    assign _301 = _178[0:0];
    assign _38 = _301;
    assign _308 = _40 ? _307 : _38;
    assign _310 = _88 ? _309 : _308;
    assign _305 = _84[42:42];
    assign _302 = _178[11:11];
    assign _39 = _302;
    assign _303 = _178[10:10];
    assign _40 = _303;
    assign _304 = _40 & _39;
    assign _306 = _88 ? _305 : _304;
    assign _311 = _306 | _310;
    RM_IHPSG13_1P_512x16_c2_bm_bist
        u_sram1
        ( .A_CLK(_53), .A_MEN(_311), .A_WEN(_306), .A_REN(_310), .A_ADDR(_313), .A_DIN(_314), .A_DLY(vdd), .A_BM(_315), .A_BIST_CLK(gnd), .A_BIST_EN(gnd), .A_BIST_MEN(gnd), .A_BIST_WEN(gnd), .A_BIST_REN(gnd), .A_BIST_ADDR(_316), .A_BIST_DIN(_317), .A_BIST_BM(_318), .A_DOUT(_320[15:0]) );
    assign _41 = _320;
    assign _98 = _84[310:279];
    assign _97 = _84[278:247];
    assign _96 = _84[238:231];
    assign _95 = _84[230:223];
    assign _94 = _84[222:215];
    assign _93 = _84[214:199];
    assign _92 = _84[198:183];
    assign _91 = _85[3:3];
    assign _88 = _85[4:4];
    assign _89 = ~ _88;
    assign _86 = _85[1:1];
    assign _87 = _48 & _86;
    assign _90 = _87 & _89;
    jpe_pee
        u_pee1
        ( .clk(_53), .rst_n(_59), .run_en(_90), .soft_rst(_91), .cfg_reg(_92), .clkdiv_inc(_93), .lut_cfg(_94), .codec_ext(_95), .crc_width_ext(_96), .crc_poly(_97), .crc_seed(_98), .sram_dout(_41), .pins_in(_109), .rx_pin_in(_123), .rx_hist_pair(_129), .se0_detect(_78), .bus_collision(_134), .tx_fifo_dout(_158), .tx_fifo_empty(_159), .rx_fifo_full(_176), .mbox_in(_21), .pc_dbg(_178[76:68]), .bad_exec_sticky(_178[67:67]), .rx_overrun(_178[66:66]), .tx_underrun(_178[65:65]), .stack_ovf(_178[64:64]), .irq_out(_178[63:63]), .mbox_out(_178[62:55]), .rx_fifo_push(_178[54:54]), .rx_fifo_din(_178[53:46]), .tx_fifo_pop(_178[45:45]), .pins_oe(_178[44:43]), .pins_out(_178[42:37]), .sram_data_wdata(_178[36:21]), .sram_data_addr(_178[20:12]), .sram_data_we(_178[11:11]), .sram_data_req(_178[10:10]), .sram_addr(_178[9:1]), .sram_ren(_178[0:0]) );
    assign _321 = _178[63:63];
    assign _42 = _321;
    assign _82 = { _42, _20, _65, _79, _80, _81, _30, _24 };
    assign _44 = uio_in;
    assign _64 = _44[3:0];
    assign _63 = _46[1:1];
    assign _61 = ~ _48;
    assign _46 = ui_in;
    assign _60 = _46[0:0];
    assign _62 = _60 | _61;
    jpe_host
        u_host
        ( .clk(_53), .rst_n(_59), .host_cs_n(_62), .host_sclk(_63), .host_io_in(_64), .sys_status(_82), .pee0_pc(_17), .pee1_pc(_16), .pee0_status(_15), .pee1_status(_14), .sram0_rdata(_13), .sram1_rdata(_5), .pee0_rx_dout(_29), .pee1_rx_dout(_23), .pee1_rx_pop(_84[320:320]), .pee1_tx_push(_84[319:319]), .pee1_tx_din(_84[318:311]), .pee1_crc_seed(_84[310:279]), .pee1_crc_poly(_84[278:247]), .pee1_io_ext(_84[246:239]), .pee1_crc_width_ext(_84[238:231]), .pee1_codec_ext(_84[230:223]), .pee1_lut_cfg(_84[222:215]), .pee1_clkdiv(_84[214:199]), .pee1_cfg(_84[198:183]), .pee0_rx_pop(_84[182:182]), .pee0_tx_push(_84[181:181]), .pee0_tx_din(_84[180:173]), .pee0_crc_seed(_84[172:141]), .pee0_crc_poly(_84[140:109]), .pee0_io_ext(_84[108:101]), .pee0_crc_width_ext(_84[100:93]), .pee0_codec_ext(_84[92:85]), .pee0_lut_cfg(_84[84:77]), .pee0_clkdiv(_84[76:61]), .pee0_cfg(_84[60:45]), .sram1_re(_84[44:44]), .sram0_re(_84[43:43]), .sram1_we(_84[42:42]), .sram0_we(_84[41:41]), .sram_wdata(_84[40:25]), .sram_addr(_84[24:16]), .sys_ctrl(_84[15:8]), .host_io_oe(_84[7:4]), .host_io_out(_84[3:0]) );
    assign _85 = _84[15:8];
    assign _180 = _85[0:0];
    assign _48 = ena;
    assign _181 = _48 & _180;
    assign _183 = _181 & _182;
    assign _50 = rst_n;
    assign _322 = _58[0:0];
    assign _323 = { _322, vdd };
    assign _51 = _323;
    always @(posedge _53 or negedge _50) begin
        if (_50 == 0)
            _58 <= _55;
        else
            _58 <= _51;
    end
    assign _59 = _58[1:1];
    assign _53 = clk;
    jpe_pee
        u_pee0
        ( .clk(_53), .rst_n(_59), .run_en(_183), .soft_rst(_184), .cfg_reg(_185), .clkdiv_inc(_186), .lut_cfg(_187), .codec_ext(_188), .crc_width_ext(_189), .crc_poly(_190), .crc_seed(_191), .sram_dout(_12), .pins_in(_193), .rx_pin_in(_206), .rx_hist_pair(_212), .se0_detect(_75), .bus_collision(_217), .tx_fifo_dout(_224), .tx_fifo_empty(_225), .rx_fifo_full(_230), .mbox_in(_3), .pc_dbg(_232[76:68]), .bad_exec_sticky(_232[67:67]), .rx_overrun(_232[66:66]), .tx_underrun(_232[65:65]), .stack_ovf(_232[64:64]), .irq_out(_232[63:63]), .mbox_out(_232[62:55]), .rx_fifo_push(_232[54:54]), .rx_fifo_din(_232[53:46]), .tx_fifo_pop(_232[45:45]), .pins_oe(_232[44:43]), .pins_out(_232[42:37]), .sram_data_wdata(_232[36:21]), .sram_data_addr(_232[20:12]), .sram_data_we(_232[11:11]), .sram_data_req(_232[10:10]), .sram_addr(_232[9:1]), .sram_ren(_232[0:0]) );
    assign _238 = _232[42:37];
    assign _324 = _238[3:3];
    assign _328 = { _324, _325, _326, _327 };

    /* aliases */

    /* output assignments */
    assign uo_out = _328;
    assign uio_out = _241;
    assign uio_oe = _235;

endmodule
