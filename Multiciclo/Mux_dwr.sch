<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="Sel1" />
        <signal name="IN0(31:0)" />
        <signal name="IN1(31:0)" />
        <signal name="OUTM(31:0)" />
        <signal name="XLXN_1(31:0)" />
        <signal name="Sel2" />
        <signal name="IN2(31:0)" />
        <port polarity="Input" name="Sel1" />
        <port polarity="Input" name="IN0(31:0)" />
        <port polarity="Input" name="IN1(31:0)" />
        <port polarity="Output" name="OUTM(31:0)" />
        <port polarity="Input" name="Sel2" />
        <port polarity="Input" name="IN2(31:0)" />
        <blockdef name="MUX_2_1_32b">
            <timestamp>2026-4-6T22:50:27</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
        </blockdef>
        <block symbolname="MUX_2_1_32b" name="XLXI_10">
            <blockpin signalname="Sel1" name="sel" />
            <blockpin signalname="IN0(31:0)" name="IN0(31:0)" />
            <blockpin signalname="IN1(31:0)" name="IN1(31:0)" />
            <blockpin signalname="XLXN_1(31:0)" name="OUT1(31:0)" />
        </block>
        <block symbolname="MUX_2_1_32b" name="XLXI_11">
            <blockpin signalname="Sel2" name="sel" />
            <blockpin signalname="IN2(31:0)" name="IN0(31:0)" />
            <blockpin signalname="XLXN_1(31:0)" name="IN1(31:0)" />
            <blockpin signalname="OUTM(31:0)" name="OUT1(31:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <instance x="1136" y="1360" name="XLXI_10" orien="R0">
        </instance>
        <branch name="Sel1">
            <wire x2="1136" y1="1200" y2="1200" x1="1104" />
        </branch>
        <iomarker fontsize="28" x="1104" y="1200" name="Sel1" orien="R180" />
        <branch name="IN0(31:0)">
            <wire x2="1136" y1="1328" y2="1328" x1="1104" />
        </branch>
        <iomarker fontsize="28" x="1104" y="1328" name="IN0(31:0)" orien="R180" />
        <branch name="IN1(31:0)">
            <wire x2="1136" y1="1264" y2="1264" x1="1104" />
        </branch>
        <iomarker fontsize="28" x="1104" y="1264" name="IN1(31:0)" orien="R180" />
        <iomarker fontsize="28" x="2576" y="1136" name="OUTM(31:0)" orien="R0" />
        <instance x="1632" y="1296" name="XLXI_11" orien="R0">
        </instance>
        <branch name="XLXN_1(31:0)">
            <wire x2="1632" y1="1200" y2="1200" x1="1520" />
        </branch>
        <branch name="OUTM(31:0)">
            <wire x2="2544" y1="1136" y2="1136" x1="2016" />
            <wire x2="2576" y1="1136" y2="1136" x1="2544" />
        </branch>
        <branch name="Sel2">
            <wire x2="1632" y1="1136" y2="1136" x1="1600" />
        </branch>
        <iomarker fontsize="28" x="1600" y="1136" name="Sel2" orien="R180" />
        <branch name="IN2(31:0)">
            <wire x2="1632" y1="1264" y2="1264" x1="1600" />
        </branch>
        <iomarker fontsize="28" x="1600" y="1264" name="IN2(31:0)" orien="R180" />
    </sheet>
</drawing>