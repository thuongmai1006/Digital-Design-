# File saved with Nlview 7.7.1 2023-07-26 3bc4126617 VDI=43 GEI=38 GUI=JA:21.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 18
property maxzoom 7.5
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #0095ff
property objecthighlight4 #8000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #eb591b
property overlaycolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 4
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 18
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new D_flipflop_RCA work:D_flipflop_RCA:NOFILE -nosplit
load symbol full_adder work:full_adder:NOFILE HIERBOX pinBus A input.left [3:0] pinBus B input.left [3:0] pinBus sum output.right [3:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol D_flip_flop work:D_flip_flop:NOFILE HIERBOX pin Q output.right pin clk input.left pin d input.left pin rst input.left boxcolor 1 fillcolor 2 minwidth 13%
load symbol D_flip_flop work:abstract:NOFILE HIERBOX pin Q output.right pin clk input.left pin d input.left pin rst input.left boxcolor 1 fillcolor 2 minwidth 13%
load symbol mux_2x1 work:mux_2x1:NOFILE HIERBOX pin A input.left pin B input.left pin mux output.right pin sel input.left boxcolor 1 fillcolor 2 minwidth 13%
load symbol mux_2x1 work:abstract:NOFILE HIERBOX pin A input.left pin B input.left pin mux output.right pin sel input.left boxcolor 1 fillcolor 2 minwidth 13%
load symbol RTL_MUX work MUX pin I0 input.left pin I1 input.left pin O output.right pin S input.bot fillcolor 1
load symbol RTL_REG_ASYNC__BREG_1 workCLR GEN pin C input.clk.left pin CLR input.neg.top pin D input.left pin Q output.right fillcolor 1
load symbol FA work:FA:NOFILE HIERBOX pin a input.left pin b input.left pin cin input.left pin co output.right pin s output.right boxcolor 1 fillcolor 2 minwidth 13%
load symbol FA work:abstract:NOFILE HIERBOX pin a input.left pin b input.left pin cin input.left pin co output.right pin s output.right boxcolor 1 fillcolor 2 minwidth 13%
load symbol RTL_OR0 work OR pin I0 input pin I1 input pin O output fillcolor 1
load symbol RTL_XOR0 work XOR pin I0 input pin I1 input pin O output fillcolor 1
load symbol RTL_AND work AND pin I0 input pin I1 input pin O output fillcolor 1
load port clk input -pg 1 -lvl 0 -x 0 -y 140
load port count input -pg 1 -lvl 0 -x 0 -y 480
load port rst input -pg 1 -lvl 0 -x 0 -y 540
load portBus out output [3:0] -attr @name out[3:0] -pg 1 -lvl 4 -x 2680 -y 90
load inst RCA full_adder work:full_adder:NOFILE -autohide -attr @cell(#000000) full_adder -attr @fillcolor #fafafa -pinBusAttr A @name A[3:0] -pinBusAttr B @name B[3:0] -pinBusAttr B @attr V=B\"0001\" -pinBusAttr sum @name sum[3:0] -pg 1 -lvl 1 -x 210 -y 390
load inst flipflop1 D_flip_flop work:D_flip_flop:NOFILE -autohide -attr @cell(#000000) D_flip_flop -attr @fillcolor #fafafa -pg 1 -lvl 3 -x 2400 -y 68
load inst flipflop2 D_flip_flop work:abstract:NOFILE -autohide -attr @cell(#000000) D_flip_flop -attr @fillcolor #fafafa -pg 1 -lvl 3 -x 2400 -y 246
load inst flipflop3 D_flip_flop work:abstract:NOFILE -autohide -attr @cell(#000000) D_flip_flop -attr @fillcolor #fafafa -pg 1 -lvl 3 -x 2400 -y 424
load inst flipflop4 D_flip_flop work:abstract:NOFILE -autohide -attr @cell(#000000) D_flip_flop -attr @fillcolor #fafafa -pg 1 -lvl 3 -x 2400 -y 602
load inst mux1 mux_2x1 work:mux_2x1:NOFILE -autohide -attr @cell(#000000) mux_2x1 -attr @fillcolor #fafafa -pg 1 -lvl 2 -x 1990 -y 58
load inst mux2 mux_2x1 work:abstract:NOFILE -autohide -attr @cell(#000000) mux_2x1 -attr @fillcolor #fafafa -pg 1 -lvl 2 -x 1990 -y 246
load inst mux3 mux_2x1 work:abstract:NOFILE -autohide -attr @cell(#000000) mux_2x1 -attr @fillcolor #fafafa -pg 1 -lvl 2 -x 1990 -y 424
load inst mux4 mux_2x1 work:abstract:NOFILE -autohide -attr @cell(#000000) mux_2x1 -attr @fillcolor #fafafa -pg 1 -lvl 2 -x 1990 -y 602
load inst mux3|mux_i RTL_MUX work -hier mux3 -attr @cell(#000000) RTL_MUX -attr @name mux_i -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 1 -x 2100 -y 454
load inst mux2|mux_i RTL_MUX work -hier mux2 -attr @cell(#000000) RTL_MUX -attr @name mux_i -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 1 -x 2100 -y 276
load inst mux1|mux_i RTL_MUX work -hier mux1 -attr @cell(#000000) RTL_MUX -attr @name mux_i -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 1 -x 2100 -y 88
load inst mux4|mux_i RTL_MUX work -hier mux4 -attr @cell(#000000) RTL_MUX -attr @name mux_i -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 1 -x 2100 -y 632
load inst flipflop4|Q_reg RTL_REG_ASYNC__BREG_1 workCLR -hier flipflop4 -attr @cell(#000000) RTL_REG_ASYNC -attr @name Q_reg -pg 1 -lvl 1 -x 2480 -y 642
load inst flipflop3|Q_reg RTL_REG_ASYNC__BREG_1 workCLR -hier flipflop3 -attr @cell(#000000) RTL_REG_ASYNC -attr @name Q_reg -pg 1 -lvl 1 -x 2480 -y 464
load inst flipflop2|Q_reg RTL_REG_ASYNC__BREG_1 workCLR -hier flipflop2 -attr @cell(#000000) RTL_REG_ASYNC -attr @name Q_reg -pg 1 -lvl 1 -x 2480 -y 286
load inst flipflop1|Q_reg RTL_REG_ASYNC__BREG_1 workCLR -hier flipflop1 -attr @cell(#000000) RTL_REG_ASYNC -attr @name Q_reg -pg 1 -lvl 1 -x 2480 -y 108
load inst RCA|adder1 FA work:FA:NOFILE -hier RCA -autohide -attr @cell(#000000) FA -attr @name adder1 -attr @fillcolor #fafafa -pg 1 -lvl 1 -x 350 -y 410
load inst RCA|adder2 FA work:abstract:NOFILE -hier RCA -autohide -attr @cell(#000000) FA -attr @name adder2 -attr @fillcolor #fafafa -pg 1 -lvl 1 -x 350 -y 766
load inst RCA|adder3 FA work:abstract:NOFILE -hier RCA -autohide -attr @cell(#000000) FA -attr @name adder3 -attr @fillcolor #fafafa -pg 1 -lvl 1 -x 350 -y 1084
load inst RCA|adder4 FA work:abstract:NOFILE -hier RCA -autohide -attr @cell(#000000) FA -attr @name adder4 -attr @fillcolor #fafafa -pinAttr co @attr n/c -pg 1 -lvl 2 -x 1100 -y 688
load inst RCA|adder1|co0_i RTL_OR0 work -hier RCA|adder1 -attr @cell(#000000) RTL_OR -attr @name co0_i -pg 1 -lvl 2 -x 660 -y 430
load inst RCA|adder1|co_i RTL_OR0 work -hier RCA|adder1 -attr @cell(#000000) RTL_OR -attr @name co_i -pg 1 -lvl 3 -x 810 -y 470
load inst RCA|adder1|s0_i RTL_XOR0 work -hier RCA|adder1 -attr @cell(#000000) RTL_XOR -attr @name s0_i -pg 1 -lvl 2 -x 660 -y 600
load inst RCA|adder1|s_i RTL_XOR0 work -hier RCA|adder1 -attr @cell(#000000) RTL_XOR -attr @name s_i -pg 1 -lvl 3 -x 810 -y 540
load inst RCA|adder1|w1_i RTL_AND work -hier RCA|adder1 -attr @cell(#000000) RTL_AND -attr @name w1_i -pg 1 -lvl 1 -x 470 -y 420
load inst RCA|adder1|w2_i RTL_AND work -hier RCA|adder1 -attr @cell(#000000) RTL_AND -attr @name w2_i -pg 1 -lvl 1 -x 470 -y 490
load inst RCA|adder1|w3_i RTL_AND work -hier RCA|adder1 -attr @cell(#000000) RTL_AND -attr @name w3_i -pg 1 -lvl 2 -x 660 -y 500
load inst RCA|adder2|co0_i RTL_OR0 work -hier RCA|adder2 -attr @cell(#000000) RTL_OR -attr @name co0_i -pg 1 -lvl 2 -x 660 -y 786
load inst RCA|adder2|co_i RTL_OR0 work -hier RCA|adder2 -attr @cell(#000000) RTL_OR -attr @name co_i -pg 1 -lvl 3 -x 810 -y 826
load inst RCA|adder2|s0_i RTL_XOR0 work -hier RCA|adder2 -attr @cell(#000000) RTL_XOR -attr @name s0_i -pg 1 -lvl 2 -x 660 -y 956
load inst RCA|adder2|s_i RTL_XOR0 work -hier RCA|adder2 -attr @cell(#000000) RTL_XOR -attr @name s_i -pg 1 -lvl 3 -x 810 -y 896
load inst RCA|adder2|w1_i RTL_AND work -hier RCA|adder2 -attr @cell(#000000) RTL_AND -attr @name w1_i -pg 1 -lvl 1 -x 470 -y 776
load inst RCA|adder2|w2_i RTL_AND work -hier RCA|adder2 -attr @cell(#000000) RTL_AND -attr @name w2_i -pg 1 -lvl 1 -x 470 -y 846
load inst RCA|adder2|w3_i RTL_AND work -hier RCA|adder2 -attr @cell(#000000) RTL_AND -attr @name w3_i -pg 1 -lvl 2 -x 660 -y 856
load inst RCA|adder3|co0_i RTL_OR0 work -hier RCA|adder3 -attr @cell(#000000) RTL_OR -attr @name co0_i -pg 1 -lvl 2 -x 660 -y 1104
load inst RCA|adder3|co_i RTL_OR0 work -hier RCA|adder3 -attr @cell(#000000) RTL_OR -attr @name co_i -pg 1 -lvl 3 -x 810 -y 1144
load inst RCA|adder3|s0_i RTL_XOR0 work -hier RCA|adder3 -attr @cell(#000000) RTL_XOR -attr @name s0_i -pg 1 -lvl 2 -x 660 -y 1274
load inst RCA|adder3|s_i RTL_XOR0 work -hier RCA|adder3 -attr @cell(#000000) RTL_XOR -attr @name s_i -pg 1 -lvl 3 -x 810 -y 1214
load inst RCA|adder3|w1_i RTL_AND work -hier RCA|adder3 -attr @cell(#000000) RTL_AND -attr @name w1_i -pg 1 -lvl 1 -x 470 -y 1094
load inst RCA|adder3|w2_i RTL_AND work -hier RCA|adder3 -attr @cell(#000000) RTL_AND -attr @name w2_i -pg 1 -lvl 1 -x 470 -y 1164
load inst RCA|adder3|w3_i RTL_AND work -hier RCA|adder3 -attr @cell(#000000) RTL_AND -attr @name w3_i -pg 1 -lvl 2 -x 660 -y 1174
load inst RCA|adder4|co0_i RTL_OR0 work -hier RCA|adder4 -attr @cell(#000000) RTL_OR -attr @name co0_i -pg 1 -lvl 2 -x 1410 -y 708
load inst RCA|adder4|co_i RTL_OR0 work -hier RCA|adder4 -attr @cell(#000000) RTL_OR -attr @name co_i -pg 1 -lvl 3 -x 1560 -y 748
load inst RCA|adder4|s0_i RTL_XOR0 work -hier RCA|adder4 -attr @cell(#000000) RTL_XOR -attr @name s0_i -pg 1 -lvl 2 -x 1410 -y 878
load inst RCA|adder4|s_i RTL_XOR0 work -hier RCA|adder4 -attr @cell(#000000) RTL_XOR -attr @name s_i -pg 1 -lvl 3 -x 1560 -y 818
load inst RCA|adder4|w1_i RTL_AND work -hier RCA|adder4 -attr @cell(#000000) RTL_AND -attr @name w1_i -pg 1 -lvl 1 -x 1220 -y 698
load inst RCA|adder4|w2_i RTL_AND work -hier RCA|adder4 -attr @cell(#000000) RTL_AND -attr @name w2_i -pg 1 -lvl 1 -x 1220 -y 768
load inst RCA|adder4|w3_i RTL_AND work -hier RCA|adder4 -attr @cell(#000000) RTL_AND -attr @name w3_i -pg 1 -lvl 2 -x 1410 -y 778
load net <const0> -ground -pin RCA B[3] -pin RCA B[2] -pin RCA B[1]
load net <const1> -power -attr @rip(#000000) 0 -pin RCA B[0]
load net clk -port clk -pin flipflop1 clk -pin flipflop2 clk -pin flipflop3 clk -pin flipflop4 clk
netloc clk 1 0 3 NJ 140 1900J 188 2350
load net count -port count -pin mux1 sel -pin mux2 sel -pin mux3 sel -pin mux4 sel
netloc count 1 0 2 40J 1430 1920
load net incremented[0] -attr @rip(#000000) sum[0] -pin RCA sum[0] -pin mux1 A
load net incremented[1] -attr @rip(#000000) sum[1] -pin RCA sum[1] -pin mux2 A
load net incremented[2] -attr @rip(#000000) sum[2] -pin RCA sum[2] -pin mux3 A
load net incremented[3] -attr @rip(#000000) sum[3] -pin RCA sum[3] -pin mux4 A
load net mux_out_0 -pin flipflop1 d -pin mux1 mux
netloc mux_out_0 1 2 1 2310 88n
load net mux_out_1 -pin flipflop2 d -pin mux2 mux
netloc mux_out_1 1 2 1 2330 276n
load net mux_out_2 -pin flipflop3 d -pin mux3 mux
netloc mux_out_2 1 2 1 2290 454n
load net mux_out_3 -pin flipflop4 d -pin mux4 mux
netloc mux_out_3 1 2 1 2290 632n
load net out[0] -attr @rip(#000000) 0 -pin RCA A[0] -pin flipflop1 Q -pin mux1 B -port out[0]
load net out[1] -attr @rip(#000000) 1 -pin RCA A[1] -pin flipflop2 Q -pin mux2 B -port out[1]
load net out[2] -attr @rip(#000000) 2 -pin RCA A[2] -pin flipflop3 Q -pin mux3 B -port out[2]
load net out[3] -attr @rip(#000000) 3 -pin RCA A[3] -pin flipflop4 Q -pin mux4 B -port out[3]
load net rst -pin flipflop1 rst -pin flipflop2 rst -pin flipflop3 rst -pin flipflop4 rst -port rst
netloc rst 1 0 3 20J 1450 1940J 732 2310
load net mux3|A -attr @name A -hierPin mux3 A -pin mux3|mux_i I0
netloc mux3|A 1 0 1 N 444
load net mux3|B -attr @name B -hierPin mux3 B -pin mux3|mux_i I1
netloc mux3|B 1 0 1 N 464
load net mux3|mux -attr @name mux -hierPin mux3 mux -pin mux3|mux_i O
netloc mux3|mux 1 1 1 N 454
load net mux3|sel -attr @name sel -hierPin mux3 sel -pin mux3|mux_i S
netloc mux3|sel 1 0 1 N 514
load net mux2|A -attr @name A -hierPin mux2 A -pin mux2|mux_i I0
netloc mux2|A 1 0 1 N 266
load net mux2|B -attr @name B -hierPin mux2 B -pin mux2|mux_i I1
netloc mux2|B 1 0 1 N 286
load net mux2|mux -attr @name mux -hierPin mux2 mux -pin mux2|mux_i O
netloc mux2|mux 1 1 1 N 276
load net mux2|sel -attr @name sel -hierPin mux2 sel -pin mux2|mux_i S
netloc mux2|sel 1 0 1 N 336
load net mux1|A -attr @name A -hierPin mux1 A -pin mux1|mux_i I0
netloc mux1|A 1 0 1 N 78
load net mux1|B -attr @name B -hierPin mux1 B -pin mux1|mux_i I1
netloc mux1|B 1 0 1 N 98
load net mux1|mux -attr @name mux -hierPin mux1 mux -pin mux1|mux_i O
netloc mux1|mux 1 1 1 N 88
load net mux1|sel -attr @name sel -hierPin mux1 sel -pin mux1|mux_i S
netloc mux1|sel 1 0 1 N 148
load net mux4|A -attr @name A -hierPin mux4 A -pin mux4|mux_i I0
netloc mux4|A 1 0 1 N 622
load net mux4|B -attr @name B -hierPin mux4 B -pin mux4|mux_i I1
netloc mux4|B 1 0 1 N 642
load net mux4|mux -attr @name mux -hierPin mux4 mux -pin mux4|mux_i O
netloc mux4|mux 1 1 1 N 632
load net mux4|sel -attr @name sel -hierPin mux4 sel -pin mux4|mux_i S
netloc mux4|sel 1 0 1 N 692
load net flipflop4|Q -attr @name Q -hierPin flipflop4 Q -pin flipflop4|Q_reg Q
netloc flipflop4|Q 1 1 1 N 642
load net flipflop4|clk -attr @name clk -hierPin flipflop4 clk -pin flipflop4|Q_reg C
netloc flipflop4|clk 1 0 1 N 632
load net flipflop4|d -attr @name d -hierPin flipflop4 d -pin flipflop4|Q_reg D
netloc flipflop4|d 1 0 1 N 652
load net flipflop4|rst -attr @name rst -hierPin flipflop4 rst -pin flipflop4|Q_reg CLR
netloc flipflop4|rst 1 0 1 2430 582n
load net flipflop3|Q -attr @name Q -hierPin flipflop3 Q -pin flipflop3|Q_reg Q
netloc flipflop3|Q 1 1 1 N 464
load net flipflop3|clk -attr @name clk -hierPin flipflop3 clk -pin flipflop3|Q_reg C
netloc flipflop3|clk 1 0 1 N 454
load net flipflop3|d -attr @name d -hierPin flipflop3 d -pin flipflop3|Q_reg D
netloc flipflop3|d 1 0 1 N 474
load net flipflop3|rst -attr @name rst -hierPin flipflop3 rst -pin flipflop3|Q_reg CLR
netloc flipflop3|rst 1 0 1 2430 404n
load net flipflop2|Q -attr @name Q -hierPin flipflop2 Q -pin flipflop2|Q_reg Q
netloc flipflop2|Q 1 1 1 N 286
load net flipflop2|clk -attr @name clk -hierPin flipflop2 clk -pin flipflop2|Q_reg C
netloc flipflop2|clk 1 0 1 N 276
load net flipflop2|d -attr @name d -hierPin flipflop2 d -pin flipflop2|Q_reg D
netloc flipflop2|d 1 0 1 N 296
load net flipflop2|rst -attr @name rst -hierPin flipflop2 rst -pin flipflop2|Q_reg CLR
netloc flipflop2|rst 1 0 1 2430 226n
load net flipflop1|Q -attr @name Q -hierPin flipflop1 Q -pin flipflop1|Q_reg Q
netloc flipflop1|Q 1 1 1 N 108
load net flipflop1|clk -attr @name clk -hierPin flipflop1 clk -pin flipflop1|Q_reg C
netloc flipflop1|clk 1 0 1 N 98
load net flipflop1|d -attr @name d -hierPin flipflop1 d -pin flipflop1|Q_reg D
netloc flipflop1|d 1 0 1 N 118
load net flipflop1|rst -attr @name rst -hierPin flipflop1 rst -pin flipflop1|Q_reg CLR
netloc flipflop1|rst 1 0 1 2430 48n
load net RCA|<const0> -ground -attr @name <const0> -pin RCA|adder1 cin
load net RCA|A[0] -attr @rip A[0] -attr @name A[0] -hierPin RCA A[0] -pin RCA|adder1 a
load net RCA|A[1] -attr @rip A[1] -attr @name A[1] -hierPin RCA A[1] -pin RCA|adder2 a
load net RCA|A[2] -attr @rip A[2] -attr @name A[2] -hierPin RCA A[2] -pin RCA|adder3 a
load net RCA|A[3] -attr @rip A[3] -attr @name A[3] -hierPin RCA A[3] -pin RCA|adder4 a
load net RCA|B[0] -attr @rip B[0] -attr @name B[0] -hierPin RCA B[0] -pin RCA|adder1 b
load net RCA|B[1] -attr @rip B[1] -attr @name B[1] -hierPin RCA B[1] -pin RCA|adder2 b
load net RCA|B[2] -attr @rip B[2] -attr @name B[2] -hierPin RCA B[2] -pin RCA|adder3 b
load net RCA|B[3] -attr @rip B[3] -attr @name B[3] -hierPin RCA B[3] -pin RCA|adder4 b
load net RCA|c0 -attr @name c0 -pin RCA|adder1 co -pin RCA|adder2 cin
netloc RCA|c0 1 0 2 280 350 970
load net RCA|c1 -attr @name c1 -pin RCA|adder2 co -pin RCA|adder3 cin
netloc RCA|c1 1 0 2 300 700 970
load net RCA|c2 -attr @name c2 -pin RCA|adder3 co -pin RCA|adder4 cin
netloc RCA|c2 1 1 1 1030 798n
load net RCA|sum[0] -attr @rip 0 -attr @name sum[0] -hierPin RCA sum[0] -pin RCA|adder1 s
load net RCA|sum[1] -attr @rip 1 -attr @name sum[1] -hierPin RCA sum[1] -pin RCA|adder2 s
load net RCA|sum[2] -attr @rip 2 -attr @name sum[2] -hierPin RCA sum[2] -pin RCA|adder3 s
load net RCA|sum[3] -attr @rip 3 -attr @name sum[3] -hierPin RCA sum[3] -pin RCA|adder4 s
load net RCA|adder1|a -attr @name a -hierPin RCA|adder1 a -pin RCA|adder1|s0_i I0 -pin RCA|adder1|w2_i I0 -pin RCA|adder1|w3_i I0
netloc RCA|adder1|a 1 0 2 380 540 590
load net RCA|adder1|b -attr @name b -hierPin RCA|adder1 b -pin RCA|adder1|s0_i I1 -pin RCA|adder1|w1_i I0 -pin RCA|adder1|w2_i I1
netloc RCA|adder1|b 1 0 2 400 560 570
load net RCA|adder1|cin -attr @name cin -hierPin RCA|adder1 cin -pin RCA|adder1|s_i I1 -pin RCA|adder1|w1_i I1 -pin RCA|adder1|w3_i I1
netloc RCA|adder1|cin 1 0 3 420 580 610 550 NJ
load net RCA|adder1|co -attr @name co -hierPin RCA|adder1 co -pin RCA|adder1|co_i O
netloc RCA|adder1|co 1 3 1 N 470
load net RCA|adder1|co0 -attr @name co0 -pin RCA|adder1|co0_i O -pin RCA|adder1|co_i I0
netloc RCA|adder1|co0 1 2 1 760 430n
load net RCA|adder1|s -attr @name s -hierPin RCA|adder1 s -pin RCA|adder1|s_i O
netloc RCA|adder1|s 1 3 1 N 540
load net RCA|adder1|s0 -attr @name s0 -pin RCA|adder1|s0_i O -pin RCA|adder1|s_i I0
netloc RCA|adder1|s0 1 2 1 760 530n
load net RCA|adder1|w1 -attr @name w1 -pin RCA|adder1|co0_i I0 -pin RCA|adder1|w1_i O
netloc RCA|adder1|w1 1 1 1 N 420
load net RCA|adder1|w2 -attr @name w2 -pin RCA|adder1|co0_i I1 -pin RCA|adder1|w2_i O
netloc RCA|adder1|w2 1 1 1 570 440n
load net RCA|adder1|w3 -attr @name w3 -pin RCA|adder1|co_i I1 -pin RCA|adder1|w3_i O
netloc RCA|adder1|w3 1 2 1 760 480n
load net RCA|adder2|a -attr @name a -hierPin RCA|adder2 a -pin RCA|adder2|s0_i I0 -pin RCA|adder2|w2_i I0 -pin RCA|adder2|w3_i I0
netloc RCA|adder2|a 1 0 2 380 896 590
load net RCA|adder2|b -attr @name b -hierPin RCA|adder2 b -pin RCA|adder2|s0_i I1 -pin RCA|adder2|w1_i I0 -pin RCA|adder2|w2_i I1
netloc RCA|adder2|b 1 0 2 400 916 570
load net RCA|adder2|cin -attr @name cin -hierPin RCA|adder2 cin -pin RCA|adder2|s_i I1 -pin RCA|adder2|w1_i I1 -pin RCA|adder2|w3_i I1
netloc RCA|adder2|cin 1 0 3 420 936 610 906 NJ
load net RCA|adder2|co -attr @name co -hierPin RCA|adder2 co -pin RCA|adder2|co_i O
netloc RCA|adder2|co 1 3 1 N 826
load net RCA|adder2|co0 -attr @name co0 -pin RCA|adder2|co0_i O -pin RCA|adder2|co_i I0
netloc RCA|adder2|co0 1 2 1 760 786n
load net RCA|adder2|s -attr @name s -hierPin RCA|adder2 s -pin RCA|adder2|s_i O
netloc RCA|adder2|s 1 3 1 N 896
load net RCA|adder2|s0 -attr @name s0 -pin RCA|adder2|s0_i O -pin RCA|adder2|s_i I0
netloc RCA|adder2|s0 1 2 1 760 886n
load net RCA|adder2|w1 -attr @name w1 -pin RCA|adder2|co0_i I0 -pin RCA|adder2|w1_i O
netloc RCA|adder2|w1 1 1 1 N 776
load net RCA|adder2|w2 -attr @name w2 -pin RCA|adder2|co0_i I1 -pin RCA|adder2|w2_i O
netloc RCA|adder2|w2 1 1 1 570 796n
load net RCA|adder2|w3 -attr @name w3 -pin RCA|adder2|co_i I1 -pin RCA|adder2|w3_i O
netloc RCA|adder2|w3 1 2 1 760 836n
load net RCA|adder3|a -attr @name a -hierPin RCA|adder3 a -pin RCA|adder3|s0_i I0 -pin RCA|adder3|w2_i I0 -pin RCA|adder3|w3_i I0
netloc RCA|adder3|a 1 0 2 380 1214 590
load net RCA|adder3|b -attr @name b -hierPin RCA|adder3 b -pin RCA|adder3|s0_i I1 -pin RCA|adder3|w1_i I0 -pin RCA|adder3|w2_i I1
netloc RCA|adder3|b 1 0 2 400 1234 570
load net RCA|adder3|cin -attr @name cin -hierPin RCA|adder3 cin -pin RCA|adder3|s_i I1 -pin RCA|adder3|w1_i I1 -pin RCA|adder3|w3_i I1
netloc RCA|adder3|cin 1 0 3 420 1254 610 1224 NJ
load net RCA|adder3|co -attr @name co -hierPin RCA|adder3 co -pin RCA|adder3|co_i O
netloc RCA|adder3|co 1 3 1 N 1144
load net RCA|adder3|co0 -attr @name co0 -pin RCA|adder3|co0_i O -pin RCA|adder3|co_i I0
netloc RCA|adder3|co0 1 2 1 760 1104n
load net RCA|adder3|s -attr @name s -hierPin RCA|adder3 s -pin RCA|adder3|s_i O
netloc RCA|adder3|s 1 3 1 N 1214
load net RCA|adder3|s0 -attr @name s0 -pin RCA|adder3|s0_i O -pin RCA|adder3|s_i I0
netloc RCA|adder3|s0 1 2 1 760 1204n
load net RCA|adder3|w1 -attr @name w1 -pin RCA|adder3|co0_i I0 -pin RCA|adder3|w1_i O
netloc RCA|adder3|w1 1 1 1 N 1094
load net RCA|adder3|w2 -attr @name w2 -pin RCA|adder3|co0_i I1 -pin RCA|adder3|w2_i O
netloc RCA|adder3|w2 1 1 1 570 1114n
load net RCA|adder3|w3 -attr @name w3 -pin RCA|adder3|co_i I1 -pin RCA|adder3|w3_i O
netloc RCA|adder3|w3 1 2 1 760 1154n
load net RCA|adder4|a -attr @name a -hierPin RCA|adder4 a -pin RCA|adder4|s0_i I0 -pin RCA|adder4|w2_i I0 -pin RCA|adder4|w3_i I0
netloc RCA|adder4|a 1 0 2 1130 818 1340
load net RCA|adder4|b -attr @name b -hierPin RCA|adder4 b -pin RCA|adder4|s0_i I1 -pin RCA|adder4|w1_i I0 -pin RCA|adder4|w2_i I1
netloc RCA|adder4|b 1 0 2 1150 838 1320
load net RCA|adder4|cin -attr @name cin -hierPin RCA|adder4 cin -pin RCA|adder4|s_i I1 -pin RCA|adder4|w1_i I1 -pin RCA|adder4|w3_i I1
netloc RCA|adder4|cin 1 0 3 1170 858 1360 828 NJ
load net RCA|adder4|co -attr @name co -hierPin RCA|adder4 co -pin RCA|adder4|co_i O
netloc RCA|adder4|co 1 3 1 N 748
load net RCA|adder4|co0 -attr @name co0 -pin RCA|adder4|co0_i O -pin RCA|adder4|co_i I0
netloc RCA|adder4|co0 1 2 1 1510 708n
load net RCA|adder4|s -attr @name s -hierPin RCA|adder4 s -pin RCA|adder4|s_i O
netloc RCA|adder4|s 1 3 1 N 818
load net RCA|adder4|s0 -attr @name s0 -pin RCA|adder4|s0_i O -pin RCA|adder4|s_i I0
netloc RCA|adder4|s0 1 2 1 1510 808n
load net RCA|adder4|w1 -attr @name w1 -pin RCA|adder4|co0_i I0 -pin RCA|adder4|w1_i O
netloc RCA|adder4|w1 1 1 1 N 698
load net RCA|adder4|w2 -attr @name w2 -pin RCA|adder4|co0_i I1 -pin RCA|adder4|w2_i O
netloc RCA|adder4|w2 1 1 1 1320 718n
load net RCA|adder4|w3 -attr @name w3 -pin RCA|adder4|co_i I1 -pin RCA|adder4|w3_i O
netloc RCA|adder4|w3 1 2 1 1510 758n
load netBundle @RCA|A 4 RCA|A[3] RCA|A[2] RCA|A[1] RCA|A[0] -autobundled
netbloc @RCA|A 1 0 2 260 1026 990
load netBundle @RCA|B 4 RCA|B[3] RCA|B[2] RCA|B[1] RCA|B[0] -autobundled
netbloc @RCA|B 1 0 2 240 1344 1050
load netBundle @RCA|sum 4 RCA|sum[3] RCA|sum[2] RCA|sum[1] RCA|sum[0] -autobundled
netbloc @RCA|sum 1 1 2 1010 630 1750
load netBundle @out 4 out[3] out[2] out[1] out[0] -autobundled
netbloc @out 1 0 4 60 1410 1880 752 NJ 752 2660
load netBundle @incremented 4 incremented[3] incremented[2] incremented[1] incremented[0] -autobundled
netbloc @incremented 1 1 1 1860 78n
levelinfo -pg 1 0 210 1990 2400 2680
levelinfo -hier RCA * 350 1100 *
levelinfo -hier flipflop1 * 2480 *
levelinfo -hier flipflop2 * 2480 *
levelinfo -hier flipflop3 * 2480 *
levelinfo -hier flipflop4 * 2480 *
levelinfo -hier mux1 * 2100 *
levelinfo -hier mux2 * 2100 *
levelinfo -hier mux3 * 2100 *
levelinfo -hier mux4 * 2100 *
levelinfo -hier RCA|adder1 * 470 660 810 *
levelinfo -hier RCA|adder2 * 470 660 810 *
levelinfo -hier RCA|adder3 * 470 660 810 *
levelinfo -hier RCA|adder4 * 1220 1410 1560 *
pagesize -pg 1 -db -bbox -sgen -90 -10 2780 1460
pagesize -hier RCA -db -bbox -sgen 210 340 1780 1360
pagesize -hier flipflop1 -db -bbox -sgen 2400 38 2610 168
pagesize -hier flipflop2 -db -bbox -sgen 2400 216 2610 346
pagesize -hier flipflop3 -db -bbox -sgen 2400 394 2610 524
pagesize -hier flipflop4 -db -bbox -sgen 2400 572 2610 702
pagesize -hier mux1 -db -bbox -sgen 1990 28 2230 158
pagesize -hier mux2 -db -bbox -sgen 1990 216 2230 346
pagesize -hier mux3 -db -bbox -sgen 1990 394 2230 524
pagesize -hier mux4 -db -bbox -sgen 1990 572 2230 702
pagesize -hier RCA|adder1 -db -bbox -sgen 350 380 920 640
pagesize -hier RCA|adder2 -db -bbox -sgen 350 736 920 996
pagesize -hier RCA|adder3 -db -bbox -sgen 350 1054 920 1314
pagesize -hier RCA|adder4 -db -bbox -sgen 1100 658 1670 918
show
zoom 0.305604
scrollpos -1137 -182
#
# initialize ictrl to current module D_flipflop_RCA work:D_flipflop_RCA:NOFILE
ictrl init topinfo |
