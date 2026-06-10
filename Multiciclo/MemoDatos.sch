<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="XLXN_3(7:0)" />
        <signal name="XLXN_4(7:0)" />
        <signal name="XLXN_5(7:0)" />
        <signal name="XLXN_6(7:0)" />
        <signal name="XLXN_7(2:0)" />
        <signal name="XLXN_8" />
        <signal name="Clk" />
        <signal name="XLXN_10" />
        <signal name="XLXN_11" />
        <signal name="XLXN_12" />
        <signal name="En" />
        <signal name="XLXN_14(7:0)" />
        <signal name="XLXN_15(7:0)" />
        <signal name="XLXN_16(7:0)" />
        <signal name="addrrd(7:0)" />
        <signal name="XLXN_18(7:0)" />
        <signal name="XLXN_19(7:0)" />
        <signal name="XLXN_20(7:0)" />
        <signal name="addrwr(7:0)" />
        <signal name="addrrd(1:0)" />
        <signal name="LoadSel(2:0)" />
        <signal name="dout(31:0)" />
        <signal name="XLXN_30" />
        <signal name="XLXN_31" />
        <signal name="XLXN_32" />
        <signal name="XLXN_33" />
        <signal name="A" />
        <signal name="B" />
        <signal name="C" />
        <signal name="D" />
        <signal name="Din(31:0)" />
        <signal name="StoreSel(2:0)" />
        <signal name="addrwr(1:0)" />
        <signal name="Di1(7:0)" />
        <signal name="Di2(7:0)" />
        <signal name="Di3(7:0)" />
        <signal name="Di8(7:0)" />
        <signal name="we" />
        <port polarity="Input" name="Clk" />
        <port polarity="Input" name="En" />
        <port polarity="Input" name="addrrd(7:0)" />
        <port polarity="Input" name="addrwr(7:0)" />
        <port polarity="Input" name="LoadSel(2:0)" />
        <port polarity="Output" name="dout(31:0)" />
        <port polarity="Input" name="Din(31:0)" />
        <port polarity="Input" name="StoreSel(2:0)" />
        <port polarity="Input" name="we" />
        <blockdef name="MemByte">
            <timestamp>2026-5-17T21:37:12</timestamp>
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
        <blockdef name="GeneradorMem">
            <timestamp>2026-5-17T21:52:14</timestamp>
            <rect width="64" x="0" y="20" height="24" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <rect width="64" x="320" y="20" height="24" />
            <line x2="384" y1="32" y2="32" x1="320" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <rect width="64" x="0" y="-332" height="24" />
            <line x2="0" y1="-320" y2="-320" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-140" height="24" />
            <line x2="0" y1="-128" y2="-128" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="256" x="64" y="-448" height="512" />
        </blockdef>
        <blockdef name="DecoByteSel">
            <timestamp>2026-5-17T22:1:28</timestamp>
            <rect width="288" x="64" y="-128" height="128" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="352" y="-108" height="24" />
            <line x2="416" y1="-96" y2="-96" x1="352" />
        </blockdef>
        <blockdef name="DecoStore">
            <timestamp>2026-5-17T23:30:31</timestamp>
            <line x2="0" y1="32" y2="32" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
            <rect width="256" x="64" y="-256" height="320" />
        </blockdef>
        <blockdef name="GeneradorStore">
            <timestamp>2026-5-18T1:24:14</timestamp>
            <line x2="0" y1="32" y2="32" x1="64" />
            <line x2="0" y1="96" y2="96" x1="64" />
            <line x2="0" y1="160" y2="160" x1="64" />
            <line x2="0" y1="224" y2="224" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="304" x="64" y="-128" height="384" />
            <rect width="64" x="368" y="20" height="24" />
            <line x2="432" y1="32" y2="32" x1="368" />
            <rect width="64" x="368" y="212" height="24" />
            <line x2="432" y1="224" y2="224" x1="368" />
            <rect width="64" x="368" y="84" height="24" />
            <line x2="432" y1="96" y2="96" x1="368" />
            <rect width="64" x="368" y="148" height="24" />
            <line x2="432" y1="160" y2="160" x1="368" />
        </blockdef>
        <block symbolname="MemByte" name="XLXI_1">
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="En" name="en" />
            <blockpin signalname="A" name="wr" />
            <blockpin signalname="addrrd(7:0)" name="addrrd(7:0)" />
            <blockpin signalname="addrwr(7:0)" name="addrwr(7:0)" />
            <blockpin signalname="Di1(7:0)" name="din(7:0)" />
            <blockpin signalname="XLXN_3(7:0)" name="dout(7:0)" />
        </block>
        <block symbolname="MemByte" name="XLXI_2">
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="En" name="en" />
            <blockpin signalname="B" name="wr" />
            <blockpin signalname="addrrd(7:0)" name="addrrd(7:0)" />
            <blockpin signalname="addrwr(7:0)" name="addrwr(7:0)" />
            <blockpin signalname="Di2(7:0)" name="din(7:0)" />
            <blockpin signalname="XLXN_4(7:0)" name="dout(7:0)" />
        </block>
        <block symbolname="MemByte" name="XLXI_3">
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="En" name="en" />
            <blockpin signalname="C" name="wr" />
            <blockpin signalname="addrrd(7:0)" name="addrrd(7:0)" />
            <blockpin signalname="addrwr(7:0)" name="addrwr(7:0)" />
            <blockpin signalname="Di3(7:0)" name="din(7:0)" />
            <blockpin signalname="XLXN_5(7:0)" name="dout(7:0)" />
        </block>
        <block symbolname="MemByte" name="XLXI_4">
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="En" name="en" />
            <blockpin signalname="D" name="wr" />
            <blockpin signalname="addrrd(7:0)" name="addrrd(7:0)" />
            <blockpin signalname="addrwr(7:0)" name="addrwr(7:0)" />
            <blockpin signalname="Di8(7:0)" name="din(7:0)" />
            <blockpin signalname="XLXN_6(7:0)" name="dout(7:0)" />
        </block>
        <block symbolname="GeneradorMem" name="XLXI_8">
            <blockpin name="sign_ext" />
            <blockpin signalname="XLXN_3(7:0)" name="Mem1(7:0)" />
            <blockpin signalname="XLXN_4(7:0)" name="Mem2(7:0)" />
            <blockpin signalname="XLXN_5(7:0)" name="Mem3(7:0)" />
            <blockpin signalname="XLXN_6(7:0)" name="Mem4(7:0)" />
            <blockpin signalname="XLXN_7(2:0)" name="sel(2:0)" />
            <blockpin signalname="dout(31:0)" name="DataOut(31:0)" />
        </block>
        <block symbolname="DecoByteSel" name="XLXI_9">
            <blockpin signalname="LoadSel(2:0)" name="LoadSel(2:0)" />
            <blockpin signalname="addrrd(1:0)" name="AddrLow(1:0)" />
            <blockpin signalname="XLXN_7(2:0)" name="ByteSel(2:0)" />
        </block>
        <block symbolname="DecoStore" name="XLXI_10">
            <blockpin signalname="StoreSel(2:0)" name="StoreSel(2:0)" />
            <blockpin signalname="addrwr(1:0)" name="AddrLow(1:0)" />
            <blockpin signalname="D" name="S3" />
            <blockpin signalname="C" name="S2" />
            <blockpin signalname="B" name="S1" />
            <blockpin signalname="A" name="S0" />
            <blockpin signalname="we" name="we" />
        </block>
        <block symbolname="GeneradorStore" name="XLXI_11">
            <blockpin signalname="Din(31:0)" name="DataIn(31:0)" />
            <blockpin signalname="A" name="A" />
            <blockpin signalname="B" name="B" />
            <blockpin signalname="C" name="C" />
            <blockpin signalname="D" name="D" />
            <blockpin signalname="Di1(7:0)" name="M4(7:0)" />
            <blockpin signalname="Di8(7:0)" name="M1(7:0)" />
            <blockpin signalname="Di2(7:0)" name="M3(7:0)" />
            <blockpin signalname="Di3(7:0)" name="M2(7:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <instance x="1520" y="752" name="XLXI_1" orien="R0">
        </instance>
        <instance x="1520" y="1232" name="XLXI_2" orien="R0">
        </instance>
        <instance x="1520" y="1696" name="XLXI_3" orien="R0">
        </instance>
        <instance x="1520" y="2160" name="XLXI_4" orien="R0">
        </instance>
        <instance x="2160" y="1440" name="XLXI_8" orien="R0">
        </instance>
        <branch name="XLXN_3(7:0)">
            <wire x2="2032" y1="400" y2="400" x1="1904" />
            <wire x2="2032" y1="400" y2="1120" x1="2032" />
            <wire x2="2160" y1="1120" y2="1120" x1="2032" />
        </branch>
        <branch name="XLXN_4(7:0)">
            <wire x2="2016" y1="880" y2="880" x1="1904" />
            <wire x2="2016" y1="880" y2="1216" x1="2016" />
            <wire x2="2160" y1="1216" y2="1216" x1="2016" />
        </branch>
        <branch name="XLXN_5(7:0)">
            <wire x2="2032" y1="1344" y2="1344" x1="1904" />
            <wire x2="2032" y1="1312" y2="1344" x1="2032" />
            <wire x2="2160" y1="1312" y2="1312" x1="2032" />
        </branch>
        <branch name="XLXN_6(7:0)">
            <wire x2="2032" y1="1808" y2="1808" x1="1904" />
            <wire x2="2032" y1="1408" y2="1808" x1="2032" />
            <wire x2="2160" y1="1408" y2="1408" x1="2032" />
        </branch>
        <instance x="1504" y="2368" name="XLXI_9" orien="R0">
        </instance>
        <branch name="XLXN_7(2:0)">
            <wire x2="2048" y1="2272" y2="2272" x1="1920" />
            <wire x2="2048" y1="1472" y2="2272" x1="2048" />
            <wire x2="2160" y1="1472" y2="1472" x1="2048" />
        </branch>
        <branch name="Clk">
            <wire x2="1168" y1="400" y2="400" x1="640" />
            <wire x2="1520" y1="400" y2="400" x1="1168" />
            <wire x2="1168" y1="400" y2="880" x1="1168" />
            <wire x2="1520" y1="880" y2="880" x1="1168" />
            <wire x2="1168" y1="880" y2="1344" x1="1168" />
            <wire x2="1520" y1="1344" y2="1344" x1="1168" />
            <wire x2="1168" y1="1344" y2="1808" x1="1168" />
            <wire x2="1520" y1="1808" y2="1808" x1="1168" />
        </branch>
        <branch name="En">
            <wire x2="1184" y1="464" y2="464" x1="640" />
            <wire x2="1520" y1="464" y2="464" x1="1184" />
            <wire x2="1184" y1="464" y2="944" x1="1184" />
            <wire x2="1520" y1="944" y2="944" x1="1184" />
            <wire x2="1184" y1="944" y2="1408" x1="1184" />
            <wire x2="1184" y1="1408" y2="1872" x1="1184" />
            <wire x2="1520" y1="1872" y2="1872" x1="1184" />
            <wire x2="1520" y1="1408" y2="1408" x1="1184" />
        </branch>
        <branch name="addrrd(7:0)">
            <wire x2="1200" y1="592" y2="592" x1="656" />
            <wire x2="1520" y1="592" y2="592" x1="1200" />
            <wire x2="1200" y1="592" y2="1072" x1="1200" />
            <wire x2="1520" y1="1072" y2="1072" x1="1200" />
            <wire x2="1200" y1="1072" y2="1536" x1="1200" />
            <wire x2="1520" y1="1536" y2="1536" x1="1200" />
            <wire x2="1200" y1="1536" y2="2000" x1="1200" />
            <wire x2="1520" y1="2000" y2="2000" x1="1200" />
            <wire x2="1200" y1="2000" y2="2336" x1="1200" />
            <wire x2="1200" y1="2336" y2="2368" x1="1200" />
        </branch>
        <branch name="addrwr(7:0)">
            <wire x2="1216" y1="656" y2="656" x1="656" />
            <wire x2="1520" y1="656" y2="656" x1="1216" />
            <wire x2="1216" y1="656" y2="1136" x1="1216" />
            <wire x2="1520" y1="1136" y2="1136" x1="1216" />
            <wire x2="1216" y1="1136" y2="1600" x1="1216" />
            <wire x2="1520" y1="1600" y2="1600" x1="1216" />
            <wire x2="1216" y1="1600" y2="2064" x1="1216" />
            <wire x2="1520" y1="2064" y2="2064" x1="1216" />
            <wire x2="1216" y1="2064" y2="2064" x1="1184" />
            <wire x2="1184" y1="2064" y2="2336" x1="1184" />
            <wire x2="1184" y1="2336" y2="2464" x1="1184" />
            <wire x2="1216" y1="2464" y2="2464" x1="1184" />
        </branch>
        <bustap x2="1296" y1="2336" y2="2336" x1="1200" />
        <branch name="addrrd(1:0)">
            <wire x2="1504" y1="2336" y2="2336" x1="1296" />
        </branch>
        <branch name="LoadSel(2:0)">
            <wire x2="1504" y1="2272" y2="2272" x1="1472" />
        </branch>
        <iomarker fontsize="28" x="1472" y="2272" name="LoadSel(2:0)" orien="R180" />
        <branch name="dout(31:0)">
            <wire x2="2576" y1="1472" y2="1472" x1="2544" />
        </branch>
        <iomarker fontsize="28" x="2576" y="1472" name="dout(31:0)" orien="R0" />
        <iomarker fontsize="28" x="640" y="400" name="Clk" orien="R180" />
        <iomarker fontsize="28" x="640" y="464" name="En" orien="R180" />
        <iomarker fontsize="28" x="656" y="592" name="addrrd(7:0)" orien="R180" />
        <iomarker fontsize="28" x="656" y="656" name="addrwr(7:0)" orien="R180" />
        <instance x="160" y="1472" name="XLXI_10" orien="R0">
        </instance>
        <instance x="672" y="976" name="XLXI_11" orien="R0">
        </instance>
        <branch name="A">
            <wire x2="576" y1="1248" y2="1248" x1="544" />
            <wire x2="1152" y1="1248" y2="1248" x1="576" />
            <wire x2="672" y1="1008" y2="1008" x1="576" />
            <wire x2="576" y1="1008" y2="1248" x1="576" />
            <wire x2="1520" y1="528" y2="528" x1="1152" />
            <wire x2="1152" y1="528" y2="1248" x1="1152" />
        </branch>
        <branch name="B">
            <wire x2="592" y1="1312" y2="1312" x1="544" />
            <wire x2="1504" y1="1312" y2="1312" x1="592" />
            <wire x2="672" y1="1072" y2="1072" x1="592" />
            <wire x2="592" y1="1072" y2="1312" x1="592" />
            <wire x2="1520" y1="1008" y2="1008" x1="1504" />
            <wire x2="1504" y1="1008" y2="1312" x1="1504" />
        </branch>
        <branch name="C">
            <wire x2="608" y1="1376" y2="1376" x1="544" />
            <wire x2="1504" y1="1376" y2="1376" x1="608" />
            <wire x2="1504" y1="1376" y2="1472" x1="1504" />
            <wire x2="1520" y1="1472" y2="1472" x1="1504" />
            <wire x2="672" y1="1136" y2="1136" x1="608" />
            <wire x2="608" y1="1136" y2="1376" x1="608" />
        </branch>
        <branch name="D">
            <wire x2="624" y1="1440" y2="1440" x1="544" />
            <wire x2="1152" y1="1440" y2="1440" x1="624" />
            <wire x2="1152" y1="1440" y2="1936" x1="1152" />
            <wire x2="1520" y1="1936" y2="1936" x1="1152" />
            <wire x2="672" y1="1200" y2="1200" x1="624" />
            <wire x2="624" y1="1200" y2="1440" x1="624" />
        </branch>
        <branch name="Din(31:0)">
            <wire x2="672" y1="880" y2="880" x1="640" />
        </branch>
        <iomarker fontsize="28" x="640" y="880" name="Din(31:0)" orien="R180" />
        <branch name="StoreSel(2:0)">
            <wire x2="160" y1="1248" y2="1248" x1="128" />
        </branch>
        <iomarker fontsize="28" x="128" y="1248" name="StoreSel(2:0)" orien="R180" />
        <bustap x2="1088" y1="2336" y2="2336" x1="1184" />
        <branch name="addrwr(1:0)">
            <wire x2="160" y1="1440" y2="1440" x1="80" />
            <wire x2="80" y1="1440" y2="2336" x1="80" />
            <wire x2="1088" y1="2336" y2="2336" x1="80" />
        </branch>
        <branch name="Di1(7:0)">
            <wire x2="1312" y1="1008" y2="1008" x1="1104" />
            <wire x2="1520" y1="720" y2="720" x1="1312" />
            <wire x2="1312" y1="720" y2="1008" x1="1312" />
        </branch>
        <branch name="Di2(7:0)">
            <wire x2="1136" y1="1072" y2="1072" x1="1104" />
            <wire x2="1136" y1="1072" y2="1088" x1="1136" />
            <wire x2="1312" y1="1088" y2="1088" x1="1136" />
            <wire x2="1312" y1="1088" y2="1200" x1="1312" />
            <wire x2="1520" y1="1200" y2="1200" x1="1312" />
            <wire x2="1136" y1="1088" y2="1088" x1="1104" />
        </branch>
        <branch name="Di3(7:0)">
            <wire x2="1136" y1="1136" y2="1136" x1="1104" />
            <wire x2="1136" y1="1136" y2="1152" x1="1136" />
            <wire x2="1296" y1="1152" y2="1152" x1="1136" />
            <wire x2="1296" y1="1152" y2="1664" x1="1296" />
            <wire x2="1520" y1="1664" y2="1664" x1="1296" />
            <wire x2="1136" y1="1152" y2="1152" x1="1104" />
        </branch>
        <branch name="Di8(7:0)">
            <wire x2="1280" y1="1200" y2="1200" x1="1104" />
            <wire x2="1280" y1="1200" y2="2128" x1="1280" />
            <wire x2="1520" y1="2128" y2="2128" x1="1280" />
        </branch>
        <branch name="we">
            <wire x2="160" y1="1504" y2="1504" x1="128" />
        </branch>
        <iomarker fontsize="28" x="128" y="1504" name="we" orien="R180" />
    </sheet>
</drawing>