<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="XLXN_1" />
        <signal name="XLXN_2" />
        <signal name="clk" />
        <signal name="rst" />
        <signal name="rxd" />
        <signal name="we" />
        <signal name="rst_Pi" />
        <signal name="dir(15:0)" />
        <signal name="dato(31:0)" />
        <signal name="dato1(7:0)" />
        <signal name="XLXN_3(7:0)" />
        <port polarity="Input" name="clk" />
        <port polarity="Input" name="rst" />
        <port polarity="Input" name="rxd" />
        <port polarity="Output" name="we" />
        <port polarity="Output" name="rst_Pi" />
        <port polarity="Output" name="dir(15:0)" />
        <port polarity="Output" name="dato(31:0)" />
        <port polarity="Output" name="dato1(7:0)" />
        <blockdef name="UART_RX_D">
            <timestamp>2026-3-23T16:29:33</timestamp>
            <rect width="256" x="64" y="-256" height="256" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-128" y2="-128" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="UC_DATOS">
            <timestamp>2026-3-23T16:33:35</timestamp>
            <rect width="256" x="64" y="-384" height="384" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-256" y2="-256" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-76" height="24" />
            <line x2="0" y1="-64" y2="-64" x1="64" />
            <line x2="384" y1="-352" y2="-352" x1="320" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="64" x="320" y="-108" height="24" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <block symbolname="UART_RX_D" name="XLXI_2">
            <blockpin signalname="clk" name="clk" />
            <blockpin signalname="rst" name="rst" />
            <blockpin signalname="XLXN_2" name="rd" />
            <blockpin signalname="rxd" name="txd" />
            <blockpin signalname="XLXN_1" name="dd" />
            <blockpin name="fe" />
            <blockpin signalname="XLXN_3(7:0)" name="drx(7:0)" />
        </block>
        <block symbolname="UC_DATOS" name="XLXI_3">
            <blockpin signalname="XLXN_1" name="DD" />
            <blockpin signalname="rst" name="rst" />
            <blockpin signalname="clk" name="clk" />
            <blockpin signalname="XLXN_3(7:0)" name="DatoRx(7:0)" />
            <blockpin signalname="XLXN_2" name="RD" />
            <blockpin signalname="we" name="we" />
            <blockpin signalname="rst_Pi" name="rst_Pi" />
            <blockpin signalname="dato1(7:0)" name="dato1(7:0)" />
            <blockpin signalname="dir(15:0)" name="dir(15:0)" />
            <blockpin signalname="dato(31:0)" name="bdato(31:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <instance x="768" y="944" name="XLXI_2" orien="R0">
        </instance>
        <instance x="1376" y="976" name="XLXI_3" orien="R0">
        </instance>
        <branch name="XLXN_1">
            <wire x2="1264" y1="720" y2="720" x1="1152" />
            <wire x2="1264" y1="624" y2="720" x1="1264" />
            <wire x2="1376" y1="624" y2="624" x1="1264" />
        </branch>
        <branch name="XLXN_2">
            <wire x2="688" y1="528" y2="848" x1="688" />
            <wire x2="768" y1="848" y2="848" x1="688" />
            <wire x2="1824" y1="528" y2="528" x1="688" />
            <wire x2="1824" y1="528" y2="624" x1="1824" />
            <wire x2="1824" y1="624" y2="624" x1="1760" />
        </branch>
        <branch name="clk">
            <wire x2="704" y1="720" y2="720" x1="576" />
            <wire x2="768" y1="720" y2="720" x1="704" />
            <wire x2="704" y1="720" y2="1008" x1="704" />
            <wire x2="1216" y1="1008" y2="1008" x1="704" />
            <wire x2="1216" y1="816" y2="1008" x1="1216" />
            <wire x2="1376" y1="816" y2="816" x1="1216" />
        </branch>
        <branch name="rst">
            <wire x2="720" y1="784" y2="784" x1="576" />
            <wire x2="768" y1="784" y2="784" x1="720" />
            <wire x2="720" y1="640" y2="784" x1="720" />
            <wire x2="1328" y1="640" y2="640" x1="720" />
            <wire x2="1328" y1="640" y2="720" x1="1328" />
            <wire x2="1376" y1="720" y2="720" x1="1328" />
        </branch>
        <branch name="rxd">
            <wire x2="768" y1="912" y2="912" x1="736" />
        </branch>
        <iomarker fontsize="28" x="736" y="912" name="rxd" orien="R180" />
        <iomarker fontsize="28" x="576" y="720" name="clk" orien="R180" />
        <iomarker fontsize="28" x="576" y="784" name="rst" orien="R180" />
        <branch name="we">
            <wire x2="1792" y1="688" y2="688" x1="1760" />
        </branch>
        <iomarker fontsize="28" x="1792" y="688" name="we" orien="R0" />
        <branch name="rst_Pi">
            <wire x2="1792" y1="752" y2="752" x1="1760" />
        </branch>
        <iomarker fontsize="28" x="1792" y="752" name="rst_Pi" orien="R0" />
        <branch name="dir(15:0)">
            <wire x2="1792" y1="880" y2="880" x1="1760" />
        </branch>
        <iomarker fontsize="28" x="1792" y="880" name="dir(15:0)" orien="R0" />
        <branch name="dato(31:0)">
            <wire x2="1792" y1="944" y2="944" x1="1760" />
        </branch>
        <iomarker fontsize="28" x="1792" y="944" name="dato(31:0)" orien="R0" />
        <branch name="dato1(7:0)">
            <wire x2="1792" y1="816" y2="816" x1="1760" />
        </branch>
        <iomarker fontsize="28" x="1792" y="816" name="dato1(7:0)" orien="R0" />
        <branch name="XLXN_3(7:0)">
            <wire x2="1376" y1="912" y2="912" x1="1152" />
        </branch>
    </sheet>
</drawing>