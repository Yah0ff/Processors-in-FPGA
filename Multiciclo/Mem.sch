<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="XLXN_44" />
        <signal name="CLK" />
        <signal name="XLXN_46" />
        <signal name="en" />
        <signal name="Din(31:0)" />
        <signal name="XLXN_49(31:0)" />
        <signal name="wr" />
        <signal name="XLXN_51" />
        <signal name="XLXN_23" />
        <signal name="we" />
        <signal name="addrwr(31:0)" />
        <signal name="addrrd(31:0)" />
        <signal name="XLXN_30(31:0)" />
        <signal name="XLXN_57(31:0)" />
        <signal name="XLXN_40(31:0)" />
        <signal name="XLXN_59(31:0)" />
        <signal name="XLXN_43(31:0)" />
        <signal name="Dout(31:0)" />
        <signal name="XLXN_62(31:0)" />
        <signal name="XLXN_33" />
        <signal name="XLXN_34(7:0)" />
        <signal name="XLXN_35(7:0)" />
        <signal name="XLXN_66(7:0)" />
        <signal name="CtrlDat(5:0)" />
        <signal name="XLXN_68(5:0)" />
        <signal name="CtrlDat(2:0)" />
        <signal name="CtrlDat(5:3)" />
        <signal name="GPIO1" />
        <signal name="GPIO2" />
        <signal name="XLXN_73" />
        <signal name="XLXN_74" />
        <signal name="GPIO3" />
        <signal name="GPIO4" />
        <signal name="XLXN_77" />
        <signal name="XLXN_78(31:0)" />
        <signal name="XLXN_79(7:0)" />
        <signal name="XLXN_80(7:0)" />
        <signal name="XLXN_81(31:0)" />
        <signal name="XLXN_82" />
        <port polarity="Input" name="CLK" />
        <port polarity="Input" name="Din(31:0)" />
        <port polarity="Input" name="we" />
        <port polarity="Input" name="addrwr(31:0)" />
        <port polarity="Input" name="addrrd(31:0)" />
        <port polarity="Output" name="Dout(31:0)" />
        <port polarity="Input" name="CtrlDat(5:0)" />
        <port polarity="BiDirectional" name="GPIO1" />
        <port polarity="BiDirectional" name="GPIO2" />
        <port polarity="BiDirectional" name="GPIO3" />
        <port polarity="BiDirectional" name="GPIO4" />
        <blockdef name="MemCodigo">
            <timestamp>2026-3-25T1:19:12</timestamp>
            <rect width="256" x="64" y="-384" height="384" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-364" height="24" />
            <line x2="384" y1="-352" y2="-352" x1="320" />
        </blockdef>
        <blockdef name="DecodificadorMem">
            <timestamp>2026-5-21T2:31:10</timestamp>
            <line x2="384" y1="96" y2="96" x1="320" />
            <line x2="384" y1="32" y2="32" x1="320" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
            <rect width="256" x="64" y="-192" height="320" />
        </blockdef>
        <blockdef name="constant">
            <timestamp>2006-1-1T10:10:10</timestamp>
            <rect width="112" x="0" y="0" height="64" />
            <line x2="112" y1="32" y2="32" x1="144" />
        </blockdef>
        <blockdef name="MuxDecoMem">
            <timestamp>2026-5-21T2:36:13</timestamp>
            <rect width="64" x="0" y="20" height="24" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="416" y="-236" height="24" />
            <line x2="480" y1="-224" y2="-224" x1="416" />
            <rect width="64" x="416" y="-44" height="24" />
            <line x2="480" y1="-32" y2="-32" x1="416" />
            <rect width="352" x="64" y="-256" height="320" />
        </blockdef>
        <blockdef name="MemStack">
            <timestamp>2026-5-15T17:1:34</timestamp>
            <rect width="256" x="64" y="-384" height="384" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-364" height="24" />
            <line x2="384" y1="-352" y2="-352" x1="320" />
        </blockdef>
        <blockdef name="MemoDatos">
            <timestamp>2026-5-17T23:31:40</timestamp>
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <rect width="64" x="320" y="-428" height="24" />
            <line x2="384" y1="-416" y2="-416" x1="320" />
            <rect width="256" x="64" y="-448" height="512" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="20" height="24" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
        </blockdef>
        <blockdef name="MemGPIO">
            <timestamp>2026-5-21T2:34:55</timestamp>
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="0" y="20" height="24" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="320" y="-428" height="24" />
            <line x2="384" y1="-416" y2="-416" x1="320" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <rect width="256" x="64" y="-448" height="528" />
        </blockdef>
        <block symbolname="MemCodigo" name="XLXI_4">
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="en" name="en" />
            <blockpin signalname="XLXN_23" name="wr" />
            <blockpin signalname="XLXN_79(7:0)" name="addrrd(7:0)" />
            <blockpin signalname="XLXN_80(7:0)" name="addrwr(7:0)" />
            <blockpin signalname="Din(31:0)" name="din(31:0)" />
            <blockpin signalname="XLXN_43(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="DecodificadorMem" name="XLXI_8">
            <blockpin signalname="we" name="we_in" />
            <blockpin signalname="addrwr(31:0)" name="dir(31:0)" />
            <blockpin signalname="XLXN_23" name="we_code" />
            <blockpin signalname="wr" name="we_data" />
            <blockpin signalname="XLXN_33" name="we_stack" />
            <blockpin signalname="XLXN_80(7:0)" name="dir_out(7:0)" />
            <blockpin signalname="XLXN_77" name="we_gpio" />
        </block>
        <block symbolname="constant" name="XLXI_12">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="en" name="O" />
        </block>
        <block symbolname="MuxDecoMem" name="XLXI_15">
            <blockpin signalname="addrrd(31:0)" name="dir(31:0)" />
            <blockpin signalname="XLXN_43(31:0)" name="mem_code(31:0)" />
            <blockpin signalname="XLXN_30(31:0)" name="mem_data(31:0)" />
            <blockpin signalname="XLXN_40(31:0)" name="mem_stack(31:0)" />
            <blockpin signalname="Dout(31:0)" name="data_out(31:0)" />
            <blockpin signalname="XLXN_79(7:0)" name="dir_out(7:0)" />
            <blockpin signalname="XLXN_81(31:0)" name="mem_gpio(31:0)" />
        </block>
        <block symbolname="MemStack" name="XLXI_16">
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="en" name="en" />
            <blockpin signalname="XLXN_33" name="wr" />
            <blockpin signalname="XLXN_79(7:0)" name="addrrd(7:0)" />
            <blockpin signalname="XLXN_80(7:0)" name="addrwr(7:0)" />
            <blockpin signalname="Din(31:0)" name="din(31:0)" />
            <blockpin signalname="XLXN_40(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="MemoDatos" name="XLXI_17">
            <blockpin signalname="CLK" name="Clk" />
            <blockpin signalname="en" name="En" />
            <blockpin signalname="XLXN_30(31:0)" name="dout(31:0)" />
            <blockpin signalname="XLXN_79(7:0)" name="addrrd(7:0)" />
            <blockpin signalname="XLXN_80(7:0)" name="addrwr(7:0)" />
            <blockpin signalname="CtrlDat(5:3)" name="LoadSel(2:0)" />
            <blockpin signalname="Din(31:0)" name="Din(31:0)" />
            <blockpin signalname="CtrlDat(2:0)" name="StoreSel(2:0)" />
            <blockpin signalname="wr" name="we" />
        </block>
        <block symbolname="MemGPIO" name="XLXI_24">
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="XLXN_82" name="rst" />
            <blockpin signalname="en" name="en" />
            <blockpin signalname="XLXN_77" name="wr" />
            <blockpin signalname="Din(31:0)" name="din(31:0)" />
            <blockpin signalname="GPIO1" name="gpio0" />
            <blockpin signalname="GPIO2" name="gpio1" />
            <blockpin signalname="GPIO3" name="gpio2" />
            <blockpin signalname="GPIO4" name="gpio3" />
            <blockpin signalname="XLXN_81(31:0)" name="dout(31:0)" />
            <blockpin signalname="XLXN_79(7:0)" name="addrrd(7:0)" />
            <blockpin signalname="XLXN_80(7:0)" name="addrwr(7:0)" />
        </block>
        <block symbolname="constant" name="XLXI_25">
            <attr value="0" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_82" name="O" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <instance x="1936" y="816" name="XLXI_4" orien="R0">
        </instance>
        <branch name="CLK">
            <wire x2="1152" y1="1024" y2="1024" x1="1072" />
            <wire x2="1952" y1="1024" y2="1024" x1="1152" />
            <wire x2="1152" y1="1024" y2="1680" x1="1152" />
            <wire x2="1952" y1="1680" y2="1680" x1="1152" />
            <wire x2="1152" y1="1680" y2="2176" x1="1152" />
            <wire x2="1968" y1="2176" y2="2176" x1="1152" />
            <wire x2="1936" y1="464" y2="464" x1="1152" />
            <wire x2="1152" y1="464" y2="1024" x1="1152" />
        </branch>
        <branch name="en">
            <wire x2="1232" y1="1088" y2="1088" x1="1120" />
            <wire x2="1952" y1="1088" y2="1088" x1="1232" />
            <wire x2="1232" y1="1088" y2="1744" x1="1232" />
            <wire x2="1952" y1="1744" y2="1744" x1="1232" />
            <wire x2="1232" y1="1744" y2="2304" x1="1232" />
            <wire x2="1968" y1="2304" y2="2304" x1="1232" />
            <wire x2="1936" y1="528" y2="528" x1="1232" />
            <wire x2="1232" y1="528" y2="1088" x1="1232" />
        </branch>
        <branch name="Din(31:0)">
            <wire x2="1536" y1="1344" y2="1344" x1="992" />
            <wire x2="1952" y1="1344" y2="1344" x1="1536" />
            <wire x2="1536" y1="1344" y2="2000" x1="1536" />
            <wire x2="1952" y1="2000" y2="2000" x1="1536" />
            <wire x2="1536" y1="2000" y2="2496" x1="1536" />
            <wire x2="1968" y1="2496" y2="2496" x1="1536" />
            <wire x2="1936" y1="784" y2="784" x1="1536" />
            <wire x2="1536" y1="784" y2="1344" x1="1536" />
        </branch>
        <instance x="336" y="1248" name="XLXI_8" orien="R0">
        </instance>
        <branch name="wr">
            <wire x2="1952" y1="1152" y2="1152" x1="720" />
        </branch>
        <branch name="XLXN_23">
            <wire x2="912" y1="1088" y2="1088" x1="720" />
            <wire x2="1936" y1="592" y2="592" x1="912" />
            <wire x2="912" y1="592" y2="1088" x1="912" />
        </branch>
        <branch name="we">
            <wire x2="336" y1="1088" y2="1088" x1="304" />
        </branch>
        <branch name="addrwr(31:0)">
            <wire x2="336" y1="1216" y2="1216" x1="304" />
        </branch>
        <branch name="addrrd(31:0)">
            <wire x2="2464" y1="192" y2="192" x1="880" />
            <wire x2="2464" y1="192" y2="752" x1="2464" />
            <wire x2="2592" y1="752" y2="752" x1="2464" />
        </branch>
        <branch name="XLXN_30(31:0)">
            <wire x2="2448" y1="1024" y2="1024" x1="2336" />
            <wire x2="2448" y1="880" y2="1024" x1="2448" />
            <wire x2="2592" y1="880" y2="880" x1="2448" />
        </branch>
        <instance x="976" y="1056" name="XLXI_12" orien="R0">
        </instance>
        <branch name="XLXN_40(31:0)">
            <wire x2="2464" y1="1680" y2="1680" x1="2336" />
            <wire x2="2464" y1="944" y2="1680" x1="2464" />
            <wire x2="2592" y1="944" y2="944" x1="2464" />
        </branch>
        <branch name="XLXN_43(31:0)">
            <wire x2="2448" y1="464" y2="464" x1="2320" />
            <wire x2="2448" y1="464" y2="816" x1="2448" />
            <wire x2="2592" y1="816" y2="816" x1="2448" />
        </branch>
        <instance x="2592" y="976" name="XLXI_15" orien="R0">
        </instance>
        <branch name="Dout(31:0)">
            <wire x2="3232" y1="752" y2="752" x1="3072" />
        </branch>
        <instance x="1952" y="2032" name="XLXI_16" orien="R0">
        </instance>
        <branch name="XLXN_33">
            <wire x2="816" y1="1280" y2="1280" x1="720" />
            <wire x2="816" y1="1280" y2="1808" x1="816" />
            <wire x2="1952" y1="1808" y2="1808" x1="816" />
        </branch>
        <instance x="1952" y="1440" name="XLXI_17" orien="R0">
        </instance>
        <branch name="CtrlDat(5:0)">
            <wire x2="1616" y1="1584" y2="1584" x1="1008" />
            <wire x2="1616" y1="1408" y2="1472" x1="1616" />
            <wire x2="1616" y1="1472" y2="1488" x1="1616" />
            <wire x2="1616" y1="1488" y2="1584" x1="1616" />
        </branch>
        <bustap x2="1712" y1="1408" y2="1408" x1="1616" />
        <bustap x2="1712" y1="1472" y2="1472" x1="1616" />
        <branch name="CtrlDat(2:0)">
            <wire x2="1952" y1="1472" y2="1472" x1="1712" />
        </branch>
        <branch name="CtrlDat(5:3)">
            <wire x2="1952" y1="1408" y2="1408" x1="1712" />
        </branch>
        <iomarker fontsize="28" x="1072" y="1024" name="CLK" orien="R180" />
        <iomarker fontsize="28" x="304" y="1088" name="we" orien="R180" />
        <iomarker fontsize="28" x="304" y="1216" name="addrwr(31:0)" orien="R180" />
        <iomarker fontsize="28" x="880" y="192" name="addrrd(31:0)" orien="R180" />
        <iomarker fontsize="28" x="992" y="1344" name="Din(31:0)" orien="R180" />
        <iomarker fontsize="28" x="3232" y="752" name="Dout(31:0)" orien="R0" />
        <iomarker fontsize="28" x="1008" y="1584" name="CtrlDat(5:0)" orien="R180" />
        <instance x="1968" y="2592" name="XLXI_24" orien="R0">
        </instance>
        <branch name="GPIO1">
            <wire x2="2384" y1="2304" y2="2304" x1="2352" />
        </branch>
        <iomarker fontsize="28" x="2384" y="2304" name="GPIO1" orien="R0" />
        <branch name="GPIO2">
            <wire x2="2384" y1="2368" y2="2368" x1="2352" />
        </branch>
        <iomarker fontsize="28" x="2384" y="2368" name="GPIO2" orien="R0" />
        <branch name="GPIO3">
            <wire x2="2384" y1="2432" y2="2432" x1="2352" />
        </branch>
        <iomarker fontsize="28" x="2384" y="2432" name="GPIO3" orien="R0" />
        <branch name="GPIO4">
            <wire x2="2384" y1="2496" y2="2496" x1="2352" />
        </branch>
        <iomarker fontsize="28" x="2384" y="2496" name="GPIO4" orien="R0" />
        <branch name="XLXN_77">
            <wire x2="768" y1="1344" y2="1344" x1="720" />
            <wire x2="768" y1="1344" y2="2368" x1="768" />
            <wire x2="1968" y1="2368" y2="2368" x1="768" />
        </branch>
        <branch name="XLXN_79(7:0)">
            <wire x2="1296" y1="176" y2="256" x1="1296" />
            <wire x2="1392" y1="256" y2="256" x1="1296" />
            <wire x2="1392" y1="256" y2="656" x1="1392" />
            <wire x2="1936" y1="656" y2="656" x1="1392" />
            <wire x2="1392" y1="656" y2="1216" x1="1392" />
            <wire x2="1952" y1="1216" y2="1216" x1="1392" />
            <wire x2="1392" y1="1216" y2="1872" x1="1392" />
            <wire x2="1952" y1="1872" y2="1872" x1="1392" />
            <wire x2="1392" y1="1872" y2="2560" x1="1392" />
            <wire x2="1968" y1="2560" y2="2560" x1="1392" />
            <wire x2="3136" y1="176" y2="176" x1="1296" />
            <wire x2="3136" y1="176" y2="944" x1="3136" />
            <wire x2="3136" y1="944" y2="944" x1="3072" />
        </branch>
        <branch name="XLXN_80(7:0)">
            <wire x2="912" y1="1216" y2="1216" x1="720" />
            <wire x2="912" y1="1216" y2="1280" x1="912" />
            <wire x2="1456" y1="1280" y2="1280" x1="912" />
            <wire x2="1952" y1="1280" y2="1280" x1="1456" />
            <wire x2="1456" y1="1280" y2="1936" x1="1456" />
            <wire x2="1952" y1="1936" y2="1936" x1="1456" />
            <wire x2="1456" y1="1936" y2="2624" x1="1456" />
            <wire x2="1968" y1="2624" y2="2624" x1="1456" />
            <wire x2="1936" y1="720" y2="720" x1="1456" />
            <wire x2="1456" y1="720" y2="1280" x1="1456" />
        </branch>
        <branch name="XLXN_81(31:0)">
            <wire x2="2480" y1="2176" y2="2176" x1="2352" />
            <wire x2="2480" y1="1008" y2="2176" x1="2480" />
            <wire x2="2592" y1="1008" y2="1008" x1="2480" />
        </branch>
        <branch name="XLXN_82">
            <wire x2="1968" y1="2240" y2="2240" x1="1936" />
        </branch>
        <instance x="1792" y="2208" name="XLXI_25" orien="R0">
        </instance>
    </sheet>
</drawing>