module inv(in, out);
input in;
output out;
assign out = ~in;
endmodule

module nand2(a, b, out);
input a, b;
output out;
assign out = ~(a & b);
endmodule

module nand3(a, b, c, out);
input a, b, c;
output out;
assign out = ~(a & b & c);
endmodule

module nand4(a, b, c, d, out);
input a, b, c, d;
output out;
assign out = ~(a & b & c & d);
endmodule

module nor2(a, b, out);
input a, b;
output out;
assign out = ~(a | b);
endmodule

module nor3(a, b, c, out);
input a, b, c;
output out;
assign out = ~(a | b | c);
endmodule

module xor2(a, b, out);
input a, b;
output out;
assign out = (a ^ b);
endmodule

module aoi12(a, b, c, out);
input a, b, c;
output out;
assign out = ~(a | (b & c));
endmodule

module aoi22(a, b, c, d, out);
input a, b, c, d;
output out;
assign out = ~((a & b) | (c & d));
endmodule

module oai12(a, b, c, out);
input a, b, c;
output out;
assign out = ~(a & (b | c));
endmodule

module oai22(a, b, c, d, out);
input a, b, c, d;
output out;
assign out = ~((a | b) & (c | d));
endmodule

module dff( d, gclk, rnot, q);
input d, gclk, rnot;
output q;
reg q;
always @(posedge gclk or negedge rnot)
  if (rnot == 1'b0)
    q = 1'b0;
  else
    q = d;
endmodule

module eninv( in, En, Y );
input in, En;
output Y;
assign Y = En ? ~in : 1'bz;
endmodule


/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Wed Feb 25 19:57:08 2026
/////////////////////////////////////////////////////////////


module SRAM ( CLK, CS, WE, OE, addr, dataIn, dataOut );
  input [7:0] addr;
  input [7:0] dataIn;
  output [7:0] dataOut;
  input CLK, CS, WE, OE;
  wire   N8, N9, N10, N11, N12, N13, N14, N15, N20, N21, N22,
         \storedData[7][7] , \storedData[7][6] , \storedData[7][5] ,
         \storedData[7][4] , \storedData[7][3] , \storedData[7][2] ,
         \storedData[7][1] , \storedData[7][0] , \storedData[6][7] ,
         \storedData[6][6] , \storedData[6][5] , \storedData[6][4] ,
         \storedData[6][3] , \storedData[6][2] , \storedData[6][1] ,
         \storedData[6][0] , \storedData[5][7] , \storedData[5][6] ,
         \storedData[5][5] , \storedData[5][4] , \storedData[5][3] ,
         \storedData[5][2] , \storedData[5][1] , \storedData[5][0] ,
         \storedData[4][7] , \storedData[4][6] , \storedData[4][5] ,
         \storedData[4][4] , \storedData[4][3] , \storedData[4][2] ,
         \storedData[4][1] , \storedData[4][0] , \storedData[3][7] ,
         \storedData[3][6] , \storedData[3][5] , \storedData[3][4] ,
         \storedData[3][3] , \storedData[3][2] , \storedData[3][1] ,
         \storedData[3][0] , \storedData[2][7] , \storedData[2][6] ,
         \storedData[2][5] , \storedData[2][4] , \storedData[2][3] ,
         \storedData[2][2] , \storedData[2][1] , \storedData[2][0] ,
         \storedData[1][7] , \storedData[1][6] , \storedData[1][5] ,
         \storedData[1][4] , \storedData[1][3] , \storedData[1][2] ,
         \storedData[1][1] , \storedData[1][0] , \storedData[0][7] ,
         \storedData[0][6] , \storedData[0][5] , \storedData[0][4] ,
         \storedData[0][3] , \storedData[0][2] , \storedData[0][1] ,
         \storedData[0][0] , N65, N67, N69, N71, N80, N81, n2, n3, n4, n5, n6,
         n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48,
         n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62,
         n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76,
         n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90,
         n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103,
         n104, n105, n106, n107, n108, n109, n110, n111, n112, n113, n114,
         n115, n116, n117, n118, n119, n120, n121, n122, n123, n124, n125,
         n126, n127, n128, n129, n130, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158,
         n159, n160, n161, n162, n163, n164, n165, n166, n167, n168, n169,
         n170, n171, n172, n173, n174, n175, n176, n177, n178, n179, n180,
         n181, n182, n183, n184, n185, n186, n187, n188, n189, n190, n191,
         n192, n193, n194, n195, n196, n197, n198, n199, n200, n201, n202,
         n203, n204, n205, n206, n207, n208, n209, n210, n211, n212, n213,
         n214, n215, n216, n217, n218, n219, n220, n221, n222, n223, n224,
         n225, n226, n227, n228, n229, n230, n231, n232, n233, n234, n235,
         n236, n237, n238, n239, n240, n241, n242, n243, n244, n245, n246,
         n247, n248, n249, n250, n251, n252, n253, n254, n255, n256, n257,
         n258, n259, n260, n261;
  wire   [7:0] temp;
  tri   [7:0] dataOut;
  assign N20 = addr[0];
  assign N21 = addr[1];
  assign N22 = addr[2];

  inv I_22 ( .in(addr[7]), .out(N81) );
  inv I_21 ( .in(addr[6]), .out(N80) );
  inv I_17 ( .in(N22), .out(N15) );
  nand2 C394 ( .a(N71), .b(N15), .out(n143) );
  inv I_16 ( .in(N22), .out(N14) );
  nand2 C392 ( .a(N69), .b(N14), .out(n142) );
  inv I_15 ( .in(N22), .out(N13) );
  nand2 C390 ( .a(N67), .b(N13), .out(n141) );
  inv I_14 ( .in(N22), .out(N12) );
  nand2 C388 ( .a(N65), .b(N12), .out(n140) );
  nand2 C386 ( .a(N71), .b(N22), .out(n139) );
  inv I_13 ( .in(N21), .out(N11) );
  inv I_12 ( .in(N20), .out(N10) );
  nand2 C385 ( .a(N10), .b(N11), .out(n228) );
  nand2 C384 ( .a(N69), .b(N22), .out(n138) );
  inv I_11 ( .in(N21), .out(N9) );
  nand2 C383 ( .a(N20), .b(N9), .out(n227) );
  nand2 C382 ( .a(N67), .b(N22), .out(n137) );
  inv I_10 ( .in(N20), .out(N8) );
  nand2 C381 ( .a(N8), .b(N21), .out(n226) );
  nand2 C380 ( .a(N65), .b(N22), .out(n136) );
  nand2 C379 ( .a(N20), .b(N21), .out(n225) );
  dff \storedData_reg[7][7]  ( .d(n224), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[7][7] ) );
  dff \storedData_reg[7][6]  ( .d(n223), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[7][6] ) );
  dff \storedData_reg[7][5]  ( .d(n222), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[7][5] ) );
  dff \storedData_reg[7][4]  ( .d(n221), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[7][4] ) );
  dff \storedData_reg[7][3]  ( .d(n220), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[7][3] ) );
  dff \storedData_reg[7][2]  ( .d(n219), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[7][2] ) );
  dff \storedData_reg[7][1]  ( .d(n218), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[7][1] ) );
  dff \storedData_reg[7][0]  ( .d(n217), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[7][0] ) );
  dff \storedData_reg[6][7]  ( .d(n216), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[6][7] ) );
  dff \storedData_reg[6][6]  ( .d(n215), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[6][6] ) );
  dff \storedData_reg[6][5]  ( .d(n214), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[6][5] ) );
  dff \storedData_reg[6][4]  ( .d(n213), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[6][4] ) );
  dff \storedData_reg[6][3]  ( .d(n212), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[6][3] ) );
  dff \storedData_reg[6][2]  ( .d(n211), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[6][2] ) );
  dff \storedData_reg[6][1]  ( .d(n210), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[6][1] ) );
  dff \storedData_reg[6][0]  ( .d(n209), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[6][0] ) );
  dff \storedData_reg[5][7]  ( .d(n208), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[5][7] ) );
  dff \storedData_reg[5][6]  ( .d(n207), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[5][6] ) );
  dff \storedData_reg[5][5]  ( .d(n206), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[5][5] ) );
  dff \storedData_reg[5][4]  ( .d(n205), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[5][4] ) );
  dff \storedData_reg[5][3]  ( .d(n204), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[5][3] ) );
  dff \storedData_reg[5][2]  ( .d(n203), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[5][2] ) );
  dff \storedData_reg[5][1]  ( .d(n202), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[5][1] ) );
  dff \storedData_reg[5][0]  ( .d(n201), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[5][0] ) );
  dff \storedData_reg[4][7]  ( .d(n200), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[4][7] ) );
  dff \storedData_reg[4][6]  ( .d(n199), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[4][6] ) );
  dff \storedData_reg[4][5]  ( .d(n198), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[4][5] ) );
  dff \storedData_reg[4][4]  ( .d(n197), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[4][4] ) );
  dff \storedData_reg[4][3]  ( .d(n196), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[4][3] ) );
  dff \storedData_reg[4][2]  ( .d(n195), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[4][2] ) );
  dff \storedData_reg[4][1]  ( .d(n194), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[4][1] ) );
  dff \storedData_reg[4][0]  ( .d(n193), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[4][0] ) );
  dff \storedData_reg[3][7]  ( .d(n192), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[3][7] ) );
  dff \storedData_reg[3][6]  ( .d(n191), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[3][6] ) );
  dff \storedData_reg[3][5]  ( .d(n190), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[3][5] ) );
  dff \storedData_reg[3][4]  ( .d(n189), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[3][4] ) );
  dff \storedData_reg[3][3]  ( .d(n188), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[3][3] ) );
  dff \storedData_reg[3][2]  ( .d(n187), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[3][2] ) );
  dff \storedData_reg[3][1]  ( .d(n186), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[3][1] ) );
  dff \storedData_reg[3][0]  ( .d(n185), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[3][0] ) );
  dff \storedData_reg[2][7]  ( .d(n184), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[2][7] ) );
  dff \storedData_reg[2][6]  ( .d(n183), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[2][6] ) );
  dff \storedData_reg[2][5]  ( .d(n182), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[2][5] ) );
  dff \storedData_reg[2][4]  ( .d(n181), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[2][4] ) );
  dff \storedData_reg[2][3]  ( .d(n180), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[2][3] ) );
  dff \storedData_reg[2][2]  ( .d(n179), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[2][2] ) );
  dff \storedData_reg[2][1]  ( .d(n178), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[2][1] ) );
  dff \storedData_reg[2][0]  ( .d(n177), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[2][0] ) );
  dff \storedData_reg[1][7]  ( .d(n176), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[1][7] ) );
  dff \storedData_reg[1][6]  ( .d(n175), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[1][6] ) );
  dff \storedData_reg[1][5]  ( .d(n174), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[1][5] ) );
  dff \storedData_reg[1][4]  ( .d(n173), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[1][4] ) );
  dff \storedData_reg[1][3]  ( .d(n172), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[1][3] ) );
  dff \storedData_reg[1][2]  ( .d(n171), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[1][2] ) );
  dff \storedData_reg[1][1]  ( .d(n170), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[1][1] ) );
  dff \storedData_reg[1][0]  ( .d(n169), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[1][0] ) );
  dff \storedData_reg[0][7]  ( .d(n168), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[0][7] ) );
  dff \storedData_reg[0][6]  ( .d(n167), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[0][6] ) );
  dff \storedData_reg[0][5]  ( .d(n166), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[0][5] ) );
  dff \storedData_reg[0][4]  ( .d(n165), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[0][4] ) );
  dff \storedData_reg[0][3]  ( .d(n164), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[0][3] ) );
  dff \storedData_reg[0][2]  ( .d(n163), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[0][2] ) );
  dff \storedData_reg[0][1]  ( .d(n162), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[0][1] ) );
  dff \storedData_reg[0][0]  ( .d(n161), .gclk(CLK), .rnot(1'b1), .q(
        \storedData[0][0] ) );
  dff \temp_reg[7]  ( .d(n160), .gclk(CLK), .rnot(1'b1), .q(temp[7]) );
  dff \temp_reg[6]  ( .d(n159), .gclk(CLK), .rnot(1'b1), .q(temp[6]) );
  dff \temp_reg[5]  ( .d(n158), .gclk(CLK), .rnot(1'b1), .q(temp[5]) );
  dff \temp_reg[4]  ( .d(n157), .gclk(CLK), .rnot(1'b1), .q(temp[4]) );
  dff \temp_reg[3]  ( .d(n156), .gclk(CLK), .rnot(1'b1), .q(temp[3]) );
  dff \temp_reg[2]  ( .d(n155), .gclk(CLK), .rnot(1'b1), .q(temp[2]) );
  dff \temp_reg[1]  ( .d(n154), .gclk(CLK), .rnot(1'b1), .q(temp[1]) );
  dff \temp_reg[0]  ( .d(n153), .gclk(CLK), .rnot(1'b1), .q(temp[0]) );
  eninv \dataOut_tri[0]  ( .in(n152), .En(n145), .Y(dataOut[0]) );
  eninv \dataOut_tri[1]  ( .in(n151), .En(n145), .Y(dataOut[1]) );
  eninv \dataOut_tri[2]  ( .in(n150), .En(n145), .Y(dataOut[2]) );
  eninv \dataOut_tri[3]  ( .in(n149), .En(n145), .Y(dataOut[3]) );
  eninv \dataOut_tri[4]  ( .in(n148), .En(n145), .Y(dataOut[4]) );
  eninv \dataOut_tri[5]  ( .in(n147), .En(n145), .Y(dataOut[5]) );
  eninv \dataOut_tri[6]  ( .in(n146), .En(n145), .Y(dataOut[6]) );
  eninv \dataOut_tri[7]  ( .in(n144), .En(n145), .Y(dataOut[7]) );
  inv U3 ( .in(n2), .out(n160) );
  nor3 U4 ( .a(n3), .b(n4), .c(n5), .out(n2) );
  oai22 U5 ( .a(n258), .b(n6), .c(n259), .d(n7), .out(n5) );
  nor2 U6 ( .a(n261), .b(n8), .out(n4) );
  oai22 U7 ( .a(n144), .b(n145), .c(n260), .d(n9), .out(n3) );
  inv U8 ( .in(n10), .out(n159) );
  nor3 U9 ( .a(n11), .b(n12), .c(n13), .out(n10) );
  oai22 U10 ( .a(n254), .b(n6), .c(n255), .d(n7), .out(n13) );
  nor2 U11 ( .a(n257), .b(n8), .out(n12) );
  oai22 U12 ( .a(n146), .b(n145), .c(n256), .d(n9), .out(n11) );
  inv U13 ( .in(n14), .out(n158) );
  nor3 U14 ( .a(n15), .b(n16), .c(n17), .out(n14) );
  oai22 U15 ( .a(n250), .b(n6), .c(n251), .d(n7), .out(n17) );
  nor2 U16 ( .a(n253), .b(n8), .out(n16) );
  oai22 U17 ( .a(n147), .b(n145), .c(n252), .d(n9), .out(n15) );
  inv U18 ( .in(n18), .out(n157) );
  nor3 U19 ( .a(n19), .b(n20), .c(n21), .out(n18) );
  oai22 U20 ( .a(n246), .b(n6), .c(n247), .d(n7), .out(n21) );
  nor2 U21 ( .a(n249), .b(n8), .out(n20) );
  oai22 U22 ( .a(n148), .b(n145), .c(n248), .d(n9), .out(n19) );
  inv U23 ( .in(n22), .out(n156) );
  nor3 U24 ( .a(n23), .b(n24), .c(n25), .out(n22) );
  oai22 U25 ( .a(n242), .b(n6), .c(n243), .d(n7), .out(n25) );
  nor2 U26 ( .a(n245), .b(n8), .out(n24) );
  oai22 U27 ( .a(n149), .b(n145), .c(n244), .d(n9), .out(n23) );
  inv U28 ( .in(n26), .out(n155) );
  nor3 U29 ( .a(n27), .b(n28), .c(n29), .out(n26) );
  oai22 U30 ( .a(n238), .b(n6), .c(n239), .d(n7), .out(n29) );
  nor2 U31 ( .a(n241), .b(n8), .out(n28) );
  oai22 U32 ( .a(n150), .b(n145), .c(n240), .d(n9), .out(n27) );
  inv U33 ( .in(n30), .out(n154) );
  nor3 U34 ( .a(n31), .b(n32), .c(n33), .out(n30) );
  oai22 U35 ( .a(n234), .b(n6), .c(n235), .d(n7), .out(n33) );
  nor2 U36 ( .a(n237), .b(n8), .out(n32) );
  oai22 U37 ( .a(n151), .b(n145), .c(n236), .d(n9), .out(n31) );
  inv U38 ( .in(n34), .out(n153) );
  nor3 U39 ( .a(n35), .b(n36), .c(n37), .out(n34) );
  oai22 U40 ( .a(n230), .b(n6), .c(n231), .d(n7), .out(n37) );
  nand2 U41 ( .a(n38), .b(n39), .out(n7) );
  nand2 U42 ( .a(n40), .b(n39), .out(n6) );
  inv U43 ( .in(N22), .out(n39) );
  nor2 U44 ( .a(n233), .b(n8), .out(n36) );
  nand2 U45 ( .a(N22), .b(n38), .out(n8) );
  nor2 U46 ( .a(n41), .b(N9), .out(n38) );
  oai22 U47 ( .a(n152), .b(n145), .c(n232), .d(n9), .out(n35) );
  nand2 U48 ( .a(N22), .b(n40), .out(n9) );
  inv U49 ( .in(n42), .out(n40) );
  nand2 U50 ( .a(N9), .b(n145), .out(n42) );
  oai12 U51 ( .b(n43), .c(n44), .a(n45), .out(n224) );
  nand2 U52 ( .a(\storedData[7][7] ), .b(n43), .out(n45) );
  oai12 U53 ( .b(n43), .c(n46), .a(n47), .out(n223) );
  nand2 U54 ( .a(\storedData[7][6] ), .b(n43), .out(n47) );
  oai12 U55 ( .b(n43), .c(n48), .a(n49), .out(n222) );
  nand2 U56 ( .a(\storedData[7][5] ), .b(n43), .out(n49) );
  oai12 U57 ( .b(n43), .c(n50), .a(n51), .out(n221) );
  nand2 U58 ( .a(\storedData[7][4] ), .b(n43), .out(n51) );
  oai12 U59 ( .b(n43), .c(n52), .a(n53), .out(n220) );
  nand2 U60 ( .a(\storedData[7][3] ), .b(n43), .out(n53) );
  oai12 U61 ( .b(n43), .c(n54), .a(n55), .out(n219) );
  nand2 U62 ( .a(\storedData[7][2] ), .b(n43), .out(n55) );
  oai12 U63 ( .b(n43), .c(n56), .a(n57), .out(n218) );
  nand2 U64 ( .a(\storedData[7][1] ), .b(n43), .out(n57) );
  oai12 U65 ( .b(n43), .c(n58), .a(n59), .out(n217) );
  nand2 U66 ( .a(\storedData[7][0] ), .b(n43), .out(n59) );
  inv U67 ( .in(n60), .out(n43) );
  nor2 U68 ( .a(n61), .b(n136), .out(n60) );
  oai12 U69 ( .b(n44), .c(n62), .a(n63), .out(n216) );
  nand2 U70 ( .a(\storedData[6][7] ), .b(n62), .out(n63) );
  oai12 U71 ( .b(n46), .c(n62), .a(n64), .out(n215) );
  nand2 U72 ( .a(\storedData[6][6] ), .b(n62), .out(n64) );
  oai12 U73 ( .b(n48), .c(n62), .a(n65), .out(n214) );
  nand2 U74 ( .a(\storedData[6][5] ), .b(n62), .out(n65) );
  oai12 U75 ( .b(n50), .c(n62), .a(n66), .out(n213) );
  nand2 U76 ( .a(\storedData[6][4] ), .b(n62), .out(n66) );
  oai12 U77 ( .b(n52), .c(n62), .a(n67), .out(n212) );
  nand2 U78 ( .a(\storedData[6][3] ), .b(n62), .out(n67) );
  oai12 U79 ( .b(n54), .c(n62), .a(n68), .out(n211) );
  nand2 U80 ( .a(\storedData[6][2] ), .b(n62), .out(n68) );
  oai12 U81 ( .b(n56), .c(n62), .a(n69), .out(n210) );
  nand2 U82 ( .a(\storedData[6][1] ), .b(n62), .out(n69) );
  oai12 U83 ( .b(n58), .c(n62), .a(n70), .out(n209) );
  nand2 U84 ( .a(\storedData[6][0] ), .b(n62), .out(n70) );
  inv U85 ( .in(n71), .out(n62) );
  nor2 U86 ( .a(n61), .b(n137), .out(n71) );
  oai12 U87 ( .b(n44), .c(n72), .a(n73), .out(n208) );
  nand2 U88 ( .a(\storedData[5][7] ), .b(n72), .out(n73) );
  oai12 U89 ( .b(n46), .c(n72), .a(n74), .out(n207) );
  nand2 U90 ( .a(\storedData[5][6] ), .b(n72), .out(n74) );
  oai12 U91 ( .b(n48), .c(n72), .a(n75), .out(n206) );
  nand2 U92 ( .a(\storedData[5][5] ), .b(n72), .out(n75) );
  oai12 U93 ( .b(n50), .c(n72), .a(n76), .out(n205) );
  nand2 U94 ( .a(\storedData[5][4] ), .b(n72), .out(n76) );
  oai12 U95 ( .b(n52), .c(n72), .a(n77), .out(n204) );
  nand2 U96 ( .a(\storedData[5][3] ), .b(n72), .out(n77) );
  oai12 U97 ( .b(n54), .c(n72), .a(n78), .out(n203) );
  nand2 U98 ( .a(\storedData[5][2] ), .b(n72), .out(n78) );
  oai12 U99 ( .b(n56), .c(n72), .a(n79), .out(n202) );
  nand2 U100 ( .a(\storedData[5][1] ), .b(n72), .out(n79) );
  oai12 U101 ( .b(n58), .c(n72), .a(n80), .out(n201) );
  nand2 U102 ( .a(\storedData[5][0] ), .b(n72), .out(n80) );
  inv U103 ( .in(n81), .out(n72) );
  nor2 U104 ( .a(n61), .b(n138), .out(n81) );
  oai12 U105 ( .b(n44), .c(n82), .a(n83), .out(n200) );
  nand2 U106 ( .a(\storedData[4][7] ), .b(n82), .out(n83) );
  oai12 U107 ( .b(n46), .c(n82), .a(n84), .out(n199) );
  nand2 U108 ( .a(\storedData[4][6] ), .b(n82), .out(n84) );
  oai12 U109 ( .b(n48), .c(n82), .a(n85), .out(n198) );
  nand2 U110 ( .a(\storedData[4][5] ), .b(n82), .out(n85) );
  oai12 U111 ( .b(n50), .c(n82), .a(n86), .out(n197) );
  nand2 U112 ( .a(\storedData[4][4] ), .b(n82), .out(n86) );
  oai12 U113 ( .b(n52), .c(n82), .a(n87), .out(n196) );
  nand2 U114 ( .a(\storedData[4][3] ), .b(n82), .out(n87) );
  oai12 U115 ( .b(n54), .c(n82), .a(n88), .out(n195) );
  nand2 U116 ( .a(\storedData[4][2] ), .b(n82), .out(n88) );
  oai12 U117 ( .b(n56), .c(n82), .a(n89), .out(n194) );
  nand2 U118 ( .a(\storedData[4][1] ), .b(n82), .out(n89) );
  oai12 U119 ( .b(n58), .c(n82), .a(n90), .out(n193) );
  nand2 U120 ( .a(\storedData[4][0] ), .b(n82), .out(n90) );
  inv U121 ( .in(n91), .out(n82) );
  nor2 U122 ( .a(n61), .b(n139), .out(n91) );
  oai12 U123 ( .b(n44), .c(n92), .a(n93), .out(n192) );
  nand2 U124 ( .a(\storedData[3][7] ), .b(n92), .out(n93) );
  oai12 U125 ( .b(n46), .c(n92), .a(n94), .out(n191) );
  nand2 U126 ( .a(\storedData[3][6] ), .b(n92), .out(n94) );
  oai12 U127 ( .b(n48), .c(n92), .a(n95), .out(n190) );
  nand2 U128 ( .a(\storedData[3][5] ), .b(n92), .out(n95) );
  oai12 U129 ( .b(n50), .c(n92), .a(n96), .out(n189) );
  nand2 U130 ( .a(\storedData[3][4] ), .b(n92), .out(n96) );
  oai12 U131 ( .b(n52), .c(n92), .a(n97), .out(n188) );
  nand2 U132 ( .a(\storedData[3][3] ), .b(n92), .out(n97) );
  oai12 U133 ( .b(n54), .c(n92), .a(n98), .out(n187) );
  nand2 U134 ( .a(\storedData[3][2] ), .b(n92), .out(n98) );
  oai12 U135 ( .b(n56), .c(n92), .a(n99), .out(n186) );
  nand2 U136 ( .a(\storedData[3][1] ), .b(n92), .out(n99) );
  oai12 U137 ( .b(n58), .c(n92), .a(n100), .out(n185) );
  nand2 U138 ( .a(\storedData[3][0] ), .b(n92), .out(n100) );
  inv U139 ( .in(n101), .out(n92) );
  nor2 U140 ( .a(n61), .b(n140), .out(n101) );
  oai12 U141 ( .b(n44), .c(n102), .a(n103), .out(n184) );
  nand2 U142 ( .a(\storedData[2][7] ), .b(n102), .out(n103) );
  oai12 U143 ( .b(n46), .c(n102), .a(n104), .out(n183) );
  nand2 U144 ( .a(\storedData[2][6] ), .b(n102), .out(n104) );
  oai12 U145 ( .b(n48), .c(n102), .a(n105), .out(n182) );
  nand2 U146 ( .a(\storedData[2][5] ), .b(n102), .out(n105) );
  oai12 U147 ( .b(n50), .c(n102), .a(n106), .out(n181) );
  nand2 U148 ( .a(\storedData[2][4] ), .b(n102), .out(n106) );
  oai12 U149 ( .b(n52), .c(n102), .a(n107), .out(n180) );
  nand2 U150 ( .a(\storedData[2][3] ), .b(n102), .out(n107) );
  oai12 U151 ( .b(n54), .c(n102), .a(n108), .out(n179) );
  nand2 U152 ( .a(\storedData[2][2] ), .b(n102), .out(n108) );
  oai12 U153 ( .b(n56), .c(n102), .a(n109), .out(n178) );
  nand2 U154 ( .a(\storedData[2][1] ), .b(n102), .out(n109) );
  oai12 U155 ( .b(n58), .c(n102), .a(n110), .out(n177) );
  nand2 U156 ( .a(\storedData[2][0] ), .b(n102), .out(n110) );
  inv U157 ( .in(n111), .out(n102) );
  nor2 U158 ( .a(n61), .b(n141), .out(n111) );
  oai12 U159 ( .b(n44), .c(n112), .a(n113), .out(n176) );
  nand2 U160 ( .a(\storedData[1][7] ), .b(n112), .out(n113) );
  oai12 U161 ( .b(n46), .c(n112), .a(n114), .out(n175) );
  nand2 U162 ( .a(\storedData[1][6] ), .b(n112), .out(n114) );
  oai12 U163 ( .b(n48), .c(n112), .a(n115), .out(n174) );
  nand2 U164 ( .a(\storedData[1][5] ), .b(n112), .out(n115) );
  oai12 U165 ( .b(n50), .c(n112), .a(n116), .out(n173) );
  nand2 U166 ( .a(\storedData[1][4] ), .b(n112), .out(n116) );
  oai12 U167 ( .b(n52), .c(n112), .a(n117), .out(n172) );
  nand2 U168 ( .a(\storedData[1][3] ), .b(n112), .out(n117) );
  oai12 U169 ( .b(n54), .c(n112), .a(n118), .out(n171) );
  nand2 U170 ( .a(\storedData[1][2] ), .b(n112), .out(n118) );
  oai12 U171 ( .b(n56), .c(n112), .a(n119), .out(n170) );
  nand2 U172 ( .a(\storedData[1][1] ), .b(n112), .out(n119) );
  oai12 U173 ( .b(n58), .c(n112), .a(n120), .out(n169) );
  nand2 U174 ( .a(\storedData[1][0] ), .b(n112), .out(n120) );
  inv U175 ( .in(n121), .out(n112) );
  nor2 U176 ( .a(n61), .b(n142), .out(n121) );
  oai12 U177 ( .b(n44), .c(n122), .a(n123), .out(n168) );
  nand2 U178 ( .a(\storedData[0][7] ), .b(n122), .out(n123) );
  inv U179 ( .in(dataIn[7]), .out(n44) );
  oai12 U180 ( .b(n46), .c(n122), .a(n124), .out(n167) );
  nand2 U181 ( .a(\storedData[0][6] ), .b(n122), .out(n124) );
  inv U182 ( .in(dataIn[6]), .out(n46) );
  oai12 U183 ( .b(n48), .c(n122), .a(n125), .out(n166) );
  nand2 U184 ( .a(\storedData[0][5] ), .b(n122), .out(n125) );
  inv U185 ( .in(dataIn[5]), .out(n48) );
  oai12 U186 ( .b(n50), .c(n122), .a(n126), .out(n165) );
  nand2 U187 ( .a(\storedData[0][4] ), .b(n122), .out(n126) );
  inv U188 ( .in(dataIn[4]), .out(n50) );
  oai12 U189 ( .b(n52), .c(n122), .a(n127), .out(n164) );
  nand2 U190 ( .a(\storedData[0][3] ), .b(n122), .out(n127) );
  inv U191 ( .in(dataIn[3]), .out(n52) );
  oai12 U192 ( .b(n54), .c(n122), .a(n128), .out(n163) );
  nand2 U193 ( .a(\storedData[0][2] ), .b(n122), .out(n128) );
  inv U194 ( .in(dataIn[2]), .out(n54) );
  oai12 U195 ( .b(n56), .c(n122), .a(n129), .out(n162) );
  nand2 U196 ( .a(\storedData[0][1] ), .b(n122), .out(n129) );
  inv U197 ( .in(dataIn[1]), .out(n56) );
  oai12 U199 ( .b(n58), .c(n122), .a(n130), .out(n161) );
  nand2 U200 ( .a(\storedData[0][0] ), .b(n122), .out(n130) );
  inv U201 ( .in(n131), .out(n122) );
  nor2 U202 ( .a(n61), .b(n143), .out(n131) );
  nand4 U203 ( .a(WE), .b(CS), .c(n132), .d(n133), .out(n61) );
  nor3 U204 ( .a(n134), .b(addr[5]), .c(addr[4]), .out(n133) );
  nand2 U205 ( .a(N80), .b(N81), .out(n134) );
  nor2 U206 ( .a(addr[3]), .b(OE), .out(n132) );
  inv U207 ( .in(dataIn[0]), .out(n58) );
  inv U208 ( .in(temp[7]), .out(n144) );
  inv U209 ( .in(temp[6]), .out(n146) );
  inv U210 ( .in(temp[5]), .out(n147) );
  inv U211 ( .in(temp[4]), .out(n148) );
  inv U212 ( .in(temp[3]), .out(n149) );
  inv U213 ( .in(temp[2]), .out(n150) );
  inv U214 ( .in(temp[1]), .out(n151) );
  inv U215 ( .in(temp[0]), .out(n152) );
  inv U216 ( .in(n41), .out(n145) );
  nand3 U217 ( .a(CS), .b(n135), .c(OE), .out(n41) );
  inv U218 ( .in(WE), .out(n135) );
  inv U219 ( .in(n225), .out(N65) );
  inv U220 ( .in(n226), .out(N67) );
  inv U221 ( .in(n227), .out(N69) );
  inv U222 ( .in(n228), .out(N71) );
  inv U223 ( .in(N20), .out(n229) );
  aoi22 U224 ( .a(\storedData[0][0] ), .b(n229), .c(\storedData[1][0] ), .d(
        N20), .out(n230) );
  aoi22 U225 ( .a(\storedData[2][0] ), .b(n229), .c(\storedData[3][0] ), .d(
        N20), .out(n231) );
  aoi22 U226 ( .a(\storedData[4][0] ), .b(n229), .c(\storedData[5][0] ), .d(
        N20), .out(n232) );
  aoi22 U227 ( .a(\storedData[6][0] ), .b(n229), .c(\storedData[7][0] ), .d(
        N20), .out(n233) );
  aoi22 U228 ( .a(\storedData[0][1] ), .b(n229), .c(\storedData[1][1] ), .d(
        N20), .out(n234) );
  aoi22 U229 ( .a(\storedData[2][1] ), .b(n229), .c(\storedData[3][1] ), .d(
        N20), .out(n235) );
  aoi22 U230 ( .a(\storedData[4][1] ), .b(n229), .c(\storedData[5][1] ), .d(
        N20), .out(n236) );
  aoi22 U231 ( .a(\storedData[6][1] ), .b(n229), .c(\storedData[7][1] ), .d(
        N20), .out(n237) );
  aoi22 U232 ( .a(\storedData[0][2] ), .b(n229), .c(\storedData[1][2] ), .d(
        N20), .out(n238) );
  aoi22 U233 ( .a(\storedData[2][2] ), .b(n229), .c(\storedData[3][2] ), .d(
        N20), .out(n239) );
  aoi22 U234 ( .a(\storedData[4][2] ), .b(n229), .c(\storedData[5][2] ), .d(
        N20), .out(n240) );
  aoi22 U235 ( .a(\storedData[6][2] ), .b(n229), .c(\storedData[7][2] ), .d(
        N20), .out(n241) );
  aoi22 U236 ( .a(\storedData[0][3] ), .b(n229), .c(\storedData[1][3] ), .d(
        N20), .out(n242) );
  aoi22 U237 ( .a(\storedData[2][3] ), .b(n229), .c(\storedData[3][3] ), .d(
        N20), .out(n243) );
  aoi22 U238 ( .a(\storedData[4][3] ), .b(n229), .c(\storedData[5][3] ), .d(
        N20), .out(n244) );
  aoi22 U239 ( .a(\storedData[6][3] ), .b(n229), .c(\storedData[7][3] ), .d(
        N20), .out(n245) );
  aoi22 U240 ( .a(\storedData[0][4] ), .b(n229), .c(\storedData[1][4] ), .d(
        N20), .out(n246) );
  aoi22 U241 ( .a(\storedData[2][4] ), .b(n229), .c(\storedData[3][4] ), .d(
        N20), .out(n247) );
  aoi22 U242 ( .a(\storedData[4][4] ), .b(n229), .c(\storedData[5][4] ), .d(
        N20), .out(n248) );
  aoi22 U243 ( .a(\storedData[6][4] ), .b(n229), .c(\storedData[7][4] ), .d(
        N20), .out(n249) );
  aoi22 U244 ( .a(\storedData[0][5] ), .b(n229), .c(\storedData[1][5] ), .d(
        N20), .out(n250) );
  aoi22 U245 ( .a(\storedData[2][5] ), .b(n229), .c(\storedData[3][5] ), .d(
        N20), .out(n251) );
  aoi22 U246 ( .a(\storedData[4][5] ), .b(n229), .c(\storedData[5][5] ), .d(
        N20), .out(n252) );
  aoi22 U247 ( .a(\storedData[6][5] ), .b(n229), .c(\storedData[7][5] ), .d(
        N20), .out(n253) );
  aoi22 U248 ( .a(\storedData[0][6] ), .b(n229), .c(\storedData[1][6] ), .d(
        N20), .out(n254) );
  aoi22 U249 ( .a(\storedData[2][6] ), .b(n229), .c(\storedData[3][6] ), .d(
        N20), .out(n255) );
  aoi22 U250 ( .a(\storedData[4][6] ), .b(n229), .c(\storedData[5][6] ), .d(
        N20), .out(n256) );
  aoi22 U251 ( .a(\storedData[6][6] ), .b(n229), .c(\storedData[7][6] ), .d(
        N20), .out(n257) );
  aoi22 U252 ( .a(\storedData[0][7] ), .b(n229), .c(\storedData[1][7] ), .d(
        N20), .out(n258) );
  aoi22 U253 ( .a(\storedData[2][7] ), .b(n229), .c(\storedData[3][7] ), .d(
        N20), .out(n259) );
  aoi22 U254 ( .a(\storedData[4][7] ), .b(n229), .c(\storedData[5][7] ), .d(
        N20), .out(n260) );
  aoi22 U255 ( .a(\storedData[6][7] ), .b(n229), .c(\storedData[7][7] ), .d(
        N20), .out(n261) );
endmodule
