--------------------------------------------------------------------------------
-- Copyright (c) 1995-2013 Xilinx, Inc.  All rights reserved.
--------------------------------------------------------------------------------
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /    Vendor: Xilinx 
-- \   \   \/     Version : 14.7
--  \   \         Application : sch2hdl
--  /   /         Filename : MULTICICLO.vhf
-- /___/   /\     Timestamp : 04/27/2026 11:50:29
-- \   \  /  \ 
--  \___\/\___\ 
--
--Command: sch2hdl -sympath D:/Documentos/MEOSIA/Segundo/AC/Multiciclo/ipcore_dir -intstyle ise -family spartan6 -flat -suppress -vhdl D:/Documentos/MEOSIA/Segundo/AC/Multiciclo/MULTICICLO.vhf -w D:/Documentos/MEOSIA/Segundo/AC/Multiciclo/MULTICICLO.sch
--Design Name: MULTICICLO
--Device: spartan6
--Purpose:
--    This vhdl netlist is translated from an ECS schematic. It can be 
--    synthesized and simulated, but it should not be modified. 
--

library ieee;
use ieee.std_logic_1164.ALL;
use ieee.numeric_std.ALL;
library UNISIM;
use UNISIM.Vcomponents.ALL;

entity MULTICICLO is
   port ( Clk2   : in    std_logic; 
          Hab    : in    std_logic; 
          rst_PC : in    std_logic; 
          rxd    : in    std_logic; 
          s      : in    std_logic_vector (7 downto 0); 
          sele   : in    std_logic; 
          selec  : in    std_logic; 
          AN     : out   std_logic_vector (3 downto 0); 
          leds   : out   std_logic_vector (7 downto 0); 
          seg    : out   std_logic_vector (7 downto 0); 
          txd    : out   std_logic);
end MULTICICLO;

