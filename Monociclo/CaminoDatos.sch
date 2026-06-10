<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="DIR_AR(4:0)" />
        <signal name="IM(25:21)" />
        <signal name="XLXN_7(31:0)" />
        <signal name="XLXN_14(31:0)" />
        <signal name="XLXN_15(31:0)" />
        <signal name="XLXN_30(31:0)" />
        <signal name="XLXN_31(31:0)" />
        <signal name="IM(20:16)" />
        <signal name="IM(15:11)" />
        <signal name="IM(31:26)" />
        <signal name="IM(5:0)" />
        <signal name="IM(31:0)" />
        <signal name="PCo(31:0)" />
        <signal name="PCo(31:28)" />
        <signal name="IM(25:0)" />
        <signal name="XLXN_84(27:0)" />
        <signal name="PC_INP(31:0)" />
        <signal name="XLXN_58(31:0)" />
        <signal name="XLXN_175(31:0)" />
        <signal name="Ctrl_OP1" />
        <signal name="XLXN_178" />
        <signal name="XLXN_180" />
        <signal name="XLXN_181" />
        <signal name="XLXN_179(1:0)" />
        <signal name="XLXN_113" />
        <signal name="XLXN_186" />
        <signal name="salida_ALU(31:0)" />
        <signal name="XLXN_9(31:0)" />
        <signal name="XLXN_198(1:0)" />
        <signal name="XLXN_94(31:0)" />
        <signal name="salida_ALU(9:0)" />
        <signal name="XLXN_206(3:0)" />
        <signal name="rst" />
        <signal name="rxd" />
        <signal name="XLXN_255" />
        <signal name="CLK2" />
        <signal name="XLXN_263" />
        <signal name="ext_signo(31:0)" />
        <signal name="IM(15:0)" />
        <signal name="XLXN_265" />
        <signal name="IM(10:6)" />
        <signal name="sas(4:0)" />
        <signal name="shamp(31:0)" />
        <signal name="CLK" />
        <signal name="XLXN_279" />
        <signal name="XLXN_281(7:0)" />
        <signal name="XLXN_284" />
        <signal name="Leds(7:0)" />
        <signal name="XLXN_299(7:0)" />
        <signal name="XLXN_270" />
        <signal name="AN(3:0)" />
        <signal name="seg(7:0)" />
        <signal name="XLXN_305(31:0)" />
        <signal name="A2(31:0)" />
        <signal name="XLXN_308(31:0)" />
        <signal name="selec" />
        <signal name="XLXN_311(7:0)" />
        <signal name="XLXN_312(7:0)" />
        <signal name="XLXN_313(7:0)" />
        <signal name="XLXN_318(31:0)" />
        <signal name="XLXN_319(7:0)" />
        <signal name="PCo(7:0)" />
        <port polarity="Input" name="rst" />
        <port polarity="Input" name="rxd" />
        <port polarity="Output" name="sas(4:0)" />
        <port polarity="Output" name="shamp(31:0)" />
        <port polarity="Input" name="CLK" />
        <port polarity="Output" name="Leds(7:0)" />
        <port polarity="Output" name="AN(3:0)" />
        <port polarity="Output" name="seg(7:0)" />
        <port polarity="Input" name="selec" />
        <blockdef name="UnidadControl">
            <timestamp>2026-3-10T1:33:41</timestamp>
            <rect width="256" x="64" y="-512" height="512" />
            <line x2="0" y1="-480" y2="-480" x1="64" />
            <rect width="64" x="0" y="-268" height="24" />
            <line x2="0" y1="-256" y2="-256" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-480" y2="-480" x1="320" />
            <line x2="384" y1="-416" y2="-416" x1="320" />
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
        <blockdef name="ArchivoReg">
            <timestamp>2026-3-10T1:34:9</timestamp>
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-364" height="24" />
            <line x2="384" y1="-352" y2="-352" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
            <rect width="256" x="64" y="-384" height="380" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
        </blockdef>
        <blockdef name="MemCodigo">
            <timestamp>2026-3-10T1:38:2</timestamp>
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
        <blockdef name="Sel_rd">
            <timestamp>2026-3-10T1:34:22</timestamp>
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="256" x="64" y="-192" height="204" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
        </blockdef>
        <blockdef name="Op1">
            <timestamp>2026-3-10T1:12:35</timestamp>
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="368" y="-172" height="24" />
            <line x2="432" y1="-160" y2="-160" x1="368" />
            <rect width="304" x="64" y="-192" height="196" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
        </blockdef>
        <blockdef name="Op2">
            <timestamp>2026-3-10T1:34:33</timestamp>
            <rect width="304" x="64" y="-320" height="320" />
            <rect width="64" x="0" y="-300" height="24" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="368" y="-300" height="24" />
            <line x2="432" y1="-288" y2="-288" x1="368" />
        </blockdef>
        <blockdef name="ExtSigno">
            <timestamp>2026-3-10T1:34:40</timestamp>
            <rect width="256" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="ALU">
            <timestamp>2026-5-20T2:20:8</timestamp>
            <rect width="64" x="320" y="148" height="24" />
            <line x2="384" y1="160" y2="160" x1="320" />
            <line x2="0" y1="96" y2="96" x1="64" />
            <line x2="384" y1="96" y2="96" x1="320" />
            <rect width="64" x="0" y="20" height="24" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="256" x="64" y="-192" height="384" />
        </blockdef>
        <blockdef name="MemDatos">
            <timestamp>2026-3-5T5:41:55</timestamp>
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-236" height="24" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="256" x="64" y="-256" height="256" />
        </blockdef>
        <blockdef name="AR_data">
            <timestamp>2026-3-5T5:44:12</timestamp>
            <rect width="304" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="368" y="-172" height="24" />
            <line x2="432" y1="-160" y2="-160" x1="368" />
        </blockdef>
        <blockdef name="PC_in">
            <timestamp>2026-3-5T6:8:35</timestamp>
            <rect width="304" x="64" y="-320" height="320" />
            <rect width="64" x="0" y="-300" height="24" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="368" y="-300" height="24" />
            <line x2="432" y1="-288" y2="-288" x1="368" />
        </blockdef>
        <blockdef name="SumadorPC">
            <timestamp>2026-3-5T6:11:11</timestamp>
            <rect width="256" x="64" y="-128" height="128" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-108" height="24" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
        </blockdef>
        <blockdef name="DesplExtSign">
            <timestamp>2026-3-5T6:21:16</timestamp>
            <rect width="288" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="352" y="-44" height="24" />
            <line x2="416" y1="-32" y2="-32" x1="352" />
        </blockdef>
        <blockdef name="aux_J">
            <timestamp>2026-3-5T6:52:27</timestamp>
            <rect width="256" x="64" y="-128" height="128" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-108" height="24" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
        </blockdef>
        <blockdef name="DesplJ">
            <timestamp>2026-3-5T6:55:28</timestamp>
            <rect width="288" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="352" y="-44" height="24" />
            <line x2="416" y1="-32" y2="-32" x1="352" />
        </blockdef>
        <blockdef name="SumadorPC4">
            <timestamp>2026-3-5T7:10:33</timestamp>
            <rect width="256" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="Receptor">
            <timestamp>2026-5-20T18:12:13</timestamp>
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
        <blockdef name="FSM_Dir">
            <timestamp>2026-5-21T21:30:54</timestamp>
            <rect width="64" x="320" y="276" height="24" />
            <line x2="384" y1="288" y2="288" x1="320" />
            <rect width="64" x="320" y="20" height="24" />
            <line x2="384" y1="32" y2="32" x1="320" />
            <rect width="64" x="320" y="84" height="24" />
            <line x2="384" y1="96" y2="96" x1="320" />
            <rect width="64" x="320" y="148" height="24" />
            <line x2="384" y1="160" y2="160" x1="320" />
            <rect width="64" x="320" y="212" height="24" />
            <line x2="384" y1="224" y2="224" x1="320" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-208" y2="-208" x1="64" />
            <line x2="0" y1="-128" y2="-128" x1="64" />
            <rect width="64" x="0" y="-60" height="24" />
            <line x2="0" y1="-48" y2="-48" x1="64" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="64" x="320" y="-108" height="24" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
            <rect width="256" x="64" y="-320" height="640" />
        </blockdef>
        <blockdef name="constant">
            <timestamp>2006-1-1T10:10:10</timestamp>
            <rect width="112" x="0" y="0" height="64" />
            <line x2="112" y1="32" y2="32" x1="144" />
        </blockdef>
        <blockdef name="PC">
            <timestamp>2026-5-19T15:55:0</timestamp>
            <line x2="0" y1="32" y2="32" x1="64" />
            <rect width="64" x="320" y="20" height="24" />
            <line x2="384" y1="32" y2="32" x1="320" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="256" x="64" y="-192" height="256" />
        </blockdef>
        <blockdef name="ExtractorShamt">
            <timestamp>2026-5-20T2:20:13</timestamp>
            <rect width="256" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="DivisorReloj">
            <timestamp>2026-5-20T18:14:2</timestamp>
            <rect width="256" x="64" y="-128" height="128" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
        </blockdef>
        <blockdef name="CONTROL_DISPLAY">
            <timestamp>2026-5-20T18:17:7</timestamp>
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
        <blockdef name="UnidorBytes">
            <timestamp>2026-5-21T20:59:6</timestamp>
            <rect width="256" x="64" y="-256" height="256" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-236" height="24" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
        </blockdef>
        <blockdef name="MUX_2_1_32b">
            <timestamp>2026-5-25T22:16:48</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
        </blockdef>
        <blockdef name="A">
            <timestamp>2026-5-25T22:18:49</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
        </blockdef>
        <block symbolname="MemCodigo" name="XLXI_3">
            <blockpin signalname="CLK2" name="clk" />
            <blockpin signalname="XLXN_263" name="en" />
            <blockpin signalname="XLXN_279" name="wr" />
            <blockpin signalname="PCo(7:0)" name="addrrd(7:0)" />
            <blockpin signalname="XLXN_299(7:0)" name="addrwr(7:0)" />
            <blockpin signalname="XLXN_318(31:0)" name="din(31:0)" />
            <blockpin signalname="IM(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="Sel_rd" name="XLXI_4">
            <blockpin signalname="XLXN_180" name="Seleccion" />
            <blockpin signalname="IM(15:11)" name="Entrada0(4:0)" />
            <blockpin signalname="IM(20:16)" name="Entrada1(4:0)" />
            <blockpin signalname="DIR_AR(4:0)" name="Salida(4:0)" />
        </block>
        <block symbolname="ArchivoReg" name="XLXI_2">
            <blockpin signalname="XLXN_181" name="seleccion" />
            <blockpin signalname="CLK2" name="clk" />
            <blockpin signalname="IM(25:21)" name="AddrR1(4:0)" />
            <blockpin signalname="IM(20:16)" name="AddrR2(4:0)" />
            <blockpin signalname="DIR_AR(4:0)" name="AddrRd(4:0)" />
            <blockpin signalname="XLXN_308(31:0)" name="datoWr(31:0)" />
            <blockpin signalname="XLXN_7(31:0)" name="R1(31:0)" />
            <blockpin signalname="XLXN_9(31:0)" name="R2(31:0)" />
        </block>
        <block symbolname="ExtSigno" name="XLXI_7">
            <blockpin signalname="IM(15:0)" name="a(15:0)" />
            <blockpin signalname="ext_signo(31:0)" name="b(31:0)" />
        </block>
        <block symbolname="Op1" name="XLXI_5">
            <blockpin signalname="Ctrl_OP1" name="Seleccion" />
            <blockpin signalname="XLXN_7(31:0)" name="Entrada0(31:0)" />
            <blockpin signalname="IM(10:6)" name="Entrada1(4:0)" />
            <blockpin signalname="XLXN_14(31:0)" name="Salida(31:0)" />
        </block>
        <block symbolname="Op2" name="XLXI_6">
            <blockpin signalname="XLXN_9(31:0)" name="Entrada0(31:0)" />
            <blockpin signalname="IM(15:0)" name="Entrada1(15:0)" />
            <blockpin signalname="ext_signo(31:0)" name="Entrada2(31:0)" />
            <blockpin name="Entrada3(31:0)" />
            <blockpin signalname="XLXN_179(1:0)" name="Seleccion(1:0)" />
            <blockpin signalname="XLXN_15(31:0)" name="Salida(31:0)" />
        </block>
        <block symbolname="ALU" name="XLXI_8">
            <blockpin signalname="CLK2" name="clk" />
            <blockpin signalname="XLXN_206(3:0)" name="ctr(3:0)" />
            <blockpin signalname="XLXN_14(31:0)" name="op1(31:0)" />
            <blockpin signalname="XLXN_15(31:0)" name="op2(31:0)" />
            <blockpin signalname="IM(31:0)" name="IM(31:0)" />
            <blockpin signalname="XLXN_113" name="cero" />
            <blockpin name="done" />
            <blockpin signalname="sas(4:0)" name="saS(4:0)" />
            <blockpin signalname="salida_ALU(31:0)" name="R(31:0)" />
        </block>
        <block symbolname="PC_in" name="XLXI_16">
            <blockpin signalname="XLXN_58(31:0)" name="Entrada0(31:0)" />
            <blockpin signalname="XLXN_175(31:0)" name="Entrada1(31:0)" />
            <blockpin signalname="XLXN_30(31:0)" name="Entrada2(31:0)" />
            <blockpin name="Entrada3(31:0)" />
            <blockpin signalname="XLXN_198(1:0)" name="Seleccion(1:0)" />
            <blockpin signalname="PC_INP(31:0)" name="Salida(31:0)" />
        </block>
        <block symbolname="SumadorPC" name="XLXI_17">
            <blockpin signalname="XLXN_58(31:0)" name="a(31:0)" />
            <blockpin signalname="XLXN_31(31:0)" name="b(31:0)" />
            <blockpin signalname="XLXN_30(31:0)" name="s(31:0)" />
        </block>
        <block symbolname="DesplExtSign" name="XLXI_18">
            <blockpin signalname="ext_signo(31:0)" name="Entrada(31:0)" />
            <blockpin signalname="XLXN_31(31:0)" name="Salida(31:0)" />
        </block>
        <block symbolname="SumadorPC4" name="XLXI_51">
            <blockpin signalname="PCo(31:0)" name="a(31:0)" />
            <blockpin signalname="XLXN_58(31:0)" name="Salida(31:0)" />
        </block>
        <block symbolname="DesplJ" name="XLXI_49">
            <blockpin signalname="IM(25:0)" name="Entrada(25:0)" />
            <blockpin signalname="XLXN_84(27:0)" name="Salida(27:0)" />
        </block>
        <block symbolname="aux_J" name="XLXI_48">
            <blockpin signalname="PCo(31:28)" name="PC_J1(3:0)" />
            <blockpin signalname="XLXN_84(27:0)" name="PC_J2(27:0)" />
            <blockpin signalname="XLXN_175(31:0)" name="salida(31:0)" />
        </block>
        <block symbolname="UnidadControl" name="XLXI_1">
            <blockpin signalname="XLXN_113" name="cero" />
            <blockpin signalname="IM(31:26)" name="IM(31:26)" />
            <blockpin signalname="IM(5:0)" name="IM_S(5:0)" />
            <blockpin signalname="XLXN_180" name="Sel_rd" />
            <blockpin signalname="XLXN_181" name="Ar_wr" />
            <blockpin signalname="Ctrl_OP1" name="Op1" />
            <blockpin signalname="XLXN_178" name="Mem_wr" />
            <blockpin signalname="XLXN_186" name="AR_data" />
            <blockpin signalname="XLXN_179(1:0)" name="Op2(1:0)" />
            <blockpin signalname="XLXN_198(1:0)" name="PC_in(1:0)" />
            <blockpin signalname="XLXN_206(3:0)" name="ALU_ctr(3:0)" />
        </block>
        <block symbolname="AR_data" name="XLXI_10">
            <blockpin signalname="XLXN_186" name="Seleccion" />
            <blockpin signalname="salida_ALU(31:0)" name="Entrada0(31:0)" />
            <blockpin signalname="XLXN_94(31:0)" name="Entrada1(31:0)" />
            <blockpin signalname="XLXN_308(31:0)" name="Salida(31:0)" />
        </block>
        <block symbolname="MemDatos" name="XLXI_9">
            <blockpin signalname="CLK2" name="clk" />
            <blockpin signalname="salida_ALU(9:0)" name="addr(9:0)" />
            <blockpin signalname="XLXN_9(31:0)" name="dato(31:0)" />
            <blockpin signalname="XLXN_94(31:0)" name="dout(31:0)" />
            <blockpin signalname="XLXN_178" name="seleccion" />
        </block>
        <block symbolname="Receptor" name="XLXI_69">
            <blockpin signalname="CLK2" name="clk" />
            <blockpin signalname="rst" name="rst" />
            <blockpin signalname="XLXN_284" name="RD" />
            <blockpin signalname="rxd" name="RxD" />
            <blockpin signalname="XLXN_255" name="DD" />
            <blockpin name="FE" />
            <blockpin signalname="XLXN_281(7:0)" name="DRx(7:0)" />
        </block>
        <block symbolname="FSM_Dir" name="XLXI_70">
            <blockpin signalname="CLK2" name="CLK" />
            <blockpin signalname="rst" name="Rst" />
            <blockpin signalname="XLXN_255" name="DD" />
            <blockpin signalname="XLXN_281(7:0)" name="I_Dato(7:0)" />
            <blockpin name="SeleMux" />
            <blockpin signalname="XLXN_279" name="we" />
            <blockpin signalname="XLXN_284" name="RD" />
            <blockpin name="O_Dir(31:0)" />
            <blockpin signalname="XLXN_299(7:0)" name="O_Loc(7:0)" />
            <blockpin signalname="XLXN_311(7:0)" name="O_Dir1(7:0)" />
            <blockpin signalname="XLXN_312(7:0)" name="O_Dir2(7:0)" />
            <blockpin signalname="XLXN_313(7:0)" name="O_Dir3(7:0)" />
            <blockpin signalname="XLXN_319(7:0)" name="O_Dir4(7:0)" />
            <blockpin name="O_Leds(7:0)" />
        </block>
        <block symbolname="constant" name="XLXI_71">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_263" name="O" />
        </block>
        <block symbolname="PC" name="XLXI_73">
            <blockpin signalname="rst" name="rst" />
            <blockpin signalname="CLK2" name="clk" />
            <blockpin signalname="PC_INP(31:0)" name="D(31:0)" />
            <blockpin signalname="PCo(31:0)" name="Q(31:0)" />
            <blockpin signalname="XLXN_265" name="ce" />
            <blockpin signalname="Leds(7:0)" name="Q_low(7:0)" />
        </block>
        <block symbolname="constant" name="XLXI_74">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_265" name="O" />
        </block>
        <block symbolname="ExtractorShamt" name="XLXI_75">
            <blockpin signalname="IM(31:0)" name="IM(31:0)" />
            <blockpin signalname="shamp(31:0)" name="shamt(31:0)" />
        </block>
        <block symbolname="DivisorReloj" name="XLXI_76">
            <blockpin signalname="CLK" name="clk_in" />
            <blockpin signalname="rst" name="rst" />
            <blockpin signalname="CLK2" name="clk_out" />
        </block>
        <block symbolname="UnidorBytes" name="XLXI_79">
            <blockpin signalname="XLXN_319(7:0)" name="B1(7:0)" />
            <blockpin signalname="XLXN_313(7:0)" name="B2(7:0)" />
            <blockpin signalname="XLXN_312(7:0)" name="B3(7:0)" />
            <blockpin signalname="XLXN_311(7:0)" name="B4(7:0)" />
            <blockpin signalname="XLXN_318(31:0)" name="D32(31:0)" />
        </block>
        <block symbolname="MUX_2_1_32b" name="XLXI_80">
            <blockpin signalname="selec" name="sel" />
            <blockpin signalname="IM(31:0)" name="IN0(31:0)" />
            <blockpin signalname="A2(31:0)" name="IN1(31:0)" />
            <blockpin signalname="XLXN_305(31:0)" name="OUT1(31:0)" />
        </block>
        <block symbolname="CONTROL_DISPLAY" name="XLXI_77">
            <blockpin signalname="CLK" name="clk" />
            <blockpin signalname="XLXN_270" name="ce_prin" />
            <blockpin signalname="XLXN_305(31:0)" name="din(31:0)" />
            <blockpin signalname="AN(3:0)" name="AN(3:0)" />
            <blockpin signalname="seg(7:0)" name="seg(7:0)" />
        </block>
        <block symbolname="constant" name="XLXI_78">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_270" name="O" />
        </block>
        <block symbolname="A" name="XLXI_83">
            <blockpin signalname="XLXN_181" name="ce" />
            <blockpin signalname="CLK2" name="clk" />
            <blockpin signalname="XLXN_308(31:0)" name="D(31:0)" />
            <blockpin signalname="A2(31:0)" name="Q(31:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="7040" height="5440">
        <instance x="2400" y="2208" name="XLXI_3" orien="R0">
        </instance>
        <instance x="3312" y="2384" name="XLXI_4" orien="R0">
        </instance>
        <branch name="DIR_AR(4:0)">
            <wire x2="3968" y1="2224" y2="2224" x1="3696" />
        </branch>
        <instance x="3968" y="2320" name="XLXI_2" orien="R0">
        </instance>
        <branch name="IM(25:21)">
            <wire x2="3968" y1="2096" y2="2096" x1="2928" />
        </branch>
        <branch name="XLXN_7(31:0)">
            <wire x2="4672" y1="1968" y2="1968" x1="4352" />
        </branch>
        <instance x="3312" y="2688" name="XLXI_7" orien="R0">
        </instance>
        <instance x="4672" y="2000" name="XLXI_5" orien="R0">
        </instance>
        <instance x="4672" y="2576" name="XLXI_6" orien="R0">
        </instance>
        <instance x="5440" y="2000" name="XLXI_8" orien="R0">
        </instance>
        <branch name="XLXN_14(31:0)">
            <wire x2="5440" y1="1840" y2="1840" x1="5104" />
        </branch>
        <branch name="XLXN_15(31:0)">
            <wire x2="5264" y1="2288" y2="2288" x1="5104" />
            <wire x2="5264" y1="1904" y2="2288" x1="5264" />
            <wire x2="5440" y1="1904" y2="1904" x1="5264" />
        </branch>
        <instance x="5648" y="1200" name="XLXI_16" orien="R0">
        </instance>
        <instance x="5104" y="1136" name="XLXI_17" orien="R0">
        </instance>
        <instance x="4528" y="1136" name="XLXI_18" orien="R0">
        </instance>
        <branch name="XLXN_30(31:0)">
            <wire x2="5648" y1="1040" y2="1040" x1="5488" />
        </branch>
        <branch name="XLXN_31(31:0)">
            <wire x2="5104" y1="1104" y2="1104" x1="4944" />
        </branch>
        <bustap x2="2928" y1="1904" y2="1904" x1="2832" />
        <bustap x2="2928" y1="2096" y2="2096" x1="2832" />
        <bustap x2="2928" y1="2160" y2="2160" x1="2832" />
        <bustap x2="2928" y1="2352" y2="2352" x1="2832" />
        <bustap x2="2928" y1="2656" y2="2656" x1="2832" />
        <branch name="IM(20:16)">
            <wire x2="3152" y1="2160" y2="2160" x1="2928" />
            <wire x2="3968" y1="2160" y2="2160" x1="3152" />
            <wire x2="3152" y1="2160" y2="2288" x1="3152" />
            <wire x2="3312" y1="2288" y2="2288" x1="3152" />
        </branch>
        <branch name="IM(15:11)">
            <wire x2="3312" y1="2352" y2="2352" x1="2928" />
        </branch>
        <instance x="2304" y="944" name="XLXI_51" orien="R0">
        </instance>
        <bustap x2="2928" y1="1392" y2="1392" x1="2832" />
        <bustap x2="2928" y1="1616" y2="1616" x1="2832" />
        <branch name="IM(31:26)">
            <wire x2="3424" y1="1392" y2="1392" x1="2928" />
        </branch>
        <branch name="IM(5:0)">
            <wire x2="3424" y1="1616" y2="1616" x1="2928" />
        </branch>
        <bustap x2="6048" y1="2032" y2="2032" x1="5952" />
        <branch name="IM(31:0)">
            <wire x2="2832" y1="1856" y2="1856" x1="2784" />
            <wire x2="2832" y1="1856" y2="1904" x1="2832" />
            <wire x2="2832" y1="1904" y2="2016" x1="2832" />
            <wire x2="2832" y1="2016" y2="2096" x1="2832" />
            <wire x2="2832" y1="2096" y2="2160" x1="2832" />
            <wire x2="2832" y1="2160" y2="2352" x1="2832" />
            <wire x2="2832" y1="2352" y2="2656" x1="2832" />
            <wire x2="2832" y1="2656" y2="2768" x1="2832" />
            <wire x2="3680" y1="2768" y2="2768" x1="2832" />
            <wire x2="3680" y1="2768" y2="3312" x1="3680" />
            <wire x2="4528" y1="3312" y2="3312" x1="3680" />
            <wire x2="2816" y1="1808" y2="2016" x1="2816" />
            <wire x2="2832" y1="2016" y2="2016" x1="2816" />
            <wire x2="4416" y1="1808" y2="1808" x1="2816" />
            <wire x2="4416" y1="1808" y2="2032" x1="4416" />
            <wire x2="5440" y1="2032" y2="2032" x1="4416" />
            <wire x2="2832" y1="464" y2="576" x1="2832" />
            <wire x2="2832" y1="576" y2="1040" x1="2832" />
            <wire x2="2832" y1="1040" y2="1392" x1="2832" />
            <wire x2="2832" y1="1392" y2="1616" x1="2832" />
            <wire x2="2832" y1="1616" y2="1856" x1="2832" />
            <wire x2="3008" y1="1040" y2="1040" x1="2832" />
        </branch>
        <bustap x2="2256" y1="512" y2="512" x1="2160" />
        <branch name="PCo(31:28)">
            <wire x2="5680" y1="512" y2="512" x1="2256" />
        </branch>
        <bustap x2="2928" y1="576" y2="576" x1="2832" />
        <branch name="IM(25:0)">
            <wire x2="4528" y1="576" y2="576" x1="2928" />
        </branch>
        <branch name="XLXN_84(27:0)">
            <wire x2="5680" y1="576" y2="576" x1="4944" />
        </branch>
        <instance x="4528" y="608" name="XLXI_49" orien="R0">
        </instance>
        <instance x="5680" y="608" name="XLXI_48" orien="R0">
        </instance>
        <branch name="PC_INP(31:0)">
            <wire x2="1536" y1="768" y2="1376" x1="1536" />
            <wire x2="1696" y1="1376" y2="1376" x1="1536" />
            <wire x2="6160" y1="768" y2="768" x1="1536" />
            <wire x2="6160" y1="768" y2="912" x1="6160" />
            <wire x2="6160" y1="912" y2="912" x1="6080" />
        </branch>
        <branch name="XLXN_58(31:0)">
            <wire x2="5024" y1="912" y2="912" x1="2688" />
            <wire x2="5648" y1="912" y2="912" x1="5024" />
            <wire x2="5024" y1="912" y2="1040" x1="5024" />
            <wire x2="5104" y1="1040" y2="1040" x1="5024" />
        </branch>
        <branch name="XLXN_175(31:0)">
            <wire x2="5568" y1="688" y2="976" x1="5568" />
            <wire x2="5648" y1="976" y2="976" x1="5568" />
            <wire x2="6160" y1="688" y2="688" x1="5568" />
            <wire x2="6160" y1="512" y2="512" x1="6064" />
            <wire x2="6160" y1="512" y2="688" x1="6160" />
        </branch>
        <branch name="Ctrl_OP1">
            <wire x2="4656" y1="1296" y2="1296" x1="3808" />
            <wire x2="4656" y1="1296" y2="1840" x1="4656" />
            <wire x2="4672" y1="1840" y2="1840" x1="4656" />
        </branch>
        <branch name="XLXN_178">
            <wire x2="6032" y1="1360" y2="1360" x1="3808" />
            <wire x2="6032" y1="1360" y2="1968" x1="6032" />
            <wire x2="6272" y1="1968" y2="1968" x1="6032" />
        </branch>
        <branch name="XLXN_180">
            <wire x2="3296" y1="1968" y2="2224" x1="3296" />
            <wire x2="3312" y1="2224" y2="2224" x1="3296" />
            <wire x2="3888" y1="1968" y2="1968" x1="3296" />
            <wire x2="3888" y1="1168" y2="1168" x1="3808" />
            <wire x2="3888" y1="1168" y2="1968" x1="3888" />
        </branch>
        <branch name="XLXN_181">
            <wire x2="3952" y1="1232" y2="1232" x1="3808" />
            <wire x2="3952" y1="1232" y2="1968" x1="3952" />
            <wire x2="3968" y1="1968" y2="1968" x1="3952" />
            <wire x2="3952" y1="1968" y2="3104" x1="3952" />
            <wire x2="3968" y1="3104" y2="3104" x1="3952" />
        </branch>
        <branch name="XLXN_179(1:0)">
            <wire x2="4496" y1="1488" y2="1488" x1="3808" />
            <wire x2="4496" y1="1488" y2="2544" x1="4496" />
            <wire x2="4672" y1="2544" y2="2544" x1="4496" />
        </branch>
        <instance x="3424" y="1648" name="XLXI_1" orien="R0">
        </instance>
        <branch name="XLXN_113">
            <wire x2="3344" y1="1168" y2="1728" x1="3344" />
            <wire x2="5840" y1="1728" y2="1728" x1="3344" />
            <wire x2="5840" y1="1728" y2="1840" x1="5840" />
            <wire x2="3424" y1="1168" y2="1168" x1="3344" />
            <wire x2="5840" y1="1840" y2="1840" x1="5824" />
        </branch>
        <branch name="XLXN_186">
            <wire x2="5120" y1="1424" y2="1424" x1="3808" />
            <wire x2="5120" y1="1424" y2="2352" x1="5120" />
            <wire x2="6272" y1="2352" y2="2352" x1="5120" />
        </branch>
        <branch name="salida_ALU(31:0)">
            <wire x2="5952" y1="1968" y2="1968" x1="5824" />
            <wire x2="5952" y1="1968" y2="2032" x1="5952" />
            <wire x2="5952" y1="2032" y2="2416" x1="5952" />
            <wire x2="6272" y1="2416" y2="2416" x1="5952" />
            <wire x2="5952" y1="1936" y2="1968" x1="5952" />
        </branch>
        <branch name="XLXN_198(1:0)">
            <wire x2="5568" y1="1552" y2="1552" x1="3808" />
            <wire x2="5648" y1="1168" y2="1168" x1="5568" />
            <wire x2="5568" y1="1168" y2="1552" x1="5568" />
        </branch>
        <branch name="XLXN_94(31:0)">
            <wire x2="6192" y1="2256" y2="2480" x1="6192" />
            <wire x2="6272" y1="2480" y2="2480" x1="6192" />
            <wire x2="6752" y1="2256" y2="2256" x1="6192" />
            <wire x2="6752" y1="1904" y2="1904" x1="6656" />
            <wire x2="6752" y1="1904" y2="2256" x1="6752" />
        </branch>
        <instance x="6272" y="2512" name="XLXI_10" orien="R0">
        </instance>
        <instance x="6272" y="2128" name="XLXI_9" orien="R0">
        </instance>
        <branch name="salida_ALU(9:0)">
            <wire x2="6272" y1="2032" y2="2032" x1="6048" />
        </branch>
        <branch name="XLXN_206(3:0)">
            <wire x2="5184" y1="1616" y2="1616" x1="3808" />
            <wire x2="5184" y1="1616" y2="1968" x1="5184" />
            <wire x2="5440" y1="1968" y2="1968" x1="5184" />
        </branch>
        <instance x="416" y="2208" name="XLXI_69" orien="R0">
        </instance>
        <branch name="rxd">
            <wire x2="416" y1="2176" y2="2176" x1="224" />
        </branch>
        <iomarker fontsize="28" x="224" y="2176" name="rxd" orien="R180" />
        <iomarker fontsize="28" x="208" y="2048" name="rst" orien="R180" />
        <branch name="XLXN_255">
            <wire x2="1472" y1="1984" y2="1984" x1="800" />
        </branch>
        <instance x="1472" y="2112" name="XLXI_70" orien="R0">
        </instance>
        <branch name="XLXN_263">
            <wire x2="2400" y1="1920" y2="1920" x1="2368" />
        </branch>
        <instance x="2224" y="1888" name="XLXI_71" orien="R0">
        </instance>
        <branch name="ext_signo(31:0)">
            <wire x2="3776" y1="2656" y2="2656" x1="3696" />
            <wire x2="4432" y1="2416" y2="2416" x1="3776" />
            <wire x2="4672" y1="2416" y2="2416" x1="4432" />
            <wire x2="3776" y1="2416" y2="2656" x1="3776" />
            <wire x2="4528" y1="1104" y2="1104" x1="4432" />
            <wire x2="4432" y1="1104" y2="2416" x1="4432" />
        </branch>
        <branch name="IM(15:0)">
            <wire x2="3152" y1="2656" y2="2656" x1="2928" />
            <wire x2="3312" y1="2656" y2="2656" x1="3152" />
            <wire x2="3712" y1="2464" y2="2464" x1="3152" />
            <wire x2="3152" y1="2464" y2="2656" x1="3152" />
            <wire x2="4672" y1="2352" y2="2352" x1="3712" />
            <wire x2="3712" y1="2352" y2="2464" x1="3712" />
        </branch>
        <instance x="1696" y="1408" name="XLXI_73" orien="R0">
        </instance>
        <branch name="PCo(31:0)">
            <wire x2="2160" y1="1248" y2="1248" x1="2080" />
            <wire x2="2160" y1="1248" y2="2048" x1="2160" />
            <wire x2="2160" y1="2048" y2="2080" x1="2160" />
            <wire x2="2160" y1="448" y2="512" x1="2160" />
            <wire x2="2160" y1="512" y2="912" x1="2160" />
            <wire x2="2160" y1="912" y2="1248" x1="2160" />
            <wire x2="2304" y1="912" y2="912" x1="2160" />
        </branch>
        <branch name="XLXN_265">
            <wire x2="1696" y1="1440" y2="1440" x1="1664" />
        </branch>
        <instance x="1520" y="1408" name="XLXI_74" orien="R0">
        </instance>
        <branch name="IM(10:6)">
            <wire x2="3040" y1="1904" y2="1904" x1="2928" />
            <wire x2="4672" y1="1904" y2="1904" x1="3040" />
            <wire x2="3296" y1="1792" y2="1792" x1="3040" />
            <wire x2="3040" y1="1792" y2="1904" x1="3040" />
        </branch>
        <branch name="XLXN_9(31:0)">
            <wire x2="4560" y1="2288" y2="2288" x1="4352" />
            <wire x2="4672" y1="2288" y2="2288" x1="4560" />
            <wire x2="4560" y1="2240" y2="2288" x1="4560" />
            <wire x2="6272" y1="2240" y2="2240" x1="4560" />
            <wire x2="6272" y1="2096" y2="2240" x1="6272" />
        </branch>
        <branch name="sas(4:0)">
            <wire x2="5856" y1="2160" y2="2160" x1="5824" />
        </branch>
        <iomarker fontsize="28" x="5856" y="2160" name="sas(4:0)" orien="R0" />
        <instance x="3008" y="1072" name="XLXI_75" orien="R0">
        </instance>
        <branch name="shamp(31:0)">
            <wire x2="3792" y1="1040" y2="1040" x1="3392" />
            <wire x2="3824" y1="992" y2="992" x1="3792" />
            <wire x2="3792" y1="992" y2="1040" x1="3792" />
        </branch>
        <iomarker fontsize="28" x="3824" y="992" name="shamp(31:0)" orien="R0" />
        <iomarker fontsize="28" x="1024" y="3088" name="CLK" orien="R180" />
        <instance x="2512" y="3248" name="XLXI_76" orien="R0">
        </instance>
        <branch name="XLXN_279">
            <wire x2="2128" y1="1888" y2="1888" x1="1856" />
            <wire x2="2128" y1="1888" y2="1984" x1="2128" />
            <wire x2="2400" y1="1984" y2="1984" x1="2128" />
        </branch>
        <branch name="XLXN_281(7:0)">
            <wire x2="1136" y1="2176" y2="2176" x1="800" />
            <wire x2="1136" y1="2064" y2="2176" x1="1136" />
            <wire x2="1472" y1="2064" y2="2064" x1="1136" />
        </branch>
        <branch name="XLXN_284">
            <wire x2="400" y1="1136" y2="2112" x1="400" />
            <wire x2="416" y1="2112" y2="2112" x1="400" />
            <wire x2="2192" y1="1136" y2="1136" x1="400" />
            <wire x2="2192" y1="1136" y2="1952" x1="2192" />
            <wire x2="1920" y1="1952" y2="1952" x1="1856" />
            <wire x2="1920" y1="1952" y2="2272" x1="1920" />
            <wire x2="2192" y1="1952" y2="1952" x1="1920" />
        </branch>
        <branch name="CLK2">
            <wire x2="1696" y1="1248" y2="1248" x1="96" />
            <wire x2="96" y1="1248" y2="2960" x1="96" />
            <wire x2="3872" y1="2960" y2="2960" x1="96" />
            <wire x2="6112" y1="2960" y2="2960" x1="3872" />
            <wire x2="3872" y1="2960" y2="3168" x1="3872" />
            <wire x2="3968" y1="3168" y2="3168" x1="3872" />
            <wire x2="352" y1="1824" y2="1984" x1="352" />
            <wire x2="416" y1="1984" y2="1984" x1="352" />
            <wire x2="1360" y1="1824" y2="1824" x1="352" />
            <wire x2="1360" y1="1824" y2="2432" x1="1360" />
            <wire x2="3168" y1="2432" y2="2432" x1="1360" />
            <wire x2="3168" y1="2432" y2="3152" x1="3168" />
            <wire x2="3168" y1="3152" y2="3168" x1="3168" />
            <wire x2="3872" y1="3168" y2="3168" x1="3168" />
            <wire x2="1472" y1="1824" y2="1824" x1="1360" />
            <wire x2="1920" y1="1728" y2="1728" x1="1360" />
            <wire x2="1920" y1="1728" y2="1856" x1="1920" />
            <wire x2="2400" y1="1856" y2="1856" x1="1920" />
            <wire x2="1360" y1="1728" y2="1824" x1="1360" />
            <wire x2="3168" y1="3152" y2="3152" x1="2896" />
            <wire x2="3904" y1="2032" y2="2032" x1="3872" />
            <wire x2="3968" y1="2032" y2="2032" x1="3904" />
            <wire x2="3872" y1="2032" y2="2960" x1="3872" />
            <wire x2="4400" y1="1872" y2="1872" x1="3904" />
            <wire x2="4400" y1="1872" y2="2096" x1="4400" />
            <wire x2="5440" y1="2096" y2="2096" x1="4400" />
            <wire x2="3904" y1="1872" y2="2032" x1="3904" />
            <wire x2="6272" y1="1904" y2="1904" x1="6112" />
            <wire x2="6112" y1="1904" y2="2960" x1="6112" />
        </branch>
        <instance x="2080" y="2832" name="XLXI_79" orien="R0">
        </instance>
        <branch name="Leds(7:0)">
            <wire x2="2112" y1="1440" y2="1440" x1="2080" />
        </branch>
        <iomarker fontsize="28" x="2112" y="1440" name="Leds(7:0)" orien="R0" />
        <branch name="rst">
            <wire x2="336" y1="2048" y2="2048" x1="208" />
            <wire x2="416" y1="2048" y2="2048" x1="336" />
            <wire x2="336" y1="2048" y2="3216" x1="336" />
            <wire x2="2512" y1="3216" y2="3216" x1="336" />
            <wire x2="1696" y1="1312" y2="1312" x1="336" />
            <wire x2="336" y1="1312" y2="1904" x1="336" />
            <wire x2="1472" y1="1904" y2="1904" x1="336" />
            <wire x2="336" y1="1904" y2="2048" x1="336" />
        </branch>
        <branch name="CLK">
            <wire x2="1264" y1="3088" y2="3088" x1="1024" />
            <wire x2="2096" y1="3088" y2="3088" x1="1264" />
            <wire x2="2496" y1="3088" y2="3088" x1="2096" />
            <wire x2="2496" y1="3088" y2="3152" x1="2496" />
            <wire x2="2512" y1="3152" y2="3152" x1="2496" />
            <wire x2="2096" y1="3088" y2="3376" x1="2096" />
            <wire x2="5312" y1="3376" y2="3376" x1="2096" />
            <wire x2="1264" y1="3072" y2="3088" x1="1264" />
            <wire x2="1424" y1="3072" y2="3072" x1="1264" />
        </branch>
        <branch name="XLXN_299(7:0)">
            <wire x2="2128" y1="2080" y2="2080" x1="1856" />
            <wire x2="2128" y1="2080" y2="2112" x1="2128" />
            <wire x2="2400" y1="2112" y2="2112" x1="2128" />
        </branch>
        <instance x="5312" y="3408" name="XLXI_77" orien="R0">
        </instance>
        <branch name="XLXN_270">
            <wire x2="5312" y1="3312" y2="3312" x1="5280" />
        </branch>
        <instance x="5136" y="3280" name="XLXI_78" orien="R0">
        </instance>
        <branch name="AN(3:0)">
            <wire x2="5728" y1="3248" y2="3248" x1="5696" />
        </branch>
        <branch name="seg(7:0)">
            <wire x2="5728" y1="3376" y2="3376" x1="5696" />
        </branch>
        <iomarker fontsize="28" x="5728" y="3248" name="AN(3:0)" orien="R0" />
        <iomarker fontsize="28" x="5728" y="3376" name="seg(7:0)" orien="R0" />
        <instance x="4528" y="3344" name="XLXI_80" orien="R0">
        </instance>
        <branch name="XLXN_305(31:0)">
            <wire x2="5104" y1="3184" y2="3184" x1="4912" />
            <wire x2="5104" y1="3184" y2="3248" x1="5104" />
            <wire x2="5312" y1="3248" y2="3248" x1="5104" />
        </branch>
        <instance x="3968" y="3264" name="XLXI_83" orien="R0">
        </instance>
        <branch name="A2(31:0)">
            <wire x2="4432" y1="3104" y2="3104" x1="4352" />
            <wire x2="4432" y1="3104" y2="3248" x1="4432" />
            <wire x2="4528" y1="3248" y2="3248" x1="4432" />
        </branch>
        <branch name="XLXN_308(31:0)">
            <wire x2="3968" y1="2288" y2="2288" x1="3936" />
            <wire x2="3936" y1="2288" y2="2832" x1="3936" />
            <wire x2="3936" y1="2832" y2="3232" x1="3936" />
            <wire x2="3968" y1="3232" y2="3232" x1="3936" />
            <wire x2="6784" y1="2832" y2="2832" x1="3936" />
            <wire x2="6784" y1="2352" y2="2352" x1="6704" />
            <wire x2="6784" y1="2352" y2="2832" x1="6784" />
        </branch>
        <branch name="selec">
            <wire x2="4528" y1="3184" y2="3184" x1="4496" />
        </branch>
        <iomarker fontsize="28" x="4496" y="3184" name="selec" orien="R180" />
        <branch name="XLXN_311(7:0)">
            <wire x2="1968" y1="2144" y2="2144" x1="1856" />
            <wire x2="1968" y1="2144" y2="2800" x1="1968" />
            <wire x2="2080" y1="2800" y2="2800" x1="1968" />
        </branch>
        <branch name="XLXN_312(7:0)">
            <wire x2="1952" y1="2208" y2="2208" x1="1856" />
            <wire x2="1952" y1="2208" y2="2736" x1="1952" />
            <wire x2="2080" y1="2736" y2="2736" x1="1952" />
        </branch>
        <branch name="XLXN_313(7:0)">
            <wire x2="1904" y1="2272" y2="2272" x1="1856" />
            <wire x2="1904" y1="2272" y2="2672" x1="1904" />
            <wire x2="2080" y1="2672" y2="2672" x1="1904" />
        </branch>
        <branch name="XLXN_318(31:0)">
            <wire x2="2400" y1="2176" y2="2176" x1="2336" />
            <wire x2="2336" y1="2176" y2="2288" x1="2336" />
            <wire x2="2528" y1="2288" y2="2288" x1="2336" />
            <wire x2="2528" y1="2288" y2="2608" x1="2528" />
            <wire x2="2528" y1="2608" y2="2608" x1="2464" />
        </branch>
        <branch name="XLXN_319(7:0)">
            <wire x2="1936" y1="2336" y2="2336" x1="1856" />
            <wire x2="1936" y1="2336" y2="2608" x1="1936" />
            <wire x2="2080" y1="2608" y2="2608" x1="1936" />
        </branch>
        <bustap x2="2256" y1="2048" y2="2048" x1="2160" />
        <branch name="PCo(7:0)">
            <wire x2="2400" y1="2048" y2="2048" x1="2256" />
        </branch>
    </sheet>
</drawing>