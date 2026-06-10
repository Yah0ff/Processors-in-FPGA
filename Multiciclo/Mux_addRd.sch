<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="Sel1" />
        <signal name="IN0(4:0)" />
        <signal name="IN1(4:0)" />
        <signal name="OUTM(4:0)" />
        <signal name="XLXN_13(4:0)" />
        <signal name="Sel2" />
        <signal name="XLXN_16(4:0)" />
        <port polarity="Input" name="Sel1" />
        <port polarity="Input" name="IN0(4:0)" />
        <port polarity="Input" name="IN1(4:0)" />
        <port polarity="Output" name="OUTM(4:0)" />
        <port polarity="Input" name="Sel2" />
        <blockdef name="MUX_2_1_5b">
            <timestamp>2023-1-16T23:4:58</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
        </blockdef>
        <blockdef name="constant">
            <timestamp>2006-1-1T10:10:10</timestamp>
            <rect width="112" x="0" y="0" height="64" />
            <line x2="112" y1="32" y2="32" x1="144" />
        </blockdef>
        <block symbolname="MUX_2_1_5b" name="XLXI_5">
            <blockpin signalname="Sel1" name="sel" />
            <blockpin signalname="IN0(4:0)" name="IN0(4:0)" />
            <blockpin signalname="IN1(4:0)" name="IN1(4:0)" />
            <blockpin signalname="XLXN_13(4:0)" name="OUT1(4:0)" />
        </block>
        <block symbolname="MUX_2_1_5b" name="XLXI_6">
            <blockpin signalname="Sel2" name="sel" />
            <blockpin signalname="XLXN_13(4:0)" name="IN0(4:0)" />
            <blockpin signalname="XLXN_16(4:0)" name="IN1(4:0)" />
            <blockpin signalname="OUTM(4:0)" name="OUT1(4:0)" />
        </block>
        <block symbolname="constant" name="XLXI_7">
            <attr value="1F" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_16(4:0)" name="O" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <instance x="1104" y="1008" name="XLXI_5" orien="R0">
        </instance>
        <branch name="Sel1">
            <wire x2="1104" y1="848" y2="848" x1="1072" />
        </branch>
        <iomarker fontsize="28" x="1072" y="848" name="Sel1" orien="R180" />
        <branch name="IN0(4:0)">
            <wire x2="1104" y1="912" y2="912" x1="1072" />
        </branch>
        <iomarker fontsize="28" x="1072" y="912" name="IN0(4:0)" orien="R180" />
        <branch name="IN1(4:0)">
            <wire x2="1104" y1="976" y2="976" x1="1072" />
        </branch>
        <iomarker fontsize="28" x="1072" y="976" name="IN1(4:0)" orien="R180" />
        <iomarker fontsize="28" x="2528" y="656" name="OUTM(4:0)" orien="R0" />
        <instance x="1632" y="944" name="XLXI_6" orien="R0">
        </instance>
        <branch name="OUTM(4:0)">
            <wire x2="2112" y1="784" y2="784" x1="2016" />
            <wire x2="2320" y1="784" y2="784" x1="2112" />
            <wire x2="2528" y1="656" y2="656" x1="2320" />
            <wire x2="2320" y1="656" y2="784" x1="2320" />
        </branch>
        <branch name="XLXN_13(4:0)">
            <wire x2="1632" y1="848" y2="848" x1="1488" />
        </branch>
        <branch name="Sel2">
            <wire x2="1632" y1="784" y2="784" x1="1600" />
        </branch>
        <iomarker fontsize="28" x="1600" y="784" name="Sel2" orien="R180" />
        <instance x="1312" y="1088" name="XLXI_7" orien="R0">
        </instance>
        <branch name="XLXN_16(4:0)">
            <wire x2="1536" y1="1120" y2="1120" x1="1456" />
            <wire x2="1536" y1="912" y2="1120" x1="1536" />
            <wire x2="1632" y1="912" y2="912" x1="1536" />
        </branch>
    </sheet>
</drawing>