architecture BEHAVIORAL of MULTICICLO is
   attribute BOX_TYPE   : string ;
   signal ce_prin               : std_logic;
   signal Ct                    : std_logic_vector (19 downto 0);
   signal IM                    : std_logic_vector (31 downto 0);
   signal OPe                   : std_logic_vector (31 downto 0);
   signal OP1                   : std_logic_vector (31 downto 0);
   signal OP2                   : std_logic_vector (31 downto 0);
   signal O_ALU                 : std_logic_vector (31 downto 0);
   signal O_DIr                 : std_logic_vector (31 downto 0);
   signal O_Receptor            : std_logic_vector (7 downto 0);
   signal O_UART                : std_logic_vector (23 downto 0);
   signal PC_leds               : std_logic_vector (31 downto 0);
   signal Selec                 : std_logic_vector (31 downto 0);
   signal XLXN_2                : std_logic_vector (31 downto 0);
   signal XLXN_20               : std_logic_vector (31 downto 0);
   signal XLXN_101              : std_logic_vector (4 downto 0);
   signal XLXN_209              : std_logic_vector (4 downto 0);
   signal XLXN_210              : std_logic_vector (31 downto 0);
   signal XLXN_215              : std_logic_vector (31 downto 0);
   signal XLXN_261              : std_logic_vector (31 downto 0);
   signal XLXN_559              : std_logic_vector (31 downto 0);
   signal XLXN_636              : std_logic;
   signal XLXN_646              : std_logic;
   signal XLXN_651              : std_logic;
   signal XLXN_680              : std_logic_vector (31 downto 0);
   signal XLXN_695              : std_logic;
   signal XLXN_696              : std_logic;
   signal XLXN_709              : std_logic;
   signal XLXN_719              : std_logic_vector (7 downto 0);
   signal XLXN_724              : std_logic;
   signal XLXN_725              : std_logic;
   signal XLXN_734              : std_logic_vector (31 downto 0);
   signal XLXN_743              : std_logic_vector (7 downto 0);
   signal XLXN_760              : std_logic_vector (31 downto 0);
   signal XLXN_768              : std_logic_vector (31 downto 0);
   signal XLXN_770              : std_logic_vector (31 downto 0);
   signal XLXN_771              : std_logic_vector (31 downto 0);
   signal zero                  : std_logic;
   signal leds_DUMMY            : std_logic_vector (7 downto 0);
   signal XLXI_6_IN1_openSignal : std_logic_vector (31 downto 0);
   component ARCHIVO_DE_REGISTROS
      port ( clk   : in    std_logic; 
             wr    : in    std_logic; 
             addR1 : in    std_logic_vector (4 downto 0); 
             addR2 : in    std_logic_vector (4 downto 0); 
             addRd : in    std_logic_vector (4 downto 0); 
             dwr   : in    std_logic_vector (31 downto 0); 
             R1    : out   std_logic_vector (31 downto 0); 
             R2    : out   std_logic_vector (31 downto 0));
   end component;
   
   component A
      port ( ce  : in    std_logic; 
             clk : in    std_logic; 
             D   : in    std_logic_vector (31 downto 0); 
             Q   : out   std_logic_vector (31 downto 0));
   end component;
   
   component B
      port ( ce  : in    std_logic; 
             clk : in    std_logic; 
             D   : in    std_logic_vector (31 downto 0); 
             Q   : out   std_logic_vector (31 downto 0));
   end component;
   
   component MUX_2_1_5b
      port ( sel  : in    std_logic; 
             IN0  : in    std_logic_vector (4 downto 0); 
             IN1  : in    std_logic_vector (4 downto 0); 
             OUT1 : out   std_logic_vector (4 downto 0));
   end component;
   
   component MUX_2_1_32b
      port ( sel  : in    std_logic; 
             IN0  : in    std_logic_vector (31 downto 0); 
             IN1  : in    std_logic_vector (31 downto 0); 
             OUT1 : out   std_logic_vector (31 downto 0));
   end component;
   
   component ALU
      port ( ctr  : in    std_logic_vector (3 downto 0); 
             op1  : in    std_logic_vector (31 downto 0); 
             op2  : in    std_logic_vector (31 downto 0); 
             cero : out   std_logic; 
             r    : out   std_logic_vector (31 downto 0); 
             clk  : in    std_logic; 
             done : out   std_logic);
   end component;
   
   component ALU_out
      port ( ce  : in    std_logic; 
             Q   : out   std_logic_vector (31 downto 0); 
             clk : in    std_logic; 
             D   : in    std_logic_vector (31 downto 0));
   end component;
   
   component MUX_8_1_32bits
      port ( OUT1 : out   std_logic_vector (31 downto 0); 
             IN0  : in    std_logic_vector (31 downto 0); 
             IN2  : in    std_logic_vector (31 downto 0); 
             IN4  : in    std_logic_vector (31 downto 0); 
             IN5  : in    std_logic_vector (31 downto 0); 
             sel  : in    std_logic_vector (2 downto 0));
   end component;
   
   component MDR
      port ( ce  : in    std_logic; 
             clk : in    std_logic; 
             D   : in    std_logic_vector (31 downto 0); 
             Q   : out   std_logic_vector (31 downto 0));
   end component;
   
   component IR
      port ( ce  : in    std_logic; 
             clk : in    std_logic; 
             D   : in    std_logic_vector (31 downto 0); 
             Q   : out   std_logic_vector (31 downto 0));
   end component;
   
   component PC
      port ( ce  : in    std_logic; 
             rst : in    std_logic; 
             clk : in    std_logic; 
             D   : in    std_logic_vector (31 downto 0); 
             Q   : out   std_logic_vector (31 downto 0));
   end component;
   
   component EXTENSION_DE_SIGNO
      port ( A : in    std_logic_vector (15 downto 0); 
             B : out   std_logic_vector (31 downto 0));
   end component;
   
   component DESPLAZAMIENTO
      port ( A : in    std_logic_vector (31 downto 0); 
             B : out   std_logic_vector (31 downto 0));
   end component;
   
   component OR2
      port ( I0 : in    std_logic; 
             I1 : in    std_logic; 
             O  : out   std_logic);
   end component;
   attribute BOX_TYPE of OR2 : component is "BLACK_BOX";
   
   component CONTROL_DISPLAY
      port ( ce_prin : in    std_logic; 
             AN      : out   std_logic_vector (3 downto 0); 
             seg     : out   std_logic_vector (7 downto 0); 
             clk     : in    std_logic; 
             din     : in    std_logic_vector (31 downto 0));
   end component;
   
   component Receptor
      port ( clk : in    std_logic; 
             rst : in    std_logic; 
             RD  : in    std_logic; 
             RxD : in    std_logic; 
             DD  : out   std_logic; 
             FE  : out   std_logic; 
             DRx : out   std_logic_vector (7 downto 0));
   end component;
   
   component FSM_Dir
      port ( CLK     : in    std_logic; 
             Rst     : in    std_logic; 
             DD      : in    std_logic; 
             I_Dato  : in    std_logic_vector (7 downto 0); 
             SeleMux : out   std_logic; 
             we      : out   std_logic; 
             RD      : out   std_logic; 
             O_Dir   : out   std_logic_vector (31 downto 0); 
             O_Loc   : out   std_logic_vector (7 downto 0));
   end component;
   
   component MemCodigo
      port ( clk    : in    std_logic; 
             en     : in    std_logic; 
             wr     : in    std_logic; 
             addrrd : in    std_logic_vector (7 downto 0); 
             addrwr : in    std_logic_vector (7 downto 0); 
             din    : in    std_logic_vector (31 downto 0); 
             dout   : out   std_logic_vector (31 downto 0));
   end component;
   
   component MUX2a1_7b
      port ( SEL  : in    std_logic; 
             IN1  : in    std_logic_vector (7 downto 0); 
             IN2  : in    std_logic_vector (7 downto 0); 
             OUT1 : out   std_logic_vector (7 downto 0));
   end component;
   
   component FSM_Multi
      port ( CLK     : in    std_logic; 
             Rst     : in    std_logic; 
             R_CIR   : in    std_logic; 
             R_ALU   : in    std_logic; 
             I_Cero  : in    std_logic; 
             I_PC    : in    std_logic_vector (5 downto 0); 
             I_F     : in    std_logic_vector (5 downto 0); 
             Ctrl    : out   std_logic_vector (19 downto 0); 
             CtrlDir : out   std_logic);
   end component;
   
   component UART_TX
      port ( i_Clk       : in    std_logic; 
             i_TX_DV     : in    std_logic; 
             o_TX_Active : out   std_logic; 
             o_TX_Serial : out   std_logic; 
             o_TX_Done   : out   std_logic; 
             i_TX_Data   : in    std_logic_vector (23 downto 0));
   end component;
   
   component Extend_20to24
      port ( data_in  : in    std_logic_vector (19 downto 0); 
             data_out : out   std_logic_vector (23 downto 0));
   end component;
   
