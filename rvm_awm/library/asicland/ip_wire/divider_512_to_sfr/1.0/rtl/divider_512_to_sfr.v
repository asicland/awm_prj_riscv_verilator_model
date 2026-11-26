module divider_512_to_sfr #(
    parameter integer bit_ck_en_clk_HCLK_sram = 0,
    parameter integer bit_ck_en_clk_HCLK_radar = 0,
    parameter integer bit_ck_en_clk_hclk_dma = 0,
    parameter integer bit_ck_en_clk_hclk_quad_spi = 0,
    parameter integer bit_ck_en_clk_hclk_can = 0,
    parameter integer bit_ck_en_clk_can_clock = 0,
    parameter integer bit_ck_en_clk_can_timer = 0,
    parameter integer bit_ck_en_clk_pclk_gpio0 = 0,
    parameter integer bit_ck_en_clk_spi_clock_quad_spi = 0,
    parameter integer bit_ck_en_clk_spi_clock_spi0 = 0,
    parameter integer bit_ck_en_clk_pclk_spi0 = 0,
    parameter integer bit_ck_en_clk_PCLK_timer0 = 0,
    parameter integer bit_ck_en_clk_PCLKG_timer0 = 0,
    parameter integer bit_ck_en_clk_EXTIN_timer0 = 0,
    parameter integer bit_ck_en_clk_PCLK_timer1 = 0,
    parameter integer bit_ck_en_clk_PCLKG_timer1 = 0,
    parameter integer bit_ck_en_clk_EXTIN_timer1 = 0,
    parameter integer bit_ck_en_clk_uclk_uart0 = 0,
    parameter integer bit_ck_en_clk_pclk_uart0 = 0,
    parameter integer bit_ck_en_clk_PCLK_wdt = 0,
    parameter integer bit_ck_en_clk_WDOGCLK_wdt = 0,
    parameter integer bit_ck_en_clk_HCLK_apb_ss_bus = 0,
    parameter integer bit_ck_en_ext_GPIO0 = 0,
    parameter integer bit_swrstn_ahb_radar = 0,
    parameter integer bit_swrstn_ahb_can = 0,
    parameter integer bit_swrstn_can = 0,
    parameter integer bit_swrstn_can_timer = 0,
    parameter integer bit_swrstn_apb_gpio0 = 0,
    parameter integer bit_swrstn_spi0 = 0,
    parameter integer bit_swrstn_apb_spi0 = 0,
    parameter integer bit_swrstn_apb_timer0 = 0,
    parameter integer bit_swrstn_apb_timer1 = 0,
    parameter integer bit_swrstn_uart0 = 0,
    parameter integer bit_swrstn_apb_uart0 = 0,
    parameter integer bit_swrstn_apb_wdt = 0,
    parameter integer bit_swrstn_WDOGCLK_wdt = 0,
    parameter integer bit_iopad_DS_ext_rstn = 0,
    parameter integer bit_iopad_DS_boot_mode = 0,
    parameter integer bit_iopad_DS_spi_clk_quad_spi = 0,
    parameter integer bit_iopad_DS_spi_cs_n_quad_spi = 0,
    parameter integer bit_iopad_DS_spi_miso_quad_spi = 0,
    parameter integer bit_iopad_DS_spi_mosi_quad_spi = 0,
    parameter integer bit_iopad_DS_spi_hold_n_quad_spi = 0,
    parameter integer bit_iopad_DS_spi_wp_n_quad_spi = 0,
    parameter integer bit_iopad_DS_gpio0_00 = 0,
    parameter integer bit_iopad_DS_gpio0_01 = 0,
    parameter integer bit_iopad_DS_gpio0_02 = 0,
    parameter integer bit_iopad_DS_uart_sin_uart0 = 0,
    parameter integer bit_iopad_DS_uart_sout_uart0 = 0,
    parameter integer bit_iopad_DS_SWCLKTCK_cm3 = 0,
    parameter integer bit_iopad_DS_SWDIO_cm3 = 0,
    parameter integer bit_iopad_DS_can_rxd_can = 0,
    parameter integer bit_iopad_DS_can_txd_can = 0,
    parameter integer bit_opad_DS_can_stby_can = 0
) (
    input  wire bit0,
    input  wire bit1,
    input  wire bit2,
    input  wire bit3,
    input  wire bit4,
    input  wire bit5,
    input  wire bit6,
    input  wire bit7,
    input  wire bit8,
    input  wire bit9,
    input  wire bit10,
    input  wire bit11,
    input  wire bit12,
    input  wire bit13,
    input  wire bit14,
    input  wire bit15,
    input  wire bit16,
    input  wire bit17,
    input  wire bit18,
    input  wire bit19,
    input  wire bit20,
    input  wire bit21,
    input  wire bit22,
    input  wire bit23,
    input  wire bit24,
    input  wire bit25,
    input  wire bit26,
    input  wire bit27,
    input  wire bit28,
    input  wire bit29,
    input  wire bit30,
    input  wire bit31,
    input  wire bit32,
    input  wire bit33,
    input  wire bit34,
    input  wire bit35,
    input  wire bit36,
    input  wire bit37,
    input  wire bit38,
    input  wire bit39,
    input  wire bit40,
    input  wire bit41,
    input  wire bit42,
    input  wire bit43,
    input  wire bit44,
    input  wire bit45,
    input  wire bit46,
    input  wire bit47,
    input  wire bit48,
    input  wire bit49,
    input  wire bit50,
    input  wire bit51,
    input  wire bit52,
    input  wire bit53,
    input  wire bit54,
    input  wire bit55,
    input  wire bit56,
    input  wire bit57,
    input  wire bit58,
    input  wire bit59,
    input  wire bit60,
    input  wire bit61,
    input  wire bit62,
    input  wire bit63,
    input  wire bit64,
    input  wire bit65,
    input  wire bit66,
    input  wire bit67,
    input  wire bit68,
    input  wire bit69,
    input  wire bit70,
    input  wire bit71,
    input  wire bit72,
    input  wire bit73,
    input  wire bit74,
    input  wire bit75,
    input  wire bit76,
    input  wire bit77,
    input  wire bit78,
    input  wire bit79,
    input  wire bit80,
    input  wire bit81,
    input  wire bit82,
    input  wire bit83,
    input  wire bit84,
    input  wire bit85,
    input  wire bit86,
    input  wire bit87,
    input  wire bit88,
    input  wire bit89,
    input  wire bit90,
    input  wire bit91,
    input  wire bit92,
    input  wire bit93,
    input  wire bit94,
    input  wire bit95,
    input  wire bit96,
    input  wire bit97,
    input  wire bit98,
    input  wire bit99,
    input  wire bit100,
    input  wire bit101,
    input  wire bit102,
    input  wire bit103,
    input  wire bit104,
    input  wire bit105,
    input  wire bit106,
    input  wire bit107,
    input  wire bit108,
    input  wire bit109,
    input  wire bit110,
    input  wire bit111,
    input  wire bit112,
    input  wire bit113,
    input  wire bit114,
    input  wire bit115,
    input  wire bit116,
    input  wire bit117,
    input  wire bit118,
    input  wire bit119,
    input  wire bit120,
    input  wire bit121,
    input  wire bit122,
    input  wire bit123,
    input  wire bit124,
    input  wire bit125,
    input  wire bit126,
    input  wire bit127,
    input  wire bit128,
    input  wire bit129,
    input  wire bit130,
    input  wire bit131,
    input  wire bit132,
    input  wire bit133,
    input  wire bit134,
    input  wire bit135,
    input  wire bit136,
    input  wire bit137,
    input  wire bit138,
    input  wire bit139,
    input  wire bit140,
    input  wire bit141,
    input  wire bit142,
    input  wire bit143,
    input  wire bit144,
    input  wire bit145,
    input  wire bit146,
    input  wire bit147,
    input  wire bit148,
    input  wire bit149,
    input  wire bit150,
    input  wire bit151,
    input  wire bit152,
    input  wire bit153,
    input  wire bit154,
    input  wire bit155,
    input  wire bit156,
    input  wire bit157,
    input  wire bit158,
    input  wire bit159,
    input  wire bit160,
    input  wire bit161,
    input  wire bit162,
    input  wire bit163,
    input  wire bit164,
    input  wire bit165,
    input  wire bit166,
    input  wire bit167,
    input  wire bit168,
    input  wire bit169,
    input  wire bit170,
    input  wire bit171,
    input  wire bit172,
    input  wire bit173,
    input  wire bit174,
    input  wire bit175,
    input  wire bit176,
    input  wire bit177,
    input  wire bit178,
    input  wire bit179,
    input  wire bit180,
    input  wire bit181,
    input  wire bit182,
    input  wire bit183,
    input  wire bit184,
    input  wire bit185,
    input  wire bit186,
    input  wire bit187,
    input  wire bit188,
    input  wire bit189,
    input  wire bit190,
    input  wire bit191,
    input  wire bit192,
    input  wire bit193,
    input  wire bit194,
    input  wire bit195,
    input  wire bit196,
    input  wire bit197,
    input  wire bit198,
    input  wire bit199,
    input  wire bit200,
    input  wire bit201,
    input  wire bit202,
    input  wire bit203,
    input  wire bit204,
    input  wire bit205,
    input  wire bit206,
    input  wire bit207,
    input  wire bit208,
    input  wire bit209,
    input  wire bit210,
    input  wire bit211,
    input  wire bit212,
    input  wire bit213,
    input  wire bit214,
    input  wire bit215,
    input  wire bit216,
    input  wire bit217,
    input  wire bit218,
    input  wire bit219,
    input  wire bit220,
    input  wire bit221,
    input  wire bit222,
    input  wire bit223,
    input  wire bit224,
    input  wire bit225,
    input  wire bit226,
    input  wire bit227,
    input  wire bit228,
    input  wire bit229,
    input  wire bit230,
    input  wire bit231,
    input  wire bit232,
    input  wire bit233,
    input  wire bit234,
    input  wire bit235,
    input  wire bit236,
    input  wire bit237,
    input  wire bit238,
    input  wire bit239,
    input  wire bit240,
    input  wire bit241,
    input  wire bit242,
    input  wire bit243,
    input  wire bit244,
    input  wire bit245,
    input  wire bit246,
    input  wire bit247,
    input  wire bit248,
    input  wire bit249,
    input  wire bit250,
    input  wire bit251,
    input  wire bit252,
    input  wire bit253,
    input  wire bit254,
    input  wire bit255,
    input  wire bit256,
    input  wire bit257,
    input  wire bit258,
    input  wire bit259,
    input  wire bit260,
    input  wire bit261,
    input  wire bit262,
    input  wire bit263,
    input  wire bit264,
    input  wire bit265,
    input  wire bit266,
    input  wire bit267,
    input  wire bit268,
    input  wire bit269,
    input  wire bit270,
    input  wire bit271,
    input  wire bit272,
    input  wire bit273,
    input  wire bit274,
    input  wire bit275,
    input  wire bit276,
    input  wire bit277,
    input  wire bit278,
    input  wire bit279,
    input  wire bit280,
    input  wire bit281,
    input  wire bit282,
    input  wire bit283,
    input  wire bit284,
    input  wire bit285,
    input  wire bit286,
    input  wire bit287,
    input  wire bit288,
    input  wire bit289,
    input  wire bit290,
    input  wire bit291,
    input  wire bit292,
    input  wire bit293,
    input  wire bit294,
    input  wire bit295,
    input  wire bit296,
    input  wire bit297,
    input  wire bit298,
    input  wire bit299,
    input  wire bit300,
    input  wire bit301,
    input  wire bit302,
    input  wire bit303,
    input  wire bit304,
    input  wire bit305,
    input  wire bit306,
    input  wire bit307,
    input  wire bit308,
    input  wire bit309,
    input  wire bit310,
    input  wire bit311,
    input  wire bit312,
    input  wire bit313,
    input  wire bit314,
    input  wire bit315,
    input  wire bit316,
    input  wire bit317,
    input  wire bit318,
    input  wire bit319,
    input  wire bit320,
    input  wire bit321,
    input  wire bit322,
    input  wire bit323,
    input  wire bit324,
    input  wire bit325,
    input  wire bit326,
    input  wire bit327,
    input  wire bit328,
    input  wire bit329,
    input  wire bit330,
    input  wire bit331,
    input  wire bit332,
    input  wire bit333,
    input  wire bit334,
    input  wire bit335,
    input  wire bit336,
    input  wire bit337,
    input  wire bit338,
    input  wire bit339,
    input  wire bit340,
    input  wire bit341,
    input  wire bit342,
    input  wire bit343,
    input  wire bit344,
    input  wire bit345,
    input  wire bit346,
    input  wire bit347,
    input  wire bit348,
    input  wire bit349,
    input  wire bit350,
    input  wire bit351,
    input  wire bit352,
    input  wire bit353,
    input  wire bit354,
    input  wire bit355,
    input  wire bit356,
    input  wire bit357,
    input  wire bit358,
    input  wire bit359,
    input  wire bit360,
    input  wire bit361,
    input  wire bit362,
    input  wire bit363,
    input  wire bit364,
    input  wire bit365,
    input  wire bit366,
    input  wire bit367,
    input  wire bit368,
    input  wire bit369,
    input  wire bit370,
    input  wire bit371,
    input  wire bit372,
    input  wire bit373,
    input  wire bit374,
    input  wire bit375,
    input  wire bit376,
    input  wire bit377,
    input  wire bit378,
    input  wire bit379,
    input  wire bit380,
    input  wire bit381,
    input  wire bit382,
    input  wire bit383,
    input  wire bit384,
    input  wire bit385,
    input  wire bit386,
    input  wire bit387,
    input  wire bit388,
    input  wire bit389,
    input  wire bit390,
    input  wire bit391,
    input  wire bit392,
    input  wire bit393,
    input  wire bit394,
    input  wire bit395,
    input  wire bit396,
    input  wire bit397,
    input  wire bit398,
    input  wire bit399,
    input  wire bit400,
    input  wire bit401,
    input  wire bit402,
    input  wire bit403,
    input  wire bit404,
    input  wire bit405,
    input  wire bit406,
    input  wire bit407,
    input  wire bit408,
    input  wire bit409,
    input  wire bit410,
    input  wire bit411,
    input  wire bit412,
    input  wire bit413,
    input  wire bit414,
    input  wire bit415,
    input  wire bit416,
    input  wire bit417,
    input  wire bit418,
    input  wire bit419,
    input  wire bit420,
    input  wire bit421,
    input  wire bit422,
    input  wire bit423,
    input  wire bit424,
    input  wire bit425,
    input  wire bit426,
    input  wire bit427,
    input  wire bit428,
    input  wire bit429,
    input  wire bit430,
    input  wire bit431,
    input  wire bit432,
    input  wire bit433,
    input  wire bit434,
    input  wire bit435,
    input  wire bit436,
    input  wire bit437,
    input  wire bit438,
    input  wire bit439,
    input  wire bit440,
    input  wire bit441,
    input  wire bit442,
    input  wire bit443,
    input  wire bit444,
    input  wire bit445,
    input  wire bit446,
    input  wire bit447,
    input  wire bit448,
    input  wire bit449,
    input  wire bit450,
    input  wire bit451,
    input  wire bit452,
    input  wire bit453,
    input  wire bit454,
    input  wire bit455,
    input  wire bit456,
    input  wire bit457,
    input  wire bit458,
    input  wire bit459,
    input  wire bit460,
    input  wire bit461,
    input  wire bit462,
    input  wire bit463,
    input  wire bit464,
    input  wire bit465,
    input  wire bit466,
    input  wire bit467,
    input  wire bit468,
    input  wire bit469,
    input  wire bit470,
    input  wire bit471,
    input  wire bit472,
    input  wire bit473,
    input  wire bit474,
    input  wire bit475,
    input  wire bit476,
    input  wire bit477,
    input  wire bit478,
    input  wire bit479,
    input  wire bit480,
    input  wire bit481,
    input  wire bit482,
    input  wire bit483,
    input  wire bit484,
    input  wire bit485,
    input  wire bit486,
    input  wire bit487,
    input  wire bit488,
    input  wire bit489,
    input  wire bit490,
    input  wire bit491,
    input  wire bit492,
    input  wire bit493,
    input  wire bit494,
    input  wire bit495,
    input  wire bit496,
    input  wire bit497,
    input  wire bit498,
    input  wire bit499,
    input  wire bit500,
    input  wire bit501,
    input  wire bit502,
    input  wire bit503,
    input  wire bit504,
    input  wire bit505,
    input  wire bit506,
    input  wire bit507,
    input  wire bit508,
    input  wire bit509,
    input  wire bit510,
    input  wire bit511,
    output wire ck_en_clk_HCLK_sram,
    output wire ck_en_clk_HCLK_radar,
    output wire ck_en_clk_hclk_dma,
    output wire ck_en_clk_hclk_quad_spi,
    output wire ck_en_clk_hclk_can,
    output wire ck_en_clk_can_clock,
    output wire ck_en_clk_can_timer,
    output wire ck_en_clk_pclk_gpio0,
    output wire ck_en_clk_spi_clock_quad_spi,
    output wire ck_en_clk_spi_clock_spi0,
    output wire ck_en_clk_pclk_spi0,
    output wire ck_en_clk_PCLK_timer0,
    output wire ck_en_clk_PCLKG_timer0,
    output wire ck_en_clk_EXTIN_timer0,
    output wire ck_en_clk_PCLK_timer1,
    output wire ck_en_clk_PCLKG_timer1,
    output wire ck_en_clk_EXTIN_timer1,
    output wire ck_en_clk_uclk_uart0,
    output wire ck_en_clk_pclk_uart0,
    output wire ck_en_clk_PCLK_wdt,
    output wire ck_en_clk_WDOGCLK_wdt,
    output wire ck_en_clk_HCLK_apb_ss_bus,
    output wire ck_en_ext_GPIO0,
    output wire swrstn_ahb_radar,
    output wire swrstn_ahb_can,
    output wire swrstn_can,
    output wire swrstn_can_timer,
    output wire swrstn_apb_gpio0,
    output wire swrstn_spi0,
    output wire swrstn_apb_spi0,
    output wire swrstn_apb_timer0,
    output wire swrstn_apb_timer1,
    output wire swrstn_uart0,
    output wire swrstn_apb_uart0,
    output wire swrstn_apb_wdt,
    output wire swrstn_wdogclk_wdt,
    output wire ext_rstn_DS,
    output wire boot_mode_DS,
    output wire qspi0_clk_DS,
    output wire qspi0_cs_n_DS,
    output wire qspi0_miso_DS,
    output wire qspi0_mosi_DS,
    output wire qspi0_hold_n_DS,
    output wire qspi0_wp_n_DS,
    output wire gpio0_0_DS,
    output wire gpio0_1_DS,
    output wire gpio0_2_DS,
    output wire uart0_sin_DS,
    output wire uart0_sout_DS,
    output wire sw_dbg_clk_DS,
    output wire sw_dbg_io_DS,
    output wire can0_rxd_DS,
    output wire can0_txd_DS,
    output wire can0_stby_DS
);

    wire [511:0] s_bit;

    assign s_bit[0] = bit0;
    assign s_bit[1] = bit1;
    assign s_bit[2] = bit2;
    assign s_bit[3] = bit3;
    assign s_bit[4] = bit4;
    assign s_bit[5] = bit5;
    assign s_bit[6] = bit6;
    assign s_bit[7] = bit7;
    assign s_bit[8] = bit8;
    assign s_bit[9] = bit9;
    assign s_bit[10] = bit10;
    assign s_bit[11] = bit11;
    assign s_bit[12] = bit12;
    assign s_bit[13] = bit13;
    assign s_bit[14] = bit14;
    assign s_bit[15] = bit15;
    assign s_bit[16] = bit16;
    assign s_bit[17] = bit17;
    assign s_bit[18] = bit18;
    assign s_bit[19] = bit19;
    assign s_bit[20] = bit20;
    assign s_bit[21] = bit21;
    assign s_bit[22] = bit22;
    assign s_bit[23] = bit23;
    assign s_bit[24] = bit24;
    assign s_bit[25] = bit25;
    assign s_bit[26] = bit26;
    assign s_bit[27] = bit27;
    assign s_bit[28] = bit28;
    assign s_bit[29] = bit29;
    assign s_bit[30] = bit30;
    assign s_bit[31] = bit31;
    assign s_bit[32] = bit32;
    assign s_bit[33] = bit33;
    assign s_bit[34] = bit34;
    assign s_bit[35] = bit35;
    assign s_bit[36] = bit36;
    assign s_bit[37] = bit37;
    assign s_bit[38] = bit38;
    assign s_bit[39] = bit39;
    assign s_bit[40] = bit40;
    assign s_bit[41] = bit41;
    assign s_bit[42] = bit42;
    assign s_bit[43] = bit43;
    assign s_bit[44] = bit44;
    assign s_bit[45] = bit45;
    assign s_bit[46] = bit46;
    assign s_bit[47] = bit47;
    assign s_bit[48] = bit48;
    assign s_bit[49] = bit49;
    assign s_bit[50] = bit50;
    assign s_bit[51] = bit51;
    assign s_bit[52] = bit52;
    assign s_bit[53] = bit53;
    assign s_bit[54] = bit54;
    assign s_bit[55] = bit55;
    assign s_bit[56] = bit56;
    assign s_bit[57] = bit57;
    assign s_bit[58] = bit58;
    assign s_bit[59] = bit59;
    assign s_bit[60] = bit60;
    assign s_bit[61] = bit61;
    assign s_bit[62] = bit62;
    assign s_bit[63] = bit63;
    assign s_bit[64] = bit64;
    assign s_bit[65] = bit65;
    assign s_bit[66] = bit66;
    assign s_bit[67] = bit67;
    assign s_bit[68] = bit68;
    assign s_bit[69] = bit69;
    assign s_bit[70] = bit70;
    assign s_bit[71] = bit71;
    assign s_bit[72] = bit72;
    assign s_bit[73] = bit73;
    assign s_bit[74] = bit74;
    assign s_bit[75] = bit75;
    assign s_bit[76] = bit76;
    assign s_bit[77] = bit77;
    assign s_bit[78] = bit78;
    assign s_bit[79] = bit79;
    assign s_bit[80] = bit80;
    assign s_bit[81] = bit81;
    assign s_bit[82] = bit82;
    assign s_bit[83] = bit83;
    assign s_bit[84] = bit84;
    assign s_bit[85] = bit85;
    assign s_bit[86] = bit86;
    assign s_bit[87] = bit87;
    assign s_bit[88] = bit88;
    assign s_bit[89] = bit89;
    assign s_bit[90] = bit90;
    assign s_bit[91] = bit91;
    assign s_bit[92] = bit92;
    assign s_bit[93] = bit93;
    assign s_bit[94] = bit94;
    assign s_bit[95] = bit95;
    assign s_bit[96] = bit96;
    assign s_bit[97] = bit97;
    assign s_bit[98] = bit98;
    assign s_bit[99] = bit99;
    assign s_bit[100] = bit100;
    assign s_bit[101] = bit101;
    assign s_bit[102] = bit102;
    assign s_bit[103] = bit103;
    assign s_bit[104] = bit104;
    assign s_bit[105] = bit105;
    assign s_bit[106] = bit106;
    assign s_bit[107] = bit107;
    assign s_bit[108] = bit108;
    assign s_bit[109] = bit109;
    assign s_bit[110] = bit110;
    assign s_bit[111] = bit111;
    assign s_bit[112] = bit112;
    assign s_bit[113] = bit113;
    assign s_bit[114] = bit114;
    assign s_bit[115] = bit115;
    assign s_bit[116] = bit116;
    assign s_bit[117] = bit117;
    assign s_bit[118] = bit118;
    assign s_bit[119] = bit119;
    assign s_bit[120] = bit120;
    assign s_bit[121] = bit121;
    assign s_bit[122] = bit122;
    assign s_bit[123] = bit123;
    assign s_bit[124] = bit124;
    assign s_bit[125] = bit125;
    assign s_bit[126] = bit126;
    assign s_bit[127] = bit127;
    assign s_bit[128] = bit128;
    assign s_bit[129] = bit129;
    assign s_bit[130] = bit130;
    assign s_bit[131] = bit131;
    assign s_bit[132] = bit132;
    assign s_bit[133] = bit133;
    assign s_bit[134] = bit134;
    assign s_bit[135] = bit135;
    assign s_bit[136] = bit136;
    assign s_bit[137] = bit137;
    assign s_bit[138] = bit138;
    assign s_bit[139] = bit139;
    assign s_bit[140] = bit140;
    assign s_bit[141] = bit141;
    assign s_bit[142] = bit142;
    assign s_bit[143] = bit143;
    assign s_bit[144] = bit144;
    assign s_bit[145] = bit145;
    assign s_bit[146] = bit146;
    assign s_bit[147] = bit147;
    assign s_bit[148] = bit148;
    assign s_bit[149] = bit149;
    assign s_bit[150] = bit150;
    assign s_bit[151] = bit151;
    assign s_bit[152] = bit152;
    assign s_bit[153] = bit153;
    assign s_bit[154] = bit154;
    assign s_bit[155] = bit155;
    assign s_bit[156] = bit156;
    assign s_bit[157] = bit157;
    assign s_bit[158] = bit158;
    assign s_bit[159] = bit159;
    assign s_bit[160] = bit160;
    assign s_bit[161] = bit161;
    assign s_bit[162] = bit162;
    assign s_bit[163] = bit163;
    assign s_bit[164] = bit164;
    assign s_bit[165] = bit165;
    assign s_bit[166] = bit166;
    assign s_bit[167] = bit167;
    assign s_bit[168] = bit168;
    assign s_bit[169] = bit169;
    assign s_bit[170] = bit170;
    assign s_bit[171] = bit171;
    assign s_bit[172] = bit172;
    assign s_bit[173] = bit173;
    assign s_bit[174] = bit174;
    assign s_bit[175] = bit175;
    assign s_bit[176] = bit176;
    assign s_bit[177] = bit177;
    assign s_bit[178] = bit178;
    assign s_bit[179] = bit179;
    assign s_bit[180] = bit180;
    assign s_bit[181] = bit181;
    assign s_bit[182] = bit182;
    assign s_bit[183] = bit183;
    assign s_bit[184] = bit184;
    assign s_bit[185] = bit185;
    assign s_bit[186] = bit186;
    assign s_bit[187] = bit187;
    assign s_bit[188] = bit188;
    assign s_bit[189] = bit189;
    assign s_bit[190] = bit190;
    assign s_bit[191] = bit191;
    assign s_bit[192] = bit192;
    assign s_bit[193] = bit193;
    assign s_bit[194] = bit194;
    assign s_bit[195] = bit195;
    assign s_bit[196] = bit196;
    assign s_bit[197] = bit197;
    assign s_bit[198] = bit198;
    assign s_bit[199] = bit199;
    assign s_bit[200] = bit200;
    assign s_bit[201] = bit201;
    assign s_bit[202] = bit202;
    assign s_bit[203] = bit203;
    assign s_bit[204] = bit204;
    assign s_bit[205] = bit205;
    assign s_bit[206] = bit206;
    assign s_bit[207] = bit207;
    assign s_bit[208] = bit208;
    assign s_bit[209] = bit209;
    assign s_bit[210] = bit210;
    assign s_bit[211] = bit211;
    assign s_bit[212] = bit212;
    assign s_bit[213] = bit213;
    assign s_bit[214] = bit214;
    assign s_bit[215] = bit215;
    assign s_bit[216] = bit216;
    assign s_bit[217] = bit217;
    assign s_bit[218] = bit218;
    assign s_bit[219] = bit219;
    assign s_bit[220] = bit220;
    assign s_bit[221] = bit221;
    assign s_bit[222] = bit222;
    assign s_bit[223] = bit223;
    assign s_bit[224] = bit224;
    assign s_bit[225] = bit225;
    assign s_bit[226] = bit226;
    assign s_bit[227] = bit227;
    assign s_bit[228] = bit228;
    assign s_bit[229] = bit229;
    assign s_bit[230] = bit230;
    assign s_bit[231] = bit231;
    assign s_bit[232] = bit232;
    assign s_bit[233] = bit233;
    assign s_bit[234] = bit234;
    assign s_bit[235] = bit235;
    assign s_bit[236] = bit236;
    assign s_bit[237] = bit237;
    assign s_bit[238] = bit238;
    assign s_bit[239] = bit239;
    assign s_bit[240] = bit240;
    assign s_bit[241] = bit241;
    assign s_bit[242] = bit242;
    assign s_bit[243] = bit243;
    assign s_bit[244] = bit244;
    assign s_bit[245] = bit245;
    assign s_bit[246] = bit246;
    assign s_bit[247] = bit247;
    assign s_bit[248] = bit248;
    assign s_bit[249] = bit249;
    assign s_bit[250] = bit250;
    assign s_bit[251] = bit251;
    assign s_bit[252] = bit252;
    assign s_bit[253] = bit253;
    assign s_bit[254] = bit254;
    assign s_bit[255] = bit255;
    assign s_bit[256] = bit256;
    assign s_bit[257] = bit257;
    assign s_bit[258] = bit258;
    assign s_bit[259] = bit259;
    assign s_bit[260] = bit260;
    assign s_bit[261] = bit261;
    assign s_bit[262] = bit262;
    assign s_bit[263] = bit263;
    assign s_bit[264] = bit264;
    assign s_bit[265] = bit265;
    assign s_bit[266] = bit266;
    assign s_bit[267] = bit267;
    assign s_bit[268] = bit268;
    assign s_bit[269] = bit269;
    assign s_bit[270] = bit270;
    assign s_bit[271] = bit271;
    assign s_bit[272] = bit272;
    assign s_bit[273] = bit273;
    assign s_bit[274] = bit274;
    assign s_bit[275] = bit275;
    assign s_bit[276] = bit276;
    assign s_bit[277] = bit277;
    assign s_bit[278] = bit278;
    assign s_bit[279] = bit279;
    assign s_bit[280] = bit280;
    assign s_bit[281] = bit281;
    assign s_bit[282] = bit282;
    assign s_bit[283] = bit283;
    assign s_bit[284] = bit284;
    assign s_bit[285] = bit285;
    assign s_bit[286] = bit286;
    assign s_bit[287] = bit287;
    assign s_bit[288] = bit288;
    assign s_bit[289] = bit289;
    assign s_bit[290] = bit290;
    assign s_bit[291] = bit291;
    assign s_bit[292] = bit292;
    assign s_bit[293] = bit293;
    assign s_bit[294] = bit294;
    assign s_bit[295] = bit295;
    assign s_bit[296] = bit296;
    assign s_bit[297] = bit297;
    assign s_bit[298] = bit298;
    assign s_bit[299] = bit299;
    assign s_bit[300] = bit300;
    assign s_bit[301] = bit301;
    assign s_bit[302] = bit302;
    assign s_bit[303] = bit303;
    assign s_bit[304] = bit304;
    assign s_bit[305] = bit305;
    assign s_bit[306] = bit306;
    assign s_bit[307] = bit307;
    assign s_bit[308] = bit308;
    assign s_bit[309] = bit309;
    assign s_bit[310] = bit310;
    assign s_bit[311] = bit311;
    assign s_bit[312] = bit312;
    assign s_bit[313] = bit313;
    assign s_bit[314] = bit314;
    assign s_bit[315] = bit315;
    assign s_bit[316] = bit316;
    assign s_bit[317] = bit317;
    assign s_bit[318] = bit318;
    assign s_bit[319] = bit319;
    assign s_bit[320] = bit320;
    assign s_bit[321] = bit321;
    assign s_bit[322] = bit322;
    assign s_bit[323] = bit323;
    assign s_bit[324] = bit324;
    assign s_bit[325] = bit325;
    assign s_bit[326] = bit326;
    assign s_bit[327] = bit327;
    assign s_bit[328] = bit328;
    assign s_bit[329] = bit329;
    assign s_bit[330] = bit330;
    assign s_bit[331] = bit331;
    assign s_bit[332] = bit332;
    assign s_bit[333] = bit333;
    assign s_bit[334] = bit334;
    assign s_bit[335] = bit335;
    assign s_bit[336] = bit336;
    assign s_bit[337] = bit337;
    assign s_bit[338] = bit338;
    assign s_bit[339] = bit339;
    assign s_bit[340] = bit340;
    assign s_bit[341] = bit341;
    assign s_bit[342] = bit342;
    assign s_bit[343] = bit343;
    assign s_bit[344] = bit344;
    assign s_bit[345] = bit345;
    assign s_bit[346] = bit346;
    assign s_bit[347] = bit347;
    assign s_bit[348] = bit348;
    assign s_bit[349] = bit349;
    assign s_bit[350] = bit350;
    assign s_bit[351] = bit351;
    assign s_bit[352] = bit352;
    assign s_bit[353] = bit353;
    assign s_bit[354] = bit354;
    assign s_bit[355] = bit355;
    assign s_bit[356] = bit356;
    assign s_bit[357] = bit357;
    assign s_bit[358] = bit358;
    assign s_bit[359] = bit359;
    assign s_bit[360] = bit360;
    assign s_bit[361] = bit361;
    assign s_bit[362] = bit362;
    assign s_bit[363] = bit363;
    assign s_bit[364] = bit364;
    assign s_bit[365] = bit365;
    assign s_bit[366] = bit366;
    assign s_bit[367] = bit367;
    assign s_bit[368] = bit368;
    assign s_bit[369] = bit369;
    assign s_bit[370] = bit370;
    assign s_bit[371] = bit371;
    assign s_bit[372] = bit372;
    assign s_bit[373] = bit373;
    assign s_bit[374] = bit374;
    assign s_bit[375] = bit375;
    assign s_bit[376] = bit376;
    assign s_bit[377] = bit377;
    assign s_bit[378] = bit378;
    assign s_bit[379] = bit379;
    assign s_bit[380] = bit380;
    assign s_bit[381] = bit381;
    assign s_bit[382] = bit382;
    assign s_bit[383] = bit383;
    assign s_bit[384] = bit384;
    assign s_bit[385] = bit385;
    assign s_bit[386] = bit386;
    assign s_bit[387] = bit387;
    assign s_bit[388] = bit388;
    assign s_bit[389] = bit389;
    assign s_bit[390] = bit390;
    assign s_bit[391] = bit391;
    assign s_bit[392] = bit392;
    assign s_bit[393] = bit393;
    assign s_bit[394] = bit394;
    assign s_bit[395] = bit395;
    assign s_bit[396] = bit396;
    assign s_bit[397] = bit397;
    assign s_bit[398] = bit398;
    assign s_bit[399] = bit399;
    assign s_bit[400] = bit400;
    assign s_bit[401] = bit401;
    assign s_bit[402] = bit402;
    assign s_bit[403] = bit403;
    assign s_bit[404] = bit404;
    assign s_bit[405] = bit405;
    assign s_bit[406] = bit406;
    assign s_bit[407] = bit407;
    assign s_bit[408] = bit408;
    assign s_bit[409] = bit409;
    assign s_bit[410] = bit410;
    assign s_bit[411] = bit411;
    assign s_bit[412] = bit412;
    assign s_bit[413] = bit413;
    assign s_bit[414] = bit414;
    assign s_bit[415] = bit415;
    assign s_bit[416] = bit416;
    assign s_bit[417] = bit417;
    assign s_bit[418] = bit418;
    assign s_bit[419] = bit419;
    assign s_bit[420] = bit420;
    assign s_bit[421] = bit421;
    assign s_bit[422] = bit422;
    assign s_bit[423] = bit423;
    assign s_bit[424] = bit424;
    assign s_bit[425] = bit425;
    assign s_bit[426] = bit426;
    assign s_bit[427] = bit427;
    assign s_bit[428] = bit428;
    assign s_bit[429] = bit429;
    assign s_bit[430] = bit430;
    assign s_bit[431] = bit431;
    assign s_bit[432] = bit432;
    assign s_bit[433] = bit433;
    assign s_bit[434] = bit434;
    assign s_bit[435] = bit435;
    assign s_bit[436] = bit436;
    assign s_bit[437] = bit437;
    assign s_bit[438] = bit438;
    assign s_bit[439] = bit439;
    assign s_bit[440] = bit440;
    assign s_bit[441] = bit441;
    assign s_bit[442] = bit442;
    assign s_bit[443] = bit443;
    assign s_bit[444] = bit444;
    assign s_bit[445] = bit445;
    assign s_bit[446] = bit446;
    assign s_bit[447] = bit447;
    assign s_bit[448] = bit448;
    assign s_bit[449] = bit449;
    assign s_bit[450] = bit450;
    assign s_bit[451] = bit451;
    assign s_bit[452] = bit452;
    assign s_bit[453] = bit453;
    assign s_bit[454] = bit454;
    assign s_bit[455] = bit455;
    assign s_bit[456] = bit456;
    assign s_bit[457] = bit457;
    assign s_bit[458] = bit458;
    assign s_bit[459] = bit459;
    assign s_bit[460] = bit460;
    assign s_bit[461] = bit461;
    assign s_bit[462] = bit462;
    assign s_bit[463] = bit463;
    assign s_bit[464] = bit464;
    assign s_bit[465] = bit465;
    assign s_bit[466] = bit466;
    assign s_bit[467] = bit467;
    assign s_bit[468] = bit468;
    assign s_bit[469] = bit469;
    assign s_bit[470] = bit470;
    assign s_bit[471] = bit471;
    assign s_bit[472] = bit472;
    assign s_bit[473] = bit473;
    assign s_bit[474] = bit474;
    assign s_bit[475] = bit475;
    assign s_bit[476] = bit476;
    assign s_bit[477] = bit477;
    assign s_bit[478] = bit478;
    assign s_bit[479] = bit479;
    assign s_bit[480] = bit480;
    assign s_bit[481] = bit481;
    assign s_bit[482] = bit482;
    assign s_bit[483] = bit483;
    assign s_bit[484] = bit484;
    assign s_bit[485] = bit485;
    assign s_bit[486] = bit486;
    assign s_bit[487] = bit487;
    assign s_bit[488] = bit488;
    assign s_bit[489] = bit489;
    assign s_bit[490] = bit490;
    assign s_bit[491] = bit491;
    assign s_bit[492] = bit492;
    assign s_bit[493] = bit493;
    assign s_bit[494] = bit494;
    assign s_bit[495] = bit495;
    assign s_bit[496] = bit496;
    assign s_bit[497] = bit497;
    assign s_bit[498] = bit498;
    assign s_bit[499] = bit499;
    assign s_bit[500] = bit500;
    assign s_bit[501] = bit501;
    assign s_bit[502] = bit502;
    assign s_bit[503] = bit503;
    assign s_bit[504] = bit504;
    assign s_bit[505] = bit505;
    assign s_bit[506] = bit506;
    assign s_bit[507] = bit507;
    assign s_bit[508] = bit508;
    assign s_bit[509] = bit509;
    assign s_bit[510] = bit510;
    assign s_bit[511] = bit511;

    assign ck_en_clk_HCLK_sram = s_bit[bit_ck_en_clk_HCLK_sram];
    assign ck_en_clk_HCLK_radar = s_bit[bit_ck_en_clk_HCLK_radar];
    assign ck_en_clk_hclk_dma = s_bit[bit_ck_en_clk_hclk_dma];
    assign ck_en_clk_hclk_quad_spi = s_bit[bit_ck_en_clk_hclk_quad_spi];
    assign ck_en_clk_hclk_can = s_bit[bit_ck_en_clk_hclk_can];
    assign ck_en_clk_can_clock = s_bit[bit_ck_en_clk_can_clock];
    assign ck_en_clk_can_timer = s_bit[bit_ck_en_clk_can_timer];
    assign ck_en_clk_pclk_gpio0 = s_bit[bit_ck_en_clk_pclk_gpio0];
    assign ck_en_clk_spi_clock_quad_spi = s_bit[bit_ck_en_clk_spi_clock_quad_spi];
    assign ck_en_clk_spi_clock_spi0 = s_bit[bit_ck_en_clk_spi_clock_spi0];
    assign ck_en_clk_pclk_spi0 = s_bit[bit_ck_en_clk_pclk_spi0];
    assign ck_en_clk_PCLK_timer0 = s_bit[bit_ck_en_clk_PCLK_timer0];
    assign ck_en_clk_PCLKG_timer0 = s_bit[bit_ck_en_clk_PCLKG_timer0];
    assign ck_en_clk_EXTIN_timer0 = s_bit[bit_ck_en_clk_EXTIN_timer0];
    assign ck_en_clk_PCLK_timer1 = s_bit[bit_ck_en_clk_PCLK_timer1];
    assign ck_en_clk_PCLKG_timer1 = s_bit[bit_ck_en_clk_PCLKG_timer1];
    assign ck_en_clk_EXTIN_timer1 = s_bit[bit_ck_en_clk_EXTIN_timer1];
    assign ck_en_clk_uclk_uart0 = s_bit[bit_ck_en_clk_uclk_uart0];
    assign ck_en_clk_pclk_uart0 = s_bit[bit_ck_en_clk_pclk_uart0];
    assign ck_en_clk_PCLK_wdt = s_bit[bit_ck_en_clk_PCLK_wdt];
    assign ck_en_clk_WDOGCLK_wdt = s_bit[bit_ck_en_clk_WDOGCLK_wdt];
    assign ck_en_clk_HCLK_apb_ss_bus = s_bit[bit_ck_en_clk_HCLK_apb_ss_bus];
    assign ck_en_ext_GPIO0 = s_bit[bit_ck_en_ext_GPIO0];
    assign swrstn_ahb_radar = s_bit[bit_swrstn_ahb_radar];
    assign swrstn_ahb_can = s_bit[bit_swrstn_ahb_can];
    assign swrstn_can = s_bit[bit_swrstn_can];
    assign swrstn_can_timer = s_bit[bit_swrstn_can_timer];
    assign swrstn_apb_gpio0 = s_bit[bit_swrstn_apb_gpio0];
    assign swrstn_spi0 = s_bit[bit_swrstn_spi0];
    assign swrstn_apb_spi0 = s_bit[bit_swrstn_apb_spi0];
    assign swrstn_apb_timer0 = s_bit[bit_swrstn_apb_timer0];
    assign swrstn_apb_timer1 = s_bit[bit_swrstn_apb_timer1];
    assign swrstn_uart0 = s_bit[bit_swrstn_uart0];
    assign swrstn_apb_uart0 = s_bit[bit_swrstn_apb_uart0];
    assign swrstn_apb_wdt = s_bit[bit_swrstn_apb_wdt];
    assign swrstn_wdogclk_wdt = s_bit[bit_swrstn_WDOGCLK_wdt];
    assign ext_rstn_DS = s_bit[bit_iopad_DS_ext_rstn];
    assign boot_mode_DS = s_bit[bit_iopad_DS_boot_mode];
    assign qspi0_clk_DS = s_bit[bit_iopad_DS_spi_clk_quad_spi];
    assign qspi0_cs_n_DS = s_bit[bit_iopad_DS_spi_cs_n_quad_spi];
    assign qspi0_miso_DS = s_bit[bit_iopad_DS_spi_miso_quad_spi];
    assign qspi0_mosi_DS = s_bit[bit_iopad_DS_spi_mosi_quad_spi];
    assign qspi0_hold_n_DS = s_bit[bit_iopad_DS_spi_hold_n_quad_spi];
    assign qspi0_wp_n_DS = s_bit[bit_iopad_DS_spi_wp_n_quad_spi];
    assign gpio0_0_DS = s_bit[bit_iopad_DS_gpio0_00];
    assign gpio0_1_DS = s_bit[bit_iopad_DS_gpio0_01];
    assign gpio0_2_DS = s_bit[bit_iopad_DS_gpio0_02];
    assign uart0_sin_DS = s_bit[bit_iopad_DS_uart_sin_uart0];
    assign uart0_sout_DS = s_bit[bit_iopad_DS_uart_sout_uart0];
    assign sw_dbg_clk_DS = s_bit[bit_iopad_DS_SWCLKTCK_cm3];
    assign sw_dbg_io_DS = s_bit[bit_iopad_DS_SWDIO_cm3];
    assign can0_rxd_DS = s_bit[bit_iopad_DS_can_rxd_can];
    assign can0_txd_DS = s_bit[bit_iopad_DS_can_txd_can];
    assign can0_stby_DS = s_bit[bit_opad_DS_can_stby_can];

endmodule
