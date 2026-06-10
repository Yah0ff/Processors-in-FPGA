<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="XLXN_2(31:0)" />
        <signal name="XLXN_13(31:0)" />
        <signal name="IM(25:21)" />
        <signal name="IM(20:16)" />
        <signal name="IM(15:0)" />
        <signal name="rxd" />
        <signal name="Ct(10)" />
        <signal name="rst_PC" />
        <signal name="XLXN_210(31:0)" />
        <signal name="Ct(5)" />
        <signal name="dwr(31:0)" />
        <signal name="XLXN_209(4:0)" />
        <signal name="XLXN_261(31:0)" />
        <signal name="IM(31:0)" />
        <signal name="Ct(19)" />
        <signal name="Ct(11)" />
        <signal name="Ct(14:12)" />
        <signal name="Ct(9)" />
        <signal name="Ct(3)" />
        <signal name="PC_leds(31:0)" />
        <signal name="Ct(1)" />
        <signal name="zero" />
        <signal name="XLXN_559(31:0)" />
        <signal name="Clk" />
        <signal name="Selec(31:0)" />
        <signal name="XLXN_636" />
        <signal name="Ct(18:15)" />
        <signal name="OP2(31:0)" />
        <signal name="OP1(31:0)" />
        <signal name="O_ALU(31:0)" />
        <signal name="XLXN_646" />
        <signal name="OPe(31:0)" />
        <signal name="Ct(19:0)" />
        <signal name="Ct(8)" />
        <signal name="Ct(6)" />
        <signal name="Ct(7)" />
        <signal name="Ct(4)" />
        <signal name="Ct(2)" />
        <signal name="Ct(0)" />
        <signal name="XLXN_680(31:0)" />
        <signal name="XLXN_709" />
        <signal name="XLXN_724" />
        <signal name="MemSal(31:0)" />
        <signal name="leds(7:0)" />
        <signal name="XLXN_790(7:0)" />
        <signal name="Mem_DIr(31:0)" />
        <signal name="Mem_Dat(31:0)" />
        <signal name="weMem" />
        <signal name="XLXN_795(31:0)" />
        <signal name="XLXN_797" />
        <signal name="XLXN_798" />
        <signal name="Rst2" />
        <signal name="Clk2" />
        <signal name="XLXN_806(31:0)" />
        <signal name="XLXN_807(31:0)" />
        <signal name="A2(31:0)" />
        <signal name="XLXN_813(31:0)" />
        <signal name="XLXN_826(4:0)" />
        <signal name="IM(15:11)" />
        <signal name="OPe(5:0)" />
        <signal name="OPe(31:26)" />
        <signal name="XLXN_842" />
        <signal name="CtrlSub(2:0)" />
        <signal name="addrrd(31:0)" />
        <signal name="CtrlSub(2)" />
        <signal name="XLXN_865(31:0)" />
        <signal name="CtrlSub(0)" />
        <signal name="CtrlSub(1)" />
        <signal name="XLXN_867(5:0)" />
        <signal name="XLXN_873(7:0)" />
        <signal name="ce_prin" />
        <signal name="seg(7:0)" />
        <signal name="AN(3:0)" />
        <signal name="XLXN_879(31:0)" />
        <signal name="XLXN_880(31:0)" />
        <signal name="Selec2" />
        <signal name="GPIO1" />
        <signal name="GPIO2" />
        <signal name="GPIO3" />
        <signal name="GPIO4" />
        <signal name="selec" />
        <signal name="XLXN_882(31:0)" />
        <signal name="XLXN_883" />
        <signal name="XLXN_884" />
        <signal name="XLXN_885(31:0)" />
        <signal name="XLXN_886" />
        <signal name="XLXN_888" />
        <signal name="XLXN_889(31:0)" />
        <signal name="XLXN_890(31:0)" />
        <signal name="XLXN_891(7:0)" />
        <signal name="XLXN_892" />
        <port polarity="Input" name="rxd" />
        <port polarity="Input" name="rst_PC" />
        <port polarity="Output" name="leds(7:0)" />
        <port polarity="Input" name="Rst2" />
        <port polarity="Input" name="Clk2" />
        <port polarity="Output" name="seg(7:0)" />
        <port polarity="Output" name="AN(3:0)" />
        <port polarity="Input" name="Selec2" />
        <port polarity="BiDirectional" name="GPIO1" />
        <port polarity="BiDirectional" name="GPIO2" />
        <port polarity="BiDirectional" name="GPIO3" />
        <port polarity="BiDirectional" name="GPIO4" />
        <port polarity="Input" name="selec" />
        <blockdef name="ARCHIVO_DE_REGISTROS">
            <timestamp>2023-1-30T18:32:14</timestamp>
            <rect width="256" x="64" y="-384" height="384" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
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
        </blockdef>
        <blockdef name="A">
            <timestamp>2023-1-16T22:49:17</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
        </blockdef>
        <blockdef name="B">
            <timestamp>2023-1-16T22:49:23</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
        </blockdef>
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
        <blockdef name="ALU">
            <timestamp>2026-3-25T22:17:9</timestamp>
            <line x2="0" y1="96" y2="96" x1="64" />
            <line x2="384" y1="96" y2="96" x1="320" />
            <line x2="384" y1="32" y2="32" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="256" x="64" y="-192" height="320" />
        </blockdef>
        <blockdef name="ALU_out">
            <timestamp>2026-3-12T16:24:49</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
        </blockdef>
        <blockdef name="MUX_8_1_32bits">
            <timestamp>2026-5-5T17:53:11</timestamp>
            <rect width="64" x="0" y="20" height="24" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <rect width="64" x="320" y="-300" height="24" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="0" y="-300" height="24" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <rect width="256" x="64" y="-320" height="384" />
        </blockdef>
        <blockdef name="MDR">
            <timestamp>2023-1-16T22:49:33</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
        </blockdef>
        <blockdef name="IR">
            <timestamp>2023-1-16T22:49:28</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
        </blockdef>
        <blockdef name="PC">
            <timestamp>2026-5-6T18:31:13</timestamp>
            <rect width="64" x="320" y="84" height="24" />
            <line x2="384" y1="96" y2="96" x1="320" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="256" x="64" y="-192" height="320" />
        </blockdef>
        <blockdef name="EXTENSION_DE_SIGNO">
            <timestamp>2023-1-16T23:33:43</timestamp>
            <rect width="256" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="DESPLAZAMIENTO">
            <timestamp>2023-1-16T23:35:7</timestamp>
            <rect width="256" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="or2">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-64" y2="-64" x1="0" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="192" y1="-96" y2="-96" x1="256" />
            <arc ex="192" ey="-96" sx="112" sy="-48" r="88" cx="116" cy="-136" />
            <arc ex="48" ey="-144" sx="48" sy="-48" r="56" cx="16" cy="-96" />
            <line x2="48" y1="-144" y2="-144" x1="112" />
            <arc ex="112" ey="-144" sx="192" sy="-96" r="88" cx="116" cy="-56" />
            <line x2="48" y1="-48" y2="-48" x1="112" />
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
        <blockdef name="Receptor">
            <timestamp>2026-3-24T23:22:26</timestamp>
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
            <timestamp>2026-4-6T17:38:25</timestamp>
            <rect width="64" x="320" y="276" height="24" />
            <line x2="384" y1="288" y2="288" x1="320" />
            <line x2="384" y1="32" y2="32" x1="320" />
            <line x2="384" y1="96" y2="96" x1="320" />
            <line x2="384" y1="160" y2="160" x1="320" />
            <rect width="64" x="320" y="212" height="24" />
            <line x2="384" y1="224" y2="224" x1="320" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="256" x="64" y="-256" height="576" />
        </blockdef>
        <blockdef name="constant">
            <timestamp>2006-1-1T10:10:10</timestamp>
            <rect width="112" x="0" y="0" height="64" />
            <line x2="112" y1="32" y2="32" x1="144" />
        </blockdef>
        <blockdef name="FSM_Multi">
            <timestamp>2026-5-18T5:37:30</timestamp>
            <rect width="64" x="320" y="148" height="24" />
            <line x2="384" y1="160" y2="160" x1="320" />
            <rect width="64" x="320" y="84" height="24" />
            <line x2="384" y1="96" y2="96" x1="320" />
            <line x2="384" y1="32" y2="32" x1="320" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-428" height="24" />
            <line x2="384" y1="-416" y2="-416" x1="320" />
            <rect width="256" x="64" y="-448" height="640" />
        </blockdef>
        <blockdef name="Mem">
            <timestamp>2026-5-26T15:10:35</timestamp>
            <line x2="384" y1="496" y2="496" x1="320" />
            <line x2="384" y1="560" y2="560" x1="320" />
            <line x2="384" y1="624" y2="624" x1="320" />
            <line x2="384" y1="688" y2="688" x1="320" />
            <line x2="0" y1="32" y2="32" x1="64" />
            <line x2="0" y1="96" y2="96" x1="64" />
            <rect width="64" x="0" y="292" height="24" />
            <line x2="0" y1="304" y2="304" x1="64" />
            <rect width="64" x="0" y="228" height="24" />
            <line x2="0" y1="240" y2="240" x1="64" />
            <rect width="64" x="320" y="180" height="24" />
            <line x2="384" y1="192" y2="192" x1="320" />
            <rect width="64" x="0" y="356" height="24" />
            <line x2="0" y1="368" y2="368" x1="64" />
            <rect width="256" x="64" y="-64" height="832" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
        </blockdef>
        <blockdef name="Ext8to32">
            <timestamp>2026-5-6T21:6:37</timestamp>
            <rect width="256" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="inv">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="160" y1="-32" y2="-32" x1="224" />
            <line x2="128" y1="-64" y2="-32" x1="64" />
            <line x2="64" y1="-32" y2="0" x1="128" />
            <line x2="64" y1="0" y2="-64" x1="64" />
            <circle r="16" cx="144" cy="-32" />
        </blockdef>
        <blockdef name="DivisorReloj">
            <timestamp>2026-5-14T6:1:10</timestamp>
            <rect width="256" x="64" y="-128" height="128" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
        </blockdef>
        <blockdef name="Mux_dwr">
            <timestamp>2026-5-17T19:52:4</timestamp>
            <rect width="256" x="64" y="-320" height="344" />
            <line x2="0" y1="-272" y2="-272" x1="64" />
            <line x2="0" y1="-208" y2="-208" x1="64" />
            <rect width="64" x="0" y="-92" height="24" />
            <line x2="0" y1="-80" y2="-80" x1="64" />
            <rect width="64" x="0" y="-156" height="24" />
            <line x2="0" y1="-144" y2="-144" x1="64" />
            <rect width="64" x="0" y="-28" height="24" />
            <line x2="0" y1="-16" y2="-16" x1="64" />
            <rect width="64" x="320" y="-284" height="24" />
            <line x2="384" y1="-272" y2="-272" x1="320" />
        </blockdef>
        <blockdef name="Mux_addRd">
            <timestamp>2026-5-17T19:59:3</timestamp>
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="256" x="64" y="-320" height="264" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="320" y="-300" height="24" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
        </blockdef>
        <block symbolname="B" name="XLXI_3">
            <blockpin signalname="Ct(10)" name="ce" />
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="XLXN_2(31:0)" name="D(31:0)" />
            <blockpin signalname="XLXN_680(31:0)" name="Q(31:0)" />
        </block>
        <block symbolname="A" name="XLXI_2">
            <blockpin signalname="Ct(9)" name="ce" />
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="XLXN_210(31:0)" name="D(31:0)" />
            <blockpin signalname="XLXN_13(31:0)" name="Q(31:0)" />
        </block>
        <block symbolname="MUX_2_1_5b" name="XLXI_4">
            <blockpin signalname="Ct(6)" name="sel" />
            <blockpin signalname="IM(25:21)" name="IN0(4:0)" />
            <blockpin signalname="IM(20:16)" name="IN1(4:0)" />
            <blockpin signalname="XLXN_209(4:0)" name="OUT1(4:0)" />
        </block>
        <block symbolname="MUX_2_1_32b" name="XLXI_6">
            <blockpin signalname="Ct(11)" name="sel" />
            <blockpin signalname="XLXN_13(31:0)" name="IN0(31:0)" />
            <blockpin signalname="PC_leds(31:0)" name="IN1(31:0)" />
            <blockpin signalname="OP1(31:0)" name="OUT1(31:0)" />
        </block>
        <block symbolname="MUX_8_1_32bits" name="XLXI_9">
            <blockpin signalname="XLXN_680(31:0)" name="IN0(31:0)" />
            <blockpin signalname="IM(31:0)" name="IN2(31:0)" />
            <blockpin signalname="XLXN_261(31:0)" name="IN4(31:0)" />
            <blockpin signalname="XLXN_559(31:0)" name="IN5(31:0)" />
            <blockpin signalname="Ct(14:12)" name="sel(2:0)" />
            <blockpin signalname="OP2(31:0)" name="OUT1(31:0)" />
            <blockpin signalname="IM(31:0)" name="IN1(31:0)" />
        </block>
        <block symbolname="MDR" name="XLXI_11">
            <blockpin signalname="Ct(4)" name="ce" />
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="MemSal(31:0)" name="D(31:0)" />
            <blockpin signalname="XLXN_813(31:0)" name="Q(31:0)" />
        </block>
        <block symbolname="EXTENSION_DE_SIGNO" name="XLXI_44">
            <blockpin signalname="IM(15:0)" name="A(15:0)" />
            <blockpin signalname="XLXN_559(31:0)" name="B(31:0)" />
        </block>
        <block symbolname="ALU" name="XLXI_7">
            <blockpin signalname="Ct(18:15)" name="ctr(3:0)" />
            <blockpin signalname="OP1(31:0)" name="op1(31:0)" />
            <blockpin signalname="OP2(31:0)" name="op2(31:0)" />
            <blockpin signalname="zero" name="cero" />
            <blockpin signalname="O_ALU(31:0)" name="r(31:0)" />
            <blockpin signalname="Clk" name="clk" />
            <blockpin name="done" />
        </block>
        <block symbolname="ALU_out" name="XLXI_8">
            <blockpin signalname="Ct(19)" name="ce" />
            <blockpin signalname="Selec(31:0)" name="Q(31:0)" />
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="O_ALU(31:0)" name="D(31:0)" />
        </block>
        <block symbolname="IR" name="XLXI_12">
            <blockpin signalname="Ct(3)" name="ce" />
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="MemSal(31:0)" name="D(31:0)" />
            <blockpin signalname="IM(31:0)" name="Q(31:0)" />
        </block>
        <block symbolname="A" name="XLXI_62">
            <blockpin signalname="Ct(8)" name="ce" />
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="dwr(31:0)" name="D(31:0)" />
            <blockpin signalname="A2(31:0)" name="Q(31:0)" />
        </block>
        <block symbolname="ARCHIVO_DE_REGISTROS" name="XLXI_1">
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="Ct(8)" name="wr" />
            <blockpin signalname="XLXN_209(4:0)" name="addR1(4:0)" />
            <blockpin signalname="IM(20:16)" name="addR2(4:0)" />
            <blockpin signalname="XLXN_826(4:0)" name="addRd(4:0)" />
            <blockpin signalname="dwr(31:0)" name="dwr(31:0)" />
            <blockpin signalname="XLXN_210(31:0)" name="R1(31:0)" />
            <blockpin signalname="XLXN_2(31:0)" name="R2(31:0)" />
        </block>
        <block symbolname="DESPLAZAMIENTO" name="XLXI_45">
            <blockpin signalname="XLXN_559(31:0)" name="A(31:0)" />
            <blockpin signalname="XLXN_261(31:0)" name="B(31:0)" />
        </block>
        <block symbolname="PC" name="XLXI_43">
            <blockpin signalname="Ct(0)" name="ce" />
            <blockpin signalname="rst_PC" name="rst" />
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="XLXN_865(31:0)" name="D(31:0)" />
            <blockpin signalname="PC_leds(31:0)" name="Q(31:0)" />
            <blockpin signalname="leds(7:0)" name="Q_low(7:0)" />
        </block>
        <block symbolname="Receptor" name="XLXI_64">
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="Rst2" name="rst" />
            <blockpin signalname="XLXN_709" name="RD" />
            <blockpin signalname="rxd" name="RxD" />
            <blockpin signalname="XLXN_636" name="DD" />
            <blockpin name="FE" />
            <blockpin signalname="XLXN_873(7:0)" name="DRx(7:0)" />
        </block>
        <block symbolname="FSM_Dir" name="XLXI_67">
            <blockpin signalname="Clk" name="CLK" />
            <blockpin signalname="Rst2" name="Rst" />
            <blockpin signalname="XLXN_636" name="DD" />
            <blockpin signalname="XLXN_873(7:0)" name="I_Dato(7:0)" />
            <blockpin signalname="XLXN_797" name="SeleMux" />
            <blockpin signalname="XLXN_724" name="we" />
            <blockpin signalname="XLXN_709" name="RD" />
            <blockpin signalname="XLXN_807(31:0)" name="O_Dir(31:0)" />
            <blockpin signalname="XLXN_790(7:0)" name="O_Loc(7:0)" />
        </block>
        <block symbolname="MUX_2_1_32b" name="XLXI_53">
            <blockpin signalname="XLXN_798" name="sel" />
            <blockpin signalname="XLXN_680(31:0)" name="IN0(31:0)" />
            <blockpin signalname="XLXN_807(31:0)" name="IN1(31:0)" />
            <blockpin signalname="XLXN_795(31:0)" name="OUT1(31:0)" />
        </block>
        <block symbolname="FSM_Multi" name="XLXI_78">
            <blockpin signalname="Clk" name="CLK" />
            <blockpin signalname="rst_PC" name="Rst" />
            <blockpin signalname="XLXN_646" name="R_CIR" />
            <blockpin signalname="XLXN_646" name="R_ALU" />
            <blockpin signalname="zero" name="I_Cero" />
            <blockpin signalname="OPe(31:26)" name="I_PC(5:0)" />
            <blockpin signalname="OPe(5:0)" name="I_F(5:0)" />
            <blockpin signalname="XLXN_842" name="CtrlDir" />
            <blockpin signalname="Ct(19:0)" name="Ctrl(19:0)" />
            <blockpin signalname="CtrlSub(2:0)" name="CtrlSub(2:0)" />
            <blockpin signalname="XLXN_867(5:0)" name="CtrlMem(5:0)" />
        </block>
        <block symbolname="constant" name="XLXI_79">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_646" name="O" />
        </block>
        <block symbolname="MUX_2_1_32b" name="XLXI_80">
            <blockpin signalname="XLXN_842" name="sel" />
            <blockpin signalname="MemSal(31:0)" name="IN0(31:0)" />
            <blockpin signalname="IM(31:0)" name="IN1(31:0)" />
            <blockpin signalname="OPe(31:0)" name="OUT1(31:0)" />
        </block>
        <block symbolname="or2" name="XLXI_50">
            <blockpin signalname="XLXN_724" name="I0" />
            <blockpin signalname="Ct(2)" name="I1" />
            <blockpin signalname="weMem" name="O" />
        </block>
        <block symbolname="Mem" name="XLXI_93">
            <blockpin signalname="Clk" name="CLK" />
            <blockpin signalname="XLXN_795(31:0)" name="Din(31:0)" />
            <blockpin signalname="weMem" name="we" />
            <blockpin signalname="Mem_DIr(31:0)" name="addrwr(31:0)" />
            <blockpin signalname="addrrd(31:0)" name="addrrd(31:0)" />
            <blockpin signalname="MemSal(31:0)" name="Dout(31:0)" />
            <blockpin signalname="GPIO1" name="GPIO1" />
            <blockpin signalname="GPIO2" name="GPIO2" />
            <blockpin signalname="GPIO3" name="GPIO3" />
            <blockpin signalname="GPIO4" name="GPIO4" />
            <blockpin signalname="XLXN_867(5:0)" name="CtrlDat(5:0)" />
        </block>
        <block symbolname="MUX_2_1_32b" name="XLXI_94">
            <blockpin signalname="Ct(1)" name="sel" />
            <blockpin signalname="Selec(31:0)" name="IN0(31:0)" />
            <blockpin signalname="PC_leds(31:0)" name="IN1(31:0)" />
            <blockpin signalname="addrrd(31:0)" name="OUT1(31:0)" />
        </block>
        <block symbolname="MUX_2_1_32b" name="XLXI_96">
            <blockpin signalname="XLXN_798" name="sel" />
            <blockpin signalname="Selec(31:0)" name="IN0(31:0)" />
            <blockpin signalname="XLXN_806(31:0)" name="IN1(31:0)" />
            <blockpin signalname="Mem_DIr(31:0)" name="OUT1(31:0)" />
        </block>
        <block symbolname="Ext8to32" name="XLXI_97">
            <blockpin signalname="XLXN_790(7:0)" name="din(7:0)" />
            <blockpin signalname="XLXN_806(31:0)" name="dout(31:0)" />
        </block>
        <block symbolname="A" name="XLXI_98">
            <blockpin signalname="weMem" name="ce" />
            <blockpin signalname="Clk" name="clk" />
            <blockpin signalname="XLXN_795(31:0)" name="D(31:0)" />
            <blockpin signalname="Mem_Dat(31:0)" name="Q(31:0)" />
        </block>
        <block symbolname="inv" name="XLXI_99">
            <blockpin signalname="XLXN_797" name="I" />
            <blockpin signalname="XLXN_798" name="O" />
        </block>
        <block symbolname="DivisorReloj" name="XLXI_100">
            <blockpin signalname="Clk2" name="clk_in" />
            <blockpin signalname="Rst2" name="rst" />
            <blockpin signalname="Clk" name="clk_out" />
        </block>
        <block symbolname="Mux_dwr" name="XLXI_114">
            <blockpin signalname="Ct(5)" name="Sel1" />
            <blockpin signalname="CtrlSub(2)" name="Sel2" />
            <blockpin signalname="Selec(31:0)" name="IN0(31:0)" />
            <blockpin signalname="XLXN_813(31:0)" name="IN1(31:0)" />
            <blockpin signalname="PC_leds(31:0)" name="IN2(31:0)" />
            <blockpin signalname="dwr(31:0)" name="OUTM(31:0)" />
        </block>
        <block symbolname="MUX_2_1_32b" name="XLXI_115">
            <blockpin signalname="CtrlSub(0)" name="sel" />
            <blockpin signalname="XLXN_210(31:0)" name="IN0(31:0)" />
            <blockpin signalname="O_ALU(31:0)" name="IN1(31:0)" />
            <blockpin signalname="XLXN_865(31:0)" name="OUT1(31:0)" />
        </block>
        <block symbolname="Mux_addRd" name="XLXI_116">
            <blockpin signalname="Ct(7)" name="Sel1" />
            <blockpin signalname="IM(20:16)" name="IN0(4:0)" />
            <blockpin signalname="IM(15:11)" name="IN1(4:0)" />
            <blockpin signalname="CtrlSub(1)" name="Sel2" />
            <blockpin signalname="XLXN_826(4:0)" name="OUTM(4:0)" />
        </block>
        <block symbolname="constant" name="XLXI_69">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="ce_prin" name="O" />
        </block>
        <block symbolname="CONTROL_DISPLAY" name="XLXI_54">
            <blockpin signalname="ce_prin" name="ce_prin" />
            <blockpin signalname="AN(3:0)" name="AN(3:0)" />
            <blockpin signalname="seg(7:0)" name="seg(7:0)" />
            <blockpin signalname="Clk2" name="clk" />
            <blockpin signalname="XLXN_880(31:0)" name="din(31:0)" />
        </block>
        <block symbolname="MUX_2_1_32b" name="XLXI_119">
            <blockpin signalname="Selec2" name="sel" />
            <blockpin signalname="IM(31:0)" name="IN0(31:0)" />
            <blockpin signalname="XLXN_879(31:0)" name="IN1(31:0)" />
            <blockpin signalname="XLXN_880(31:0)" name="OUT1(31:0)" />
        </block>
        <block symbolname="MUX_2_1_32b" name="XLXI_91">
            <blockpin signalname="selec" name="sel" />
            <blockpin signalname="Mem_Dat(31:0)" name="IN0(31:0)" />
            <blockpin signalname="A2(31:0)" name="IN1(31:0)" />
            <blockpin signalname="XLXN_879(31:0)" name="OUT1(31:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="7609" height="5382">
        <attr value="CM" name="LengthUnitName" />
        <attr value="4" name="GridsPerUnit" />
        <branch name="XLXN_2(31:0)">
            <wire x2="5376" y1="2992" y2="2992" x1="4992" />
        </branch>
        <instance x="5376" y="3024" name="XLXI_3" orien="R0">
        </instance>
        <instance x="5376" y="2704" name="XLXI_2" orien="R0">
        </instance>
        <instance x="3888" y="2848" name="XLXI_4" orien="R0">
        </instance>
        <branch name="XLXN_13(31:0)">
            <wire x2="5984" y1="2544" y2="2544" x1="5760" />
        </branch>
        <instance x="5984" y="2576" name="XLXI_6" orien="R0">
        </instance>
        <instance x="6000" y="3440" name="XLXI_9" orien="R0">
        </instance>
        <bustap x2="3664" y1="2752" y2="2752" x1="3568" />
        <branch name="IM(25:21)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="3776" y="2752" type="branch" />
            <wire x2="3776" y1="2752" y2="2752" x1="3664" />
            <wire x2="3888" y1="2752" y2="2752" x1="3776" />
        </branch>
        <bustap x2="3664" y1="2864" y2="2864" x1="3568" />
        <instance x="4720" y="3440" name="XLXI_44" orien="R0">
        </instance>
        <bustap x2="3664" y1="3408" y2="3408" x1="3568" />
        <branch name="IM(15:0)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="4192" y="3408" type="branch" />
            <wire x2="4192" y1="3408" y2="3408" x1="3664" />
            <wire x2="4720" y1="3408" y2="3408" x1="4192" />
        </branch>
        <branch name="XLXN_210(31:0)">
            <wire x2="5248" y1="2192" y2="2192" x1="1328" />
            <wire x2="5248" y1="2192" y2="2672" x1="5248" />
            <wire x2="5376" y1="2672" y2="2672" x1="5248" />
            <wire x2="5248" y1="2672" y2="2672" x1="4992" />
        </branch>
        <instance x="6560" y="2512" name="XLXI_7" orien="R0">
        </instance>
        <instance x="7120" y="2576" name="XLXI_8" orien="R0">
        </instance>
        <instance x="3120" y="2112" name="XLXI_12" orien="R0">
        </instance>
        <branch name="XLXN_209(4:0)">
            <wire x2="4400" y1="2688" y2="2688" x1="4272" />
            <wire x2="4400" y1="2688" y2="2800" x1="4400" />
            <wire x2="4608" y1="2800" y2="2800" x1="4400" />
        </branch>
        <instance x="4608" y="3024" name="XLXI_1" orien="R0">
        </instance>
        <instance x="5376" y="3376" name="XLXI_45" orien="R0">
        </instance>
        <branch name="XLXN_261(31:0)">
            <wire x2="6000" y1="3344" y2="3344" x1="5760" />
        </branch>
        <branch name="XLXN_559(31:0)">
            <wire x2="5296" y1="3408" y2="3408" x1="5104" />
            <wire x2="6000" y1="3408" y2="3408" x1="5296" />
            <wire x2="5376" y1="3344" y2="3344" x1="5296" />
            <wire x2="5296" y1="3344" y2="3408" x1="5296" />
        </branch>
        <branch name="rxd">
            <wire x2="384" y1="3808" y2="3808" x1="80" />
        </branch>
        <instance x="256" y="2960" name="XLXI_43" orien="R0">
        </instance>
        <instance x="1104" y="3568" name="XLXI_67" orien="R0">
        </instance>
        <instance x="384" y="3840" name="XLXI_64" orien="R0">
        </instance>
        <iomarker fontsize="28" x="80" y="3808" name="rxd" orien="R180" />
        <branch name="XLXN_636">
            <wire x2="928" y1="3616" y2="3616" x1="768" />
            <wire x2="928" y1="3472" y2="3616" x1="928" />
            <wire x2="1104" y1="3472" y2="3472" x1="928" />
        </branch>
        <branch name="zero">
            <wire x2="4272" y1="816" y2="896" x1="4272" />
            <wire x2="6960" y1="816" y2="816" x1="4272" />
            <wire x2="6960" y1="816" y2="2544" x1="6960" />
            <wire x2="6960" y1="2544" y2="2544" x1="6944" />
        </branch>
        <branch name="Ct(3)">
            <wire x2="3088" y1="1856" y2="1952" x1="3088" />
            <wire x2="3120" y1="1952" y2="1952" x1="3088" />
        </branch>
        <bustap x2="688" y1="1760" y2="1856" x1="688" />
        <bustap x2="1712" y1="1760" y2="1856" x1="1712" />
        <bustap x2="3088" y1="1760" y2="1856" x1="3088" />
        <bustap x2="3648" y1="1760" y2="1856" x1="3648" />
        <bustap x2="3712" y1="1760" y2="1856" x1="3712" />
        <bustap x2="3776" y1="1760" y2="1856" x1="3776" />
        <bustap x2="3840" y1="1760" y2="1856" x1="3840" />
        <branch name="Ct(9)">
            <wire x2="5312" y1="1856" y2="2544" x1="5312" />
            <wire x2="5376" y1="2544" y2="2544" x1="5312" />
        </branch>
        <branch name="Ct(10)">
            <wire x2="5264" y1="1856" y2="2864" x1="5264" />
            <wire x2="5376" y1="2864" y2="2864" x1="5264" />
        </branch>
        <branch name="Ct(14:12)">
            <wire x2="5872" y1="1856" y2="3152" x1="5872" />
            <wire x2="6000" y1="3152" y2="3152" x1="5872" />
        </branch>
        <bustap x2="6400" y1="1760" y2="1856" x1="6400" />
        <bustap x2="5936" y1="1760" y2="1856" x1="5936" />
        <bustap x2="5872" y1="1760" y2="1856" x1="5872" />
        <bustap x2="5312" y1="1760" y2="1856" x1="5312" />
        <bustap x2="5264" y1="1760" y2="1856" x1="5264" />
        <bustap x2="4416" y1="1760" y2="1856" x1="4416" />
        <branch name="Ct(19)">
            <wire x2="7088" y1="1856" y2="2416" x1="7088" />
            <wire x2="7120" y1="2416" y2="2416" x1="7088" />
        </branch>
        <bustap x2="7088" y1="1760" y2="1856" x1="7088" />
        <branch name="Ct(8)">
            <wire x2="4416" y1="1856" y2="2736" x1="4416" />
            <wire x2="4544" y1="2736" y2="2736" x1="4416" />
            <wire x2="4608" y1="2736" y2="2736" x1="4544" />
            <wire x2="4544" y1="2736" y2="4416" x1="4544" />
            <wire x2="4624" y1="4416" y2="4416" x1="4544" />
        </branch>
        <branch name="Ct(6)">
            <wire x2="3840" y1="1856" y2="2688" x1="3840" />
            <wire x2="3888" y1="2688" y2="2688" x1="3840" />
        </branch>
        <branch name="Ct(7)">
            <wire x2="3776" y1="1856" y2="2992" x1="3776" />
            <wire x2="3920" y1="2992" y2="2992" x1="3776" />
        </branch>
        <branch name="Ct(4)">
            <wire x2="3024" y1="1872" y2="3808" x1="3024" />
            <wire x2="3248" y1="3808" y2="3808" x1="3024" />
            <wire x2="3648" y1="1872" y2="1872" x1="3024" />
            <wire x2="3648" y1="1856" y2="1872" x1="3648" />
        </branch>
        <branch name="Ct(2)">
            <wire x2="1712" y1="1856" y2="2736" x1="1712" />
            <wire x2="2096" y1="2736" y2="2736" x1="1712" />
        </branch>
        <bustap x2="272" y1="1760" y2="1856" x1="272" />
        <branch name="Ct(0)">
            <wire x2="192" y1="1856" y2="2800" x1="192" />
            <wire x2="256" y1="2800" y2="2800" x1="192" />
            <wire x2="272" y1="1856" y2="1856" x1="192" />
        </branch>
        <branch name="Ct(18:15)">
            <wire x2="6400" y1="1856" y2="2352" x1="6400" />
            <wire x2="6560" y1="2352" y2="2352" x1="6400" />
        </branch>
        <branch name="Ct(11)">
            <wire x2="5936" y1="1856" y2="2416" x1="5936" />
            <wire x2="5984" y1="2416" y2="2416" x1="5936" />
        </branch>
        <branch name="XLXN_709">
            <wire x2="384" y1="3744" y2="3952" x1="384" />
            <wire x2="1552" y1="3952" y2="3952" x1="384" />
            <wire x2="1552" y1="3728" y2="3728" x1="1488" />
            <wire x2="1552" y1="3728" y2="3952" x1="1552" />
        </branch>
        <branch name="XLXN_724">
            <wire x2="1680" y1="3664" y2="3664" x1="1488" />
            <wire x2="1680" y1="2800" y2="3664" x1="1680" />
            <wire x2="2096" y1="2800" y2="2800" x1="1680" />
        </branch>
        <instance x="2096" y="2864" name="XLXI_50" orien="R0" />
        <instance x="1808" y="3488" name="XLXI_53" orien="R0">
        </instance>
        <branch name="XLXN_680(31:0)">
            <wire x2="1808" y1="3456" y2="3456" x1="1712" />
            <wire x2="1712" y1="3456" y2="4240" x1="1712" />
            <wire x2="5856" y1="4240" y2="4240" x1="1712" />
            <wire x2="5856" y1="2864" y2="2864" x1="5760" />
            <wire x2="5856" y1="2864" y2="3216" x1="5856" />
            <wire x2="6000" y1="3216" y2="3216" x1="5856" />
            <wire x2="5856" y1="3216" y2="4240" x1="5856" />
        </branch>
        <branch name="Ct(19:0)">
            <wire x2="272" y1="1760" y2="1760" x1="256" />
            <wire x2="688" y1="1760" y2="1760" x1="272" />
            <wire x2="1712" y1="1760" y2="1760" x1="688" />
            <wire x2="3088" y1="1760" y2="1760" x1="1712" />
            <wire x2="3648" y1="1760" y2="1760" x1="3088" />
            <wire x2="3712" y1="1760" y2="1760" x1="3648" />
            <wire x2="3776" y1="1760" y2="1760" x1="3712" />
            <wire x2="3840" y1="1760" y2="1760" x1="3776" />
            <wire x2="4416" y1="1760" y2="1760" x1="3840" />
            <wire x2="4528" y1="1760" y2="1760" x1="4416" />
            <wire x2="5264" y1="1760" y2="1760" x1="4528" />
            <wire x2="5312" y1="1760" y2="1760" x1="5264" />
            <wire x2="5872" y1="1760" y2="1760" x1="5312" />
            <wire x2="5936" y1="1760" y2="1760" x1="5872" />
            <wire x2="6400" y1="1760" y2="1760" x1="5936" />
            <wire x2="7088" y1="1760" y2="1760" x1="6400" />
            <wire x2="7184" y1="1760" y2="1760" x1="7088" />
            <wire x2="4528" y1="1280" y2="1760" x1="4528" />
        </branch>
        <branch name="Ct(1)">
            <wire x2="688" y1="1856" y2="2832" x1="688" />
            <wire x2="832" y1="2832" y2="2832" x1="688" />
        </branch>
        <branch name="OP2(31:0)">
            <wire x2="6400" y1="3152" y2="3152" x1="6384" />
            <wire x2="6400" y1="2480" y2="3152" x1="6400" />
            <wire x2="6560" y1="2480" y2="2480" x1="6400" />
        </branch>
        <branch name="OP1(31:0)">
            <wire x2="6560" y1="2416" y2="2416" x1="6368" />
        </branch>
        <branch name="IM(20:16)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4136" y="2864" type="branch" />
            <wire x2="3664" y1="2816" y2="2864" x1="3664" />
            <wire x2="3664" y1="2864" y2="3056" x1="3664" />
            <wire x2="3920" y1="3056" y2="3056" x1="3664" />
            <wire x2="4608" y1="2864" y2="2864" x1="3664" />
            <wire x2="3888" y1="2816" y2="2816" x1="3664" />
        </branch>
        <instance x="2576" y="2592" name="XLXI_93" orien="R0">
        </instance>
        <instance x="1776" y="4208" name="XLXI_96" orien="R0">
        </instance>
        <branch name="XLXN_790(7:0)">
            <wire x2="1168" y1="4000" y2="4112" x1="1168" />
            <wire x2="1200" y1="4112" y2="4112" x1="1168" />
            <wire x2="1568" y1="4000" y2="4000" x1="1168" />
            <wire x2="1568" y1="3856" y2="3856" x1="1488" />
            <wire x2="1568" y1="3856" y2="4000" x1="1568" />
        </branch>
        <branch name="Mem_DIr(31:0)">
            <wire x2="2368" y1="4048" y2="4048" x1="2160" />
            <wire x2="2368" y1="2896" y2="4048" x1="2368" />
            <wire x2="2576" y1="2896" y2="2896" x1="2368" />
        </branch>
        <branch name="IM(31:0)">
            <wire x2="3168" y1="3472" y2="4896" x1="3168" />
            <wire x2="5904" y1="4896" y2="4896" x1="3168" />
            <wire x2="3568" y1="3472" y2="3472" x1="3168" />
            <wire x2="6000" y1="3472" y2="3472" x1="3568" />
            <wire x2="3568" y1="1952" y2="1952" x1="3504" />
            <wire x2="3568" y1="1952" y2="2752" x1="3568" />
            <wire x2="3568" y1="2752" y2="2864" x1="3568" />
            <wire x2="3568" y1="2864" y2="3120" x1="3568" />
            <wire x2="3568" y1="3120" y2="3344" x1="3568" />
            <wire x2="4800" y1="3344" y2="3344" x1="3568" />
            <wire x2="3568" y1="3344" y2="3408" x1="3568" />
            <wire x2="3568" y1="3408" y2="3472" x1="3568" />
            <wire x2="3600" y1="848" y2="848" x1="3568" />
            <wire x2="3568" y1="848" y2="1952" x1="3568" />
            <wire x2="6000" y1="3280" y2="3280" x1="4800" />
            <wire x2="4800" y1="3280" y2="3344" x1="4800" />
        </branch>
        <branch name="weMem">
            <wire x2="2400" y1="2768" y2="2768" x1="2352" />
            <wire x2="2544" y1="2768" y2="2768" x1="2400" />
            <wire x2="2400" y1="2768" y2="4704" x1="2400" />
            <wire x2="4624" y1="4704" y2="4704" x1="2400" />
            <wire x2="2576" y1="2688" y2="2688" x1="2544" />
            <wire x2="2544" y1="2688" y2="2768" x1="2544" />
        </branch>
        <branch name="XLXN_797">
            <wire x2="1584" y1="3600" y2="3600" x1="1488" />
            <wire x2="1584" y1="3584" y2="3600" x1="1584" />
        </branch>
        <branch name="XLXN_798">
            <wire x2="1584" y1="3328" y2="3360" x1="1584" />
            <wire x2="1728" y1="3328" y2="3328" x1="1584" />
            <wire x2="1728" y1="3328" y2="4048" x1="1728" />
            <wire x2="1776" y1="4048" y2="4048" x1="1728" />
            <wire x2="1808" y1="3328" y2="3328" x1="1728" />
        </branch>
        <branch name="Mem_Dat(31:0)">
            <wire x2="5328" y1="4704" y2="4704" x1="5008" />
        </branch>
        <branch name="rst_PC">
            <wire x2="160" y1="704" y2="2992" x1="160" />
            <wire x2="192" y1="2992" y2="2992" x1="160" />
            <wire x2="256" y1="2992" y2="2992" x1="192" />
            <wire x2="192" y1="2992" y2="3408" x1="192" />
            <wire x2="4464" y1="704" y2="704" x1="160" />
            <wire x2="4464" y1="704" y2="896" x1="4464" />
        </branch>
        <iomarker fontsize="28" x="192" y="3408" name="rst_PC" orien="R90" />
        <branch name="Rst2">
            <wire x2="368" y1="3680" y2="3680" x1="336" />
            <wire x2="384" y1="3680" y2="3680" x1="368" />
            <wire x2="368" y1="3680" y2="4592" x1="368" />
            <wire x2="496" y1="4592" y2="4592" x1="368" />
            <wire x2="368" y1="3408" y2="3680" x1="368" />
            <wire x2="1104" y1="3408" y2="3408" x1="368" />
        </branch>
        <instance x="496" y="4624" name="XLXI_100" orien="R0">
        </instance>
        <branch name="Clk">
            <wire x2="4528" y1="672" y2="672" x1="144" />
            <wire x2="4528" y1="672" y2="896" x1="4528" />
            <wire x2="144" y1="672" y2="2624" x1="144" />
            <wire x2="144" y1="2624" y2="2864" x1="144" />
            <wire x2="256" y1="2864" y2="2864" x1="144" />
            <wire x2="144" y1="2864" y2="3616" x1="144" />
            <wire x2="144" y1="3616" y2="3968" x1="144" />
            <wire x2="992" y1="3968" y2="3968" x1="144" />
            <wire x2="992" y1="3968" y2="4528" x1="992" />
            <wire x2="3088" y1="3968" y2="3968" x1="992" />
            <wire x2="3088" y1="3968" y2="4768" x1="3088" />
            <wire x2="4528" y1="4768" y2="4768" x1="3088" />
            <wire x2="4624" y1="4768" y2="4768" x1="4528" />
            <wire x2="336" y1="3616" y2="3616" x1="144" />
            <wire x2="384" y1="3616" y2="3616" x1="336" />
            <wire x2="2576" y1="2624" y2="2624" x1="144" />
            <wire x2="1104" y1="3344" y2="3344" x1="336" />
            <wire x2="336" y1="3344" y2="3616" x1="336" />
            <wire x2="992" y1="4528" y2="4528" x1="880" />
            <wire x2="3120" y1="2016" y2="2016" x1="3088" />
            <wire x2="3088" y1="2016" y2="3872" x1="3088" />
            <wire x2="3088" y1="3872" y2="3968" x1="3088" />
            <wire x2="3248" y1="3872" y2="3872" x1="3088" />
            <wire x2="4608" y1="2672" y2="2672" x1="4528" />
            <wire x2="4528" y1="2672" y2="3040" x1="4528" />
            <wire x2="4528" y1="3040" y2="3808" x1="4528" />
            <wire x2="4528" y1="3808" y2="4480" x1="4528" />
            <wire x2="4528" y1="4480" y2="4768" x1="4528" />
            <wire x2="4624" y1="4480" y2="4480" x1="4528" />
            <wire x2="4528" y1="3808" y2="4480" x1="4528" />
            <wire x2="5280" y1="3040" y2="3040" x1="4528" />
            <wire x2="7088" y1="3040" y2="3040" x1="5280" />
            <wire x2="5376" y1="2608" y2="2608" x1="5280" />
            <wire x2="5280" y1="2608" y2="2752" x1="5280" />
            <wire x2="5920" y1="2752" y2="2752" x1="5280" />
            <wire x2="5280" y1="2752" y2="2928" x1="5280" />
            <wire x2="5376" y1="2928" y2="2928" x1="5280" />
            <wire x2="5280" y1="2928" y2="3040" x1="5280" />
            <wire x2="6560" y1="2608" y2="2608" x1="5920" />
            <wire x2="5920" y1="2608" y2="2752" x1="5920" />
            <wire x2="7120" y1="2544" y2="2544" x1="7088" />
            <wire x2="7088" y1="2544" y2="3040" x1="7088" />
        </branch>
        <iomarker fontsize="28" x="336" y="3680" name="Rst2" orien="R180" />
        <branch name="XLXN_806(31:0)">
            <wire x2="1776" y1="4112" y2="4112" x1="1584" />
        </branch>
        <branch name="XLXN_807(31:0)">
            <wire x2="1696" y1="3792" y2="3792" x1="1488" />
            <wire x2="1696" y1="3392" y2="3792" x1="1696" />
            <wire x2="1808" y1="3392" y2="3392" x1="1696" />
        </branch>
        <branch name="A2(31:0)">
            <wire x2="5120" y1="4416" y2="4416" x1="5008" />
            <wire x2="5120" y1="4416" y2="4640" x1="5120" />
            <wire x2="5328" y1="4640" y2="4640" x1="5120" />
        </branch>
        <branch name="XLXN_813(31:0)">
            <wire x2="3920" y1="3808" y2="3808" x1="3632" />
        </branch>
        <bustap x2="3664" y1="3120" y2="3120" x1="3568" />
        <branch name="IM(15:11)">
            <wire x2="3920" y1="3120" y2="3120" x1="3664" />
        </branch>
        <instance x="4688" y="480" name="XLXI_79" orien="R180">
        </instance>
        <branch name="XLXN_646">
            <wire x2="4400" y1="528" y2="528" x1="4336" />
            <wire x2="4400" y1="528" y2="896" x1="4400" />
            <wire x2="4336" y1="528" y2="896" x1="4336" />
            <wire x2="4544" y1="448" y2="448" x1="4400" />
            <wire x2="4400" y1="448" y2="528" x1="4400" />
        </branch>
        <branch name="OPe(5:0)">
            <wire x2="4144" y1="640" y2="640" x1="4096" />
            <wire x2="4144" y1="640" y2="896" x1="4144" />
        </branch>
        <branch name="OPe(31:26)">
            <wire x2="4208" y1="592" y2="592" x1="4096" />
            <wire x2="4208" y1="592" y2="896" x1="4208" />
        </branch>
        <bustap x2="4096" y1="592" y2="592" x1="4000" />
        <bustap x2="4096" y1="640" y2="640" x1="4000" />
        <branch name="OPe(31:0)">
            <wire x2="4000" y1="640" y2="640" x1="3984" />
            <wire x2="3984" y1="640" y2="720" x1="3984" />
            <wire x2="4048" y1="720" y2="720" x1="3984" />
            <wire x2="4048" y1="720" y2="784" x1="4048" />
            <wire x2="4048" y1="784" y2="784" x1="3984" />
            <wire x2="4000" y1="592" y2="640" x1="4000" />
        </branch>
        <instance x="3600" y="944" name="XLXI_80" orien="R0">
        </instance>
        <instance x="4112" y="896" name="XLXI_78" orien="R90">
        </instance>
        <branch name="XLXN_842">
            <wire x2="3600" y1="784" y2="784" x1="3504" />
            <wire x2="3504" y1="784" y2="1360" x1="3504" />
            <wire x2="4080" y1="1360" y2="1360" x1="3504" />
            <wire x2="4080" y1="1280" y2="1360" x1="4080" />
        </branch>
        <branch name="CtrlSub(2:0)">
            <wire x2="1488" y1="1648" y2="1648" x1="1456" />
            <wire x2="3680" y1="1648" y2="1648" x1="1488" />
            <wire x2="3744" y1="1648" y2="1648" x1="3680" />
            <wire x2="4016" y1="1648" y2="1648" x1="3744" />
            <wire x2="4016" y1="1280" y2="1648" x1="4016" />
        </branch>
        <instance x="3248" y="3968" name="XLXI_11" orien="R0">
        </instance>
        <branch name="dwr(31:0)">
            <wire x2="4448" y1="3680" y2="3680" x1="4304" />
            <wire x2="4448" y1="3680" y2="4544" x1="4448" />
            <wire x2="4624" y1="4544" y2="4544" x1="4448" />
            <wire x2="4608" y1="2992" y2="2992" x1="4448" />
            <wire x2="4448" y1="2992" y2="3680" x1="4448" />
        </branch>
        <branch name="MemSal(31:0)">
            <wire x2="3008" y1="2784" y2="2784" x1="2960" />
            <wire x2="3008" y1="2784" y2="3936" x1="3008" />
            <wire x2="3248" y1="3936" y2="3936" x1="3008" />
            <wire x2="3600" y1="912" y2="912" x1="3008" />
            <wire x2="3008" y1="912" y2="2080" x1="3008" />
            <wire x2="3120" y1="2080" y2="2080" x1="3008" />
            <wire x2="3008" y1="2080" y2="2784" x1="3008" />
        </branch>
        <branch name="PC_leds(31:0)">
            <wire x2="656" y1="2800" y2="2800" x1="640" />
            <wire x2="656" y1="2800" y2="2896" x1="656" />
            <wire x2="832" y1="2896" y2="2896" x1="656" />
            <wire x2="656" y1="2400" y2="2800" x1="656" />
            <wire x2="3744" y1="2400" y2="2400" x1="656" />
            <wire x2="5888" y1="2400" y2="2400" x1="3744" />
            <wire x2="5888" y1="2400" y2="2480" x1="5888" />
            <wire x2="5984" y1="2480" y2="2480" x1="5888" />
            <wire x2="3744" y1="2400" y2="3936" x1="3744" />
            <wire x2="3920" y1="3936" y2="3936" x1="3744" />
        </branch>
        <branch name="addrrd(31:0)">
            <wire x2="2576" y1="2832" y2="2832" x1="1216" />
        </branch>
        <branch name="Ct(5)">
            <wire x2="3712" y1="1856" y2="3680" x1="3712" />
            <wire x2="3920" y1="3680" y2="3680" x1="3712" />
        </branch>
        <instance x="3920" y="3952" name="XLXI_114" orien="R0">
        </instance>
        <branch name="Selec(31:0)">
            <wire x2="832" y1="2960" y2="2960" x1="800" />
            <wire x2="800" y1="2960" y2="4256" x1="800" />
            <wire x2="1664" y1="4256" y2="4256" x1="800" />
            <wire x2="3840" y1="4256" y2="4256" x1="1664" />
            <wire x2="7584" y1="4256" y2="4256" x1="3840" />
            <wire x2="7584" y1="4256" y2="4416" x1="7584" />
            <wire x2="1776" y1="4176" y2="4176" x1="1664" />
            <wire x2="1664" y1="4176" y2="4256" x1="1664" />
            <wire x2="3920" y1="3872" y2="3872" x1="3840" />
            <wire x2="3840" y1="3872" y2="4256" x1="3840" />
            <wire x2="7584" y1="2416" y2="2416" x1="7504" />
            <wire x2="7584" y1="2416" y2="4256" x1="7584" />
        </branch>
        <bustap x2="3744" y1="1648" y2="1744" x1="3744" />
        <bustap x2="3680" y1="1648" y2="1744" x1="3680" />
        <branch name="CtrlSub(2)">
            <wire x2="3680" y1="1744" y2="3744" x1="3680" />
            <wire x2="3920" y1="3744" y2="3744" x1="3680" />
        </branch>
        <branch name="O_ALU(31:0)">
            <wire x2="7024" y1="2256" y2="2256" x1="1328" />
            <wire x2="7024" y1="2256" y2="2480" x1="7024" />
            <wire x2="7120" y1="2480" y2="2480" x1="7024" />
            <wire x2="7024" y1="2480" y2="2480" x1="6944" />
        </branch>
        <instance x="1328" y="2160" name="XLXI_115" orien="R180">
        </instance>
        <branch name="XLXN_865(31:0)">
            <wire x2="240" y1="2320" y2="2928" x1="240" />
            <wire x2="256" y1="2928" y2="2928" x1="240" />
            <wire x2="944" y1="2320" y2="2320" x1="240" />
        </branch>
        <bustap x2="1488" y1="1648" y2="1744" x1="1488" />
        <branch name="CtrlSub(0)">
            <wire x2="1488" y1="2320" y2="2320" x1="1328" />
            <wire x2="1488" y1="1744" y2="2320" x1="1488" />
        </branch>
        <instance x="3920" y="3280" name="XLXI_116" orien="R0">
        </instance>
        <branch name="XLXN_826(4:0)">
            <wire x2="4368" y1="2992" y2="2992" x1="4304" />
            <wire x2="4608" y1="2928" y2="2928" x1="4368" />
            <wire x2="4368" y1="2928" y2="2992" x1="4368" />
        </branch>
        <branch name="CtrlSub(1)">
            <wire x2="3744" y1="1744" y2="1920" x1="3744" />
            <wire x2="3808" y1="1920" y2="1920" x1="3744" />
            <wire x2="3808" y1="1920" y2="3184" x1="3808" />
            <wire x2="3920" y1="3184" y2="3184" x1="3808" />
        </branch>
        <branch name="XLXN_867(5:0)">
            <wire x2="3952" y1="1632" y2="1632" x1="2464" />
            <wire x2="2464" y1="1632" y2="2560" x1="2464" />
            <wire x2="2576" y1="2560" y2="2560" x1="2464" />
            <wire x2="3952" y1="1280" y2="1632" x1="3952" />
        </branch>
        <branch name="leds(7:0)">
            <wire x2="1280" y1="3056" y2="3056" x1="640" />
        </branch>
        <iomarker fontsize="28" x="1280" y="3056" name="leds(7:0)" orien="R0" />
        <branch name="XLXN_873(7:0)">
            <wire x2="944" y1="3808" y2="3808" x1="768" />
            <wire x2="944" y1="3536" y2="3808" x1="944" />
            <wire x2="1104" y1="3536" y2="3536" x1="944" />
        </branch>
        <branch name="ce_prin">
            <wire x2="6672" y1="4832" y2="4832" x1="6608" />
        </branch>
        <branch name="seg(7:0)">
            <wire x2="7232" y1="4896" y2="4896" x1="7056" />
        </branch>
        <branch name="AN(3:0)">
            <wire x2="7232" y1="4768" y2="4768" x1="7056" />
        </branch>
        <branch name="Clk2">
            <wire x2="304" y1="4528" y2="4528" x1="192" />
            <wire x2="496" y1="4528" y2="4528" x1="304" />
            <wire x2="304" y1="4528" y2="4992" x1="304" />
            <wire x2="6656" y1="4992" y2="4992" x1="304" />
            <wire x2="6672" y1="4896" y2="4896" x1="6656" />
            <wire x2="6656" y1="4896" y2="4992" x1="6656" />
        </branch>
        <instance x="5904" y="4928" name="XLXI_119" orien="R0">
        </instance>
        <branch name="XLXN_879(31:0)">
            <wire x2="5744" y1="4576" y2="4576" x1="5712" />
            <wire x2="5744" y1="4576" y2="4832" x1="5744" />
            <wire x2="5904" y1="4832" y2="4832" x1="5744" />
        </branch>
        <branch name="XLXN_880(31:0)">
            <wire x2="6672" y1="4768" y2="4768" x1="6288" />
        </branch>
        <branch name="Selec2">
            <wire x2="5904" y1="4768" y2="4768" x1="5872" />
        </branch>
        <iomarker fontsize="28" x="5872" y="4768" name="Selec2" orien="R180" />
        <branch name="GPIO1">
            <wire x2="2976" y1="3088" y2="3088" x1="2960" />
            <wire x2="3216" y1="3088" y2="3088" x1="2976" />
        </branch>
        <branch name="GPIO2">
            <wire x2="2976" y1="3152" y2="3152" x1="2960" />
            <wire x2="3216" y1="3152" y2="3152" x1="2976" />
        </branch>
        <branch name="GPIO3">
            <wire x2="2976" y1="3216" y2="3216" x1="2960" />
            <wire x2="3216" y1="3216" y2="3216" x1="2976" />
        </branch>
        <branch name="GPIO4">
            <wire x2="2976" y1="3280" y2="3280" x1="2960" />
            <wire x2="3216" y1="3280" y2="3280" x1="2976" />
        </branch>
        <iomarker fontsize="28" x="3216" y="3088" name="GPIO1" orien="R0" />
        <iomarker fontsize="28" x="3216" y="3152" name="GPIO2" orien="R0" />
        <iomarker fontsize="28" x="3216" y="3216" name="GPIO3" orien="R0" />
        <iomarker fontsize="28" x="3216" y="3280" name="GPIO4" orien="R0" />
        <instance x="5328" y="4736" name="XLXI_91" orien="R0">
        </instance>
        <branch name="selec">
            <wire x2="5328" y1="4576" y2="4576" x1="5248" />
        </branch>
        <iomarker fontsize="28" x="5248" y="4576" name="selec" orien="R180" />
        <instance x="6672" y="4928" name="XLXI_54" orien="R0">
        </instance>
        <instance x="6464" y="4800" name="XLXI_69" orien="R0">
        </instance>
        <iomarker fontsize="28" x="7232" y="4768" name="AN(3:0)" orien="R0" />
        <iomarker fontsize="28" x="7232" y="4896" name="seg(7:0)" orien="R0" />
        <instance x="4624" y="4576" name="XLXI_62" orien="R0">
        </instance>
        <instance x="4624" y="4864" name="XLXI_98" orien="R0">
        </instance>
        <branch name="XLXN_795(31:0)">
            <wire x2="2528" y1="3328" y2="3328" x1="2192" />
            <wire x2="2528" y1="3328" y2="4832" x1="2528" />
            <wire x2="4624" y1="4832" y2="4832" x1="2528" />
            <wire x2="2528" y1="2960" y2="3328" x1="2528" />
            <wire x2="2576" y1="2960" y2="2960" x1="2528" />
        </branch>
        <instance x="832" y="2992" name="XLXI_94" orien="R0">
        </instance>
        <instance x="1200" y="4144" name="XLXI_97" orien="R0">
        </instance>
        <instance x="1616" y="3584" name="XLXI_99" orien="R270" />
        <iomarker fontsize="28" x="192" y="4528" name="Clk2" orien="R180" />
    </sheet>
</drawing>