begin
   ce_prin <= '1';
   XLXN_646 <= '1';
   XLXN_695 <= '1';
   leds(7 downto 0) <= leds_DUMMY(7 downto 0);
   XLXI_1 : ARCHIVO_DE_REGISTROS
      port map (addRd(4 downto 0)=>XLXN_101(4 downto 0),
                addR1(4 downto 0)=>XLXN_209(4 downto 0),
                addR2(4 downto 0)=>IM(20 downto 16),
                clk=>Clk2,
                dwr(31 downto 0)=>XLXN_215(31 downto 0),
                wr=>Ct(8),
                R1(31 downto 0)=>XLXN_210(31 downto 0),
                R2(31 downto 0)=>XLXN_2(31 downto 0));
   
   XLXI_2 : A
      port map (ce=>Ct(9),
                clk=>Clk2,
                D(31 downto 0)=>XLXN_210(31 downto 0),
                Q=>open);
   
   XLXI_3 : B
      port map (ce=>Ct(10),
                clk=>Clk2,
                D(31 downto 0)=>XLXN_2(31 downto 0),
                Q(31 downto 0)=>XLXN_680(31 downto 0));
   
   XLXI_4 : MUX_2_1_5b
      port map (IN0(4 downto 0)=>IM(25 downto 21),
                IN1(4 downto 0)=>IM(20 downto 16),
                sel=>Ct(6),
                OUT1(4 downto 0)=>XLXN_209(4 downto 0));
   
   XLXI_5 : MUX_2_1_5b
      port map (IN0(4 downto 0)=>IM(15 downto 11),
                IN1(4 downto 0)=>IM(20 downto 16),
                sel=>Ct(7),
                OUT1(4 downto 0)=>XLXN_101(4 downto 0));
   
   XLXI_6 : MUX_2_1_32b
      port map (IN0(31 downto 0)=>PC_leds(31 downto 0),
                IN1(31 downto 0)=>XLXI_6_IN1_openSignal(31 downto 0),
                sel=>Ct(11),
                OUT1(31 downto 0)=>OP1(31 downto 0));
   
   XLXI_7 : ALU
      port map (clk=>Clk2,
                ctr(3 downto 0)=>Ct(18 downto 15),
                op1(31 downto 0)=>OP1(31 downto 0),
                op2(31 downto 0)=>OP2(31 downto 0),
                cero=>zero,
                done=>open,
                r(31 downto 0)=>O_ALU(31 downto 0));
   
   XLXI_8 : ALU_out
      port map (ce=>Ct(19),
                clk=>Clk2,
                D(31 downto 0)=>O_ALU(31 downto 0),
                Q(31 downto 0)=>Selec(31 downto 0));
   
   XLXI_9 : MUX_8_1_32bits
      port map (IN0(31 downto 0)=>XLXN_680(31 downto 0),
                IN2(31 downto 0)=>IM(31 downto 0),
                IN4(31 downto 0)=>XLXN_261(31 downto 0),
                IN5(31 downto 0)=>XLXN_559(31 downto 0),
                sel(2 downto 0)=>Ct(14 downto 12),
                OUT1(31 downto 0)=>OP2(31 downto 0));
   
   XLXI_10 : MUX_2_1_32b
      port map (IN0(31 downto 0)=>XLXN_20(31 downto 0),
                IN1(31 downto 0)=>Selec(31 downto 0),
                sel=>Ct(5),
                OUT1(31 downto 0)=>XLXN_215(31 downto 0));
   
   XLXI_11 : MDR
      port map (ce=>Ct(4),
                clk=>Clk2,
                D(31 downto 0)=>XLXN_760(31 downto 0),
                Q(31 downto 0)=>XLXN_20(31 downto 0));
   
   XLXI_12 : IR
      port map (ce=>Ct(3),
                clk=>Clk2,
                D(31 downto 0)=>XLXN_760(31 downto 0),
                Q(31 downto 0)=>IM(31 downto 0));
   
   XLXI_43 : PC
      port map (ce=>Ct(0),
                clk=>Clk2,
                D(31 downto 0)=>O_ALU(31 downto 0),
                rst=>rst_PC,
                Q(31 downto 0)=>PC_leds(31 downto 0));
   
   XLXI_44 : EXTENSION_DE_SIGNO
      port map (A(15 downto 0)=>IM(15 downto 0),
                B(31 downto 0)=>XLXN_559(31 downto 0));
   
   XLXI_45 : DESPLAZAMIENTO
      port map (A(31 downto 0)=>XLXN_559(31 downto 0),
                B(31 downto 0)=>XLXN_261(31 downto 0));
   
   XLXI_50 : OR2
      port map (I0=>XLXN_724,
                I1=>Ct(2),
                O=>XLXN_696);
   
   XLXI_53 : MUX_2_1_32b
      port map (IN0(31 downto 0)=>XLXN_680(31 downto 0),
                IN1(31 downto 0)=>O_DIr(31 downto 0),
                sel=>XLXN_725,
                OUT1(31 downto 0)=>XLXN_734(31 downto 0));
   
   XLXI_54 : CONTROL_DISPLAY
      port map (ce_prin=>ce_prin,
                clk=>Clk2,
                din(31 downto 0)=>XLXN_771(31 downto 0),
                AN(3 downto 0)=>AN(3 downto 0),
                seg(7 downto 0)=>seg(7 downto 0));
   
   XLXI_62 : A
      port map (ce=>Ct(8),
                clk=>Clk2,
                D(31 downto 0)=>XLXN_215(31 downto 0),
                Q(31 downto 0)=>XLXN_768(31 downto 0));
   
   XLXI_64 : Receptor
      port map (clk=>Clk2,
                RD=>XLXN_709,
                rst=>rst_PC,
                RxD=>rxd,
                DD=>XLXN_636,
                DRx(7 downto 0)=>O_Receptor(7 downto 0),
                FE=>open);
   
   XLXI_67 : FSM_Dir
      port map (CLK=>Clk2,
                DD=>XLXN_636,
                I_Dato(7 downto 0)=>O_Receptor(7 downto 0),
                Rst=>rst_PC,
                O_Dir(31 downto 0)=>O_DIr(31 downto 0),
                O_Loc(7 downto 0)=>XLXN_719(7 downto 0),
                RD=>XLXN_709,
                SeleMux=>XLXN_725,
                we=>XLXN_724);
   
   XLXI_76 : MemCodigo
      port map (addrrd(7 downto 0)=>leds_DUMMY(7 downto 0),
                addrwr(7 downto 0)=>XLXN_743(7 downto 0),
                clk=>Clk2,
                din(31 downto 0)=>XLXN_734(31 downto 0),
                en=>XLXN_695,
                wr=>XLXN_696,
                dout(31 downto 0)=>XLXN_760(31 downto 0));
   
   XLXI_77 : MUX2a1_7b
      port map (IN1(7 downto 0)=>XLXN_719(7 downto 0),
                IN2(7 downto 0)=>Selec(7 downto 0),
                SEL=>XLXN_725,
                OUT1(7 downto 0)=>XLXN_743(7 downto 0));
   
   XLXI_78 : FSM_Multi
      port map (CLK=>Clk2,
                I_Cero=>zero,
                I_F(5 downto 0)=>OPe(5 downto 0),
                I_PC(5 downto 0)=>OPe(31 downto 26),
                Rst=>rst_PC,
                R_ALU=>XLXN_646,
                R_CIR=>XLXN_646,
                Ctrl(19 downto 0)=>Ct(19 downto 0),
                CtrlDir=>XLXN_651);
   
   XLXI_80 : MUX_2_1_32b
      port map (IN0(31 downto 0)=>XLXN_760(31 downto 0),
                IN1(31 downto 0)=>IM(31 downto 0),
                sel=>XLXN_651,
                OUT1(31 downto 0)=>OPe(31 downto 0));
   
   XLXI_85 : MUX2a1_7b
      port map (IN1(7 downto 0)=>s(7 downto 0),
                IN2(7 downto 0)=>PC_leds(7 downto 0),
                SEL=>sele,
                OUT1(7 downto 0)=>leds_DUMMY(7 downto 0));
   
   XLXI_88 : UART_TX
      port map (i_Clk=>Clk2,
                i_TX_Data(23 downto 0)=>O_UART(23 downto 0),
                i_TX_DV=>Hab,
                o_TX_Active=>open,
                o_TX_Done=>open,
                o_TX_Serial=>txd);
   
   XLXI_89 : Extend_20to24
      port map (data_in(19 downto 0)=>Ct(19 downto 0),
                data_out(23 downto 0)=>O_UART(23 downto 0));
   
   XLXI_90 : MUX_2_1_32b
      port map (IN0(31 downto 0)=>IM(31 downto 0),
                IN1(31 downto 0)=>XLXN_768(31 downto 0),
                sel=>selec,
                OUT1(31 downto 0)=>XLXN_770(31 downto 0));
   
   XLXI_91 : MUX_2_1_32b
      port map (IN0(31 downto 0)=>OP2(31 downto 0),
                IN1(31 downto 0)=>OP1(31 downto 0),
                sel=>selec,
                OUT1(31 downto 0)=>XLXN_771(31 downto 0));
   
end BEHAVIORAL;


