<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="rst_Pi">
        </signal>
        <signal name="dir(15:0)" />
        <signal name="clk" />
        <signal name="XLXN_26(31:0)" />
        <signal name="dir(5:0)" />
        <signal name="s(5:0)" />
        <signal name="addr(5:0)" />
        <signal name="addr(4:0)" />
        <signal name="XLXN_35" />
        <signal name="XLXN_36" />
        <signal name="rxd" />
        <signal name="rst" />
        <signal name="XLXN_53(31:0)" />
        <signal name="ce_prin" />
        <signal name="an(3:0)" />
        <signal name="seg(7:0)" />
        <signal name="we" />
        <port polarity="Output" name="dir(15:0)" />
        <port polarity="Input" name="clk" />
        <port polarity="Input" name="s(5:0)" />
        <port polarity="Input" name="rxd" />
        <port polarity="Input" name="rst" />
        <port polarity="Input" name="ce_prin" />
        <port polarity="Output" name="an(3:0)" />
        <port polarity="Output" name="seg(7:0)" />
        <port polarity="Output" name="we" />
        <blockdef name="UART_RX">
            <timestamp>2026-3-12T18:34:21</timestamp>
            <rect width="256" x="64" y="-320" height="320" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-108" height="24" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
            <line x2="384" y1="-272" y2="-272" x1="320" />
            <line x2="384" y1="-144" y2="-144" x1="320" />
            <rect width="64" x="320" y="-220" height="24" />
            <line x2="384" y1="-208" y2="-208" x1="320" />
        </blockdef>
        <blockdef name="CONTROL_DISPLAY">
            <timestamp>2026-3-12T16:48:29</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
        </blockdef>
        <blockdef name="MEMORIA">
            <timestamp>2023-1-30T17:59:32</timestamp>
            <rect width="256" x="64" y="-256" height="256" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-236" height="24" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
        </blockdef>
        <blockdef name="MUX">
            <timestamp>2023-1-19T22:58:16</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
        </blockdef>
        <block symbolname="UART_RX" name="XLXI_1">
            <blockpin signalname="clk" name="clk" />
            <blockpin signalname="rst" name="rst" />
            <blockpin signalname="rxd" name="rxd" />
            <blockpin signalname="XLXN_26(31:0)" name="dato(31:0)" />
            <blockpin name="dato1(7:0)" />
            <blockpin signalname="rst_Pi" name="rst_Pi" />
            <blockpin signalname="we" name="we" />
            <blockpin signalname="dir(15:0)" name="dir(15:0)" />
        </block>
        <block symbolname="MEMORIA" name="XLXI_5">
            <blockpin signalname="rst_Pi" name="wr" />
            <blockpin signalname="clk" name="clk" />
            <blockpin signalname="XLXN_26(31:0)" name="din(31:0)" />
            <blockpin signalname="addr(4:0)" name="addr_wr(4:0)" />
            <blockpin signalname="XLXN_53(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="MUX" name="XLXI_6">
            <blockpin signalname="rst_Pi" name="SEL" />
            <blockpin signalname="dir(5:0)" name="IN1(5:0)" />
            <blockpin signalname="s(5:0)" name="IN2(5:0)" />
            <blockpin signalname="addr(5:0)" name="OUT1(5:0)" />
        </block>
        <block symbolname="CONTROL_DISPLAY" name="XLXI_2">
            <blockpin signalname="ce_prin" name="ce_prin" />
            <blockpin signalname="an(3:0)" name="AN(3:0)" />
            <blockpin signalname="seg(7:0)" name="seg(7:0)" />
            <blockpin signalname="clk" name="clk" />
            <blockpin signalname="XLXN_53(31:0)" name="din(31:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <instance x="1120" y="1200" name="XLXI_1" orien="R0">
        </instance>
        <instance x="1312" y="1616" name="XLXI_6" orien="R0">
        </instance>
        <bustap x2="1232" y1="1520" y2="1520" x1="1136" />
        <branch name="dir(5:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="1272" y="1520" type="branch" />
            <wire x2="1312" y1="1520" y2="1520" x1="1232" />
        </branch>
        <branch name="s(5:0)">
            <wire x2="1312" y1="1584" y2="1584" x1="1280" />
        </branch>
        <iomarker fontsize="28" x="1280" y="1584" name="s(5:0)" orien="R180" />
        <bustap x2="1808" y1="1440" y2="1440" x1="1712" />
        <branch name="addr(4:0)">
            <wire x2="1760" y1="1376" y2="1440" x1="1760" />
            <wire x2="1808" y1="1440" y2="1440" x1="1760" />
            <wire x2="1776" y1="1376" y2="1376" x1="1760" />
        </branch>
        <iomarker fontsize="28" x="960" y="1296" name="dir(15:0)" orien="R180" />
        <branch name="dir(15:0)">
            <wire x2="1104" y1="1296" y2="1296" x1="960" />
            <wire x2="1568" y1="1296" y2="1296" x1="1104" />
            <wire x2="1104" y1="1296" y2="1520" x1="1104" />
            <wire x2="1136" y1="1520" y2="1520" x1="1104" />
            <wire x2="1568" y1="992" y2="992" x1="1504" />
            <wire x2="1568" y1="992" y2="1296" x1="1568" />
        </branch>
        <branch name="addr(5:0)">
            <wire x2="1712" y1="1456" y2="1456" x1="1696" />
            <wire x2="1712" y1="1440" y2="1456" x1="1712" />
        </branch>
        <branch name="rst_Pi">
            <wire x2="1232" y1="1344" y2="1456" x1="1232" />
            <wire x2="1312" y1="1456" y2="1456" x1="1232" />
            <wire x2="1728" y1="1344" y2="1344" x1="1232" />
            <wire x2="1728" y1="928" y2="928" x1="1504" />
            <wire x2="1728" y1="928" y2="1184" x1="1728" />
            <wire x2="1728" y1="1184" y2="1344" x1="1728" />
            <wire x2="1776" y1="1184" y2="1184" x1="1728" />
        </branch>
        <iomarker fontsize="28" x="1088" y="1168" name="rxd" orien="R180" />
        <iomarker fontsize="28" x="1088" y="1040" name="rst" orien="R180" />
        <branch name="rxd">
            <wire x2="1120" y1="1168" y2="1168" x1="1088" />
        </branch>
        <branch name="rst">
            <wire x2="1120" y1="1040" y2="1040" x1="1088" />
        </branch>
        <iomarker fontsize="28" x="1088" y="912" name="clk" orien="R180" />
        <branch name="XLXN_26(31:0)">
            <wire x2="1632" y1="1104" y2="1104" x1="1504" />
            <wire x2="1632" y1="1104" y2="1312" x1="1632" />
            <wire x2="1776" y1="1312" y2="1312" x1="1632" />
        </branch>
        <instance x="1776" y="1408" name="XLXI_5" orien="R0">
        </instance>
        <branch name="clk">
            <wire x2="1104" y1="912" y2="912" x1="1088" />
            <wire x2="1120" y1="912" y2="912" x1="1104" />
            <wire x2="1104" y1="912" y2="1248" x1="1104" />
            <wire x2="1776" y1="1248" y2="1248" x1="1104" />
            <wire x2="2224" y1="784" y2="784" x1="1104" />
            <wire x2="2224" y1="784" y2="1312" x1="2224" />
            <wire x2="2464" y1="1312" y2="1312" x1="2224" />
            <wire x2="1104" y1="784" y2="912" x1="1104" />
        </branch>
        <branch name="ce_prin">
            <wire x2="2464" y1="1248" y2="1248" x1="2432" />
        </branch>
        <branch name="an(3:0)">
            <wire x2="2880" y1="1184" y2="1184" x1="2848" />
        </branch>
        <branch name="seg(7:0)">
            <wire x2="2880" y1="1312" y2="1312" x1="2848" />
        </branch>
        <instance x="2464" y="1344" name="XLXI_2" orien="R0">
        </instance>
        <iomarker fontsize="28" x="2880" y="1184" name="an(3:0)" orien="R0" />
        <iomarker fontsize="28" x="2880" y="1312" name="seg(7:0)" orien="R0" />
        <iomarker fontsize="28" x="2432" y="1248" name="ce_prin" orien="R180" />
        <branch name="XLXN_53(31:0)">
            <wire x2="2464" y1="1184" y2="1184" x1="2160" />
        </branch>
        <branch name="we">
            <wire x2="1632" y1="1056" y2="1056" x1="1504" />
        </branch>
        <iomarker fontsize="28" x="1632" y="1056" name="we" orien="R0" />
    </sheet>
</drawing>