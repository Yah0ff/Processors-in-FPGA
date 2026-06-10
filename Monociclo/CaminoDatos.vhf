--------------------------------------------------------------------------------
-- Copyright (c) 1995-2013 Xilinx, Inc.  All rights reserved.
--------------------------------------------------------------------------------
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /    Vendor: Xilinx 
-- \   \   \/     Version : 14.7
--  \   \         Application : sch2hdl
--  /   /         Filename : CaminoDatos.vhf
-- /___/   /\     Timestamp : 05/26/2026 00:49:59
-- \   \  /  \ 
--  \___\/\___\ 
--
--Command: sch2hdl -intstyle ise -family spartan6 -flat -suppress -vhdl D:/Documentos/MEOSIA/Segundo/AC/Monociclo/CaminoDatos.vhf -w D:/Documentos/MEOSIA/Segundo/AC/Monociclo/CaminoDatos.sch
--Design Name: CaminoDatos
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

entity CaminoDatos is
   port ( CLK   : in    std_logic; 
          rst   : in    std_logic; 
          rxd   : in    std_logic; 
          selec : in    std_logic; 
          AN    : out   std_logic_vector (3 downto 0); 
          Leds  : out   std_logic_vector (7 downto 0); 
          sas   : out   std_logic_vector (4 downto 0); 
          seg   : out   std_logic_vector (7 downto 0); 
          shamp : out   std_logic_vector (31 downto 0));
end CaminoDatos;

architecture BEHAVIORAL of CaminoDatos is
   signal A2                          : std_logic_vector (31 downto 0);
   signal CLK2                        : std_logic;
   signal Ctrl_OP1                    : std_logic;
   signal DIR_AR                      : std_logic_vector (4 downto 0);
   signal ext_signo                   : std_logic_vector (31 downto 0);
   signal IM                          : std_logic_vector (31 downto 0);
   signal PCo                         : std_logic_vector (31 downto 0);
   signal PC_INP                      : std_logic_vector (31 downto 0);
   signal salida_ALU                  : std_logic_vector (31 downto 0);
   signal XLXN_7                      : std_logic_vector (31 downto 0);
   signal XLXN_9                      : std_logic_vector (31 downto 0);
   signal XLXN_14                     : std_logic_vector (31 downto 0);
   signal XLXN_15                     : std_logic_vector (31 downto 0);
   signal XLXN_30                     : std_logic_vector (31 downto 0);
   signal XLXN_31                     : std_logic_vector (31 downto 0);
   signal XLXN_58                     : std_logic_vector (31 downto 0);
   signal XLXN_84                     : std_logic_vector (27 downto 0);
   signal XLXN_94                     : std_logic_vector (31 downto 0);
   signal XLXN_113                    : std_logic;
   signal XLXN_175                    : std_logic_vector (31 downto 0);
   signal XLXN_178                    : std_logic;
   signal XLXN_179                    : std_logic_vector (1 downto 0);
   signal XLXN_180                    : std_logic;
   signal XLXN_181                    : std_logic;
   signal XLXN_186                    : std_logic;
   signal XLXN_198                    : std_logic_vector (1 downto 0);
   signal XLXN_206                    : std_logic_vector (3 downto 0);
   signal XLXN_255                    : std_logic;
   signal XLXN_263                    : std_logic;
   signal XLXN_265                    : std_logic;
   signal XLXN_270                    : std_logic;
   signal XLXN_279                    : std_logic;
   signal XLXN_281                    : std_logic_vector (7 downto 0);
   signal XLXN_284                    : std_logic;
   signal XLXN_299                    : std_logic_vector (7 downto 0);
   signal XLXN_305                    : std_logic_vector (31 downto 0);
   signal XLXN_308                    : std_logic_vector (31 downto 0);
   signal XLXN_311                    : std_logic_vector (7 downto 0);
   signal XLXN_312                    : std_logic_vector (7 downto 0);
   signal XLXN_313                    : std_logic_vector (7 downto 0);
   signal XLXN_318                    : std_logic_vector (31 downto 0);
   signal XLXN_319                    : std_logic_vector (7 downto 0);
   signal XLXI_6_Entrada3_openSignal  : std_logic_vector (31 downto 0);
   signal XLXI_16_Entrada3_openSignal : std_logic_vector (31 downto 0);
   component UnidadControl
      port ( cero    : in    std_logic; 
             IM      : in    std_logic_vector (31 downto 26); 
             IM_S    : in    std_logic_vector (5 downto 0); 
             Sel_rd  : out   std_logic; 
             Ar_wr   : out   std_logic; 
             Op1     : out   std_logic; 
             Mem_wr  : out   std_logic; 
             AR_data : out   std_logic; 
             Op2     : out   std_logic_vector (1 downto 0); 
             PC_in   : out   std_logic_vector (1 downto 0); 
             ALU_ctr : out   std_logic_vector (3 downto 0));
   end component;
   
   component ArchivoReg
      port ( seleccion : in    std_logic; 
             clk       : in    std_logic; 
             AddrR1    : in    std_logic_vector (4 downto 0); 
             AddrR2    : in    std_logic_vector (4 downto 0); 
             AddrRd    : in    std_logic_vector (4 downto 0); 
             datoWr    : in    std_logic_vector (31 downto 0); 
             R1        : out   std_logic_vector (31 downto 0); 
             R2        : out   std_logic_vector (31 downto 0));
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
   
   component Sel_rd
      port ( Seleccion : in    std_logic; 
             Entrada0  : in    std_logic_vector (4 downto 0); 
             Entrada1  : in    std_logic_vector (4 downto 0); 
             Salida    : out   std_logic_vector (4 downto 0));
   end component;
   
   component Op1
      port ( Seleccion : in    std_logic; 
             Entrada0  : in    std_logic_vector (31 downto 0); 
             Entrada1  : in    std_logic_vector (4 downto 0); 
             Salida    : out   std_logic_vector (31 downto 0));
   end component;
   
   component Op2
      port ( Entrada0  : in    std_logic_vector (31 downto 0); 
             Entrada1  : in    std_logic_vector (15 downto 0); 
             Entrada2  : in    std_logic_vector (31 downto 0); 
             Entrada3  : in    std_logic_vector (31 downto 0); 
             Seleccion : in    std_logic_vector (1 downto 0); 
             Salida    : out   std_logic_vector (31 downto 0));
   end component;
   
   component ExtSigno
      port ( a : in    std_logic_vector (15 downto 0); 
             b : out   std_logic_vector (31 downto 0));
   end component;
   
   component ALU
      port ( clk  : in    std_logic; 
             ctr  : in    std_logic_vector (3 downto 0); 
             op1  : in    std_logic_vector (31 downto 0); 
             op2  : in    std_logic_vector (31 downto 0); 
             IM   : in    std_logic_vector (31 downto 0); 
             cero : out   std_logic; 
             done : out   std_logic; 
             saS  : out   std_logic_vector (4 downto 0); 
             R    : out   std_logic_vector (31 downto 0));
   end component;
   
   component MemDatos
      port ( clk       : in    std_logic; 
             addr      : in    std_logic_vector (9 downto 0); 
             dato      : in    std_logic_vector (31 downto 0); 
             dout      : out   std_logic_vector (31 downto 0); 
             seleccion : in    std_logic);
   end component;
   
   component AR_data
      port ( Seleccion : in    std_logic; 
             Entrada0  : in    std_logic_vector (31 downto 0); 
             Entrada1  : in    std_logic_vector (31 downto 0); 
             Salida    : out   std_logic_vector (31 downto 0));
   end component;
   
   component PC_in
      port ( Entrada0  : in    std_logic_vector (31 downto 0); 
             Entrada1  : in    std_logic_vector (31 downto 0); 
             Entrada2  : in    std_logic_vector (31 downto 0); 
             Entrada3  : in    std_logic_vector (31 downto 0); 
             Seleccion : in    std_logic_vector (1 downto 0); 
             Salida    : out   std_logic_vector (31 downto 0));
   end component;
   
   component SumadorPC
      port ( a : in    std_logic_vector (31 downto 0); 
             b : in    std_logic_vector (31 downto 0); 
             s : out   std_logic_vector (31 downto 0));
   end component;
   
   component DesplExtSign
      port ( Entrada : in    std_logic_vector (31 downto 0); 
             Salida  : out   std_logic_vector (31 downto 0));
   end component;
   
   component aux_J
      port ( PC_J1  : in    std_logic_vector (3 downto 0); 
             PC_J2  : in    std_logic_vector (27 downto 0); 
             salida : out   std_logic_vector (31 downto 0));
   end component;
   
   component DesplJ
      port ( Entrada : in    std_logic_vector (25 downto 0); 
             Salida  : out   std_logic_vector (27 downto 0));
   end component;
   
   component SumadorPC4
      port ( a      : in    std_logic_vector (31 downto 0); 
             Salida : out   std_logic_vector (31 downto 0));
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
             O_Loc   : out   std_logic_vector (7 downto 0); 
             O_Dir1  : out   std_logic_vector (7 downto 0); 
             O_Dir2  : out   std_logic_vector (7 downto 0); 
             O_Dir3  : out   std_logic_vector (7 downto 0); 
             O_Dir4  : out   std_logic_vector (7 downto 0); 
             O_Leds  : out   std_logic_vector (7 downto 0));
   end component;
   
   component PC
      port ( rst   : in    std_logic; 
             clk   : in    std_logic; 
             D     : in    std_logic_vector (31 downto 0); 
             Q     : out   std_logic_vector (31 downto 0); 
             ce    : in    std_logic; 
             Q_low : out   std_logic_vector (7 downto 0));
   end component;
   
   component ExtractorShamt
      port ( IM    : in    std_logic_vector (31 downto 0); 
             shamt : out   std_logic_vector (31 downto 0));
   end component;
   
   component DivisorReloj
      port ( clk_in  : in    std_logic; 
             rst     : in    std_logic; 
             clk_out : out   std_logic);
   end component;
   
   component CONTROL_DISPLAY
      port ( clk     : in    std_logic; 
             ce_prin : in    std_logic; 
             din     : in    std_logic_vector (31 downto 0); 
             AN      : out   std_logic_vector (3 downto 0); 
             seg     : out   std_logic_vector (7 downto 0));
   end component;
   
   component UnidorBytes
      port ( B1  : in    std_logic_vector (7 downto 0); 
             B2  : in    std_logic_vector (7 downto 0); 
             B3  : in    std_logic_vector (7 downto 0); 
             B4  : in    std_logic_vector (7 downto 0); 
             D32 : out   std_logic_vector (31 downto 0));
   end component;
   
   component MUX_2_1_32b
      port ( sel  : in    std_logic; 
             IN0  : in    std_logic_vector (31 downto 0); 
             IN1  : in    std_logic_vector (31 downto 0); 
             OUT1 : out   std_logic_vector (31 downto 0));
   end component;
   
   component A
      port ( ce  : in    std_logic; 
             clk : in    std_logic; 
             D   : in    std_logic_vector (31 downto 0); 
             Q   : out   std_logic_vector (31 downto 0));
   end component;
   
begin
   XLXN_263 <= '1';
   XLXN_265 <= '1';
   XLXN_270 <= '1';
   XLXI_1 : UnidadControl
      port map (cero=>XLXN_113,
                IM(31 downto 26)=>IM(31 downto 26),
                IM_S(5 downto 0)=>IM(5 downto 0),
                ALU_ctr(3 downto 0)=>XLXN_206(3 downto 0),
                AR_data=>XLXN_186,
                Ar_wr=>XLXN_181,
                Mem_wr=>XLXN_178,
                Op1=>Ctrl_OP1,
                Op2(1 downto 0)=>XLXN_179(1 downto 0),
                PC_in(1 downto 0)=>XLXN_198(1 downto 0),
                Sel_rd=>XLXN_180);
   
   XLXI_2 : ArchivoReg
      port map (AddrRd(4 downto 0)=>DIR_AR(4 downto 0),
                AddrR1(4 downto 0)=>IM(25 downto 21),
                AddrR2(4 downto 0)=>IM(20 downto 16),
                clk=>CLK2,
                datoWr(31 downto 0)=>XLXN_308(31 downto 0),
                seleccion=>XLXN_181,
                R1(31 downto 0)=>XLXN_7(31 downto 0),
                R2(31 downto 0)=>XLXN_9(31 downto 0));
   
   XLXI_3 : MemCodigo
      port map (addrrd(7 downto 0)=>PCo(7 downto 0),
                addrwr(7 downto 0)=>XLXN_299(7 downto 0),
                clk=>CLK2,
                din(31 downto 0)=>XLXN_318(31 downto 0),
                en=>XLXN_263,
                wr=>XLXN_279,
                dout(31 downto 0)=>IM(31 downto 0));
   
   XLXI_4 : Sel_rd
      port map (Entrada0(4 downto 0)=>IM(15 downto 11),
                Entrada1(4 downto 0)=>IM(20 downto 16),
                Seleccion=>XLXN_180,
                Salida(4 downto 0)=>DIR_AR(4 downto 0));
   
   XLXI_5 : Op1
      port map (Entrada0(31 downto 0)=>XLXN_7(31 downto 0),
                Entrada1(4 downto 0)=>IM(10 downto 6),
                Seleccion=>Ctrl_OP1,
                Salida(31 downto 0)=>XLXN_14(31 downto 0));
   
   XLXI_6 : Op2
      port map (Entrada0(31 downto 0)=>XLXN_9(31 downto 0),
                Entrada1(15 downto 0)=>IM(15 downto 0),
                Entrada2(31 downto 0)=>ext_signo(31 downto 0),
                Entrada3(31 downto 0)=>XLXI_6_Entrada3_openSignal(31 downto 0),
                Seleccion(1 downto 0)=>XLXN_179(1 downto 0),
                Salida(31 downto 0)=>XLXN_15(31 downto 0));
   
   XLXI_7 : ExtSigno
      port map (a(15 downto 0)=>IM(15 downto 0),
                b(31 downto 0)=>ext_signo(31 downto 0));
   
   XLXI_8 : ALU
      port map (clk=>CLK2,
                ctr(3 downto 0)=>XLXN_206(3 downto 0),
                IM(31 downto 0)=>IM(31 downto 0),
                op1(31 downto 0)=>XLXN_14(31 downto 0),
                op2(31 downto 0)=>XLXN_15(31 downto 0),
                cero=>XLXN_113,
                done=>open,
                R(31 downto 0)=>salida_ALU(31 downto 0),
                saS(4 downto 0)=>sas(4 downto 0));
   
   XLXI_9 : MemDatos
      port map (addr(9 downto 0)=>salida_ALU(9 downto 0),
                clk=>CLK2,
                dato(31 downto 0)=>XLXN_9(31 downto 0),
                seleccion=>XLXN_178,
                dout(31 downto 0)=>XLXN_94(31 downto 0));
   
   XLXI_10 : AR_data
      port map (Entrada0(31 downto 0)=>salida_ALU(31 downto 0),
                Entrada1(31 downto 0)=>XLXN_94(31 downto 0),
                Seleccion=>XLXN_186,
                Salida(31 downto 0)=>XLXN_308(31 downto 0));
   
   XLXI_16 : PC_in
      port map (Entrada0(31 downto 0)=>XLXN_58(31 downto 0),
                Entrada1(31 downto 0)=>XLXN_175(31 downto 0),
                Entrada2(31 downto 0)=>XLXN_30(31 downto 0),
                Entrada3(31 downto 0)=>XLXI_16_Entrada3_openSignal(31 downto 0),
                Seleccion(1 downto 0)=>XLXN_198(1 downto 0),
                Salida(31 downto 0)=>PC_INP(31 downto 0));
   
   XLXI_17 : SumadorPC
      port map (a(31 downto 0)=>XLXN_58(31 downto 0),
                b(31 downto 0)=>XLXN_31(31 downto 0),
                s(31 downto 0)=>XLXN_30(31 downto 0));
   
   XLXI_18 : DesplExtSign
      port map (Entrada(31 downto 0)=>ext_signo(31 downto 0),
                Salida(31 downto 0)=>XLXN_31(31 downto 0));
   
   XLXI_48 : aux_J
      port map (PC_J1(3 downto 0)=>PCo(31 downto 28),
                PC_J2(27 downto 0)=>XLXN_84(27 downto 0),
                salida(31 downto 0)=>XLXN_175(31 downto 0));
   
   XLXI_49 : DesplJ
      port map (Entrada(25 downto 0)=>IM(25 downto 0),
                Salida(27 downto 0)=>XLXN_84(27 downto 0));
   
   XLXI_51 : SumadorPC4
      port map (a(31 downto 0)=>PCo(31 downto 0),
                Salida(31 downto 0)=>XLXN_58(31 downto 0));
   
   XLXI_69 : Receptor
      port map (clk=>CLK2,
                RD=>XLXN_284,
                rst=>rst,
                RxD=>rxd,
                DD=>XLXN_255,
                DRx(7 downto 0)=>XLXN_281(7 downto 0),
                FE=>open);
   
   XLXI_70 : FSM_Dir
      port map (CLK=>CLK2,
                DD=>XLXN_255,
                I_Dato(7 downto 0)=>XLXN_281(7 downto 0),
                Rst=>rst,
                O_Dir=>open,
                O_Dir1(7 downto 0)=>XLXN_311(7 downto 0),
                O_Dir2(7 downto 0)=>XLXN_312(7 downto 0),
                O_Dir3(7 downto 0)=>XLXN_313(7 downto 0),
                O_Dir4(7 downto 0)=>XLXN_319(7 downto 0),
                O_Leds=>open,
                O_Loc(7 downto 0)=>XLXN_299(7 downto 0),
                RD=>XLXN_284,
                SeleMux=>open,
                we=>XLXN_279);
   
   XLXI_73 : PC
      port map (ce=>XLXN_265,
                clk=>CLK2,
                D(31 downto 0)=>PC_INP(31 downto 0),
                rst=>rst,
                Q(31 downto 0)=>PCo(31 downto 0),
                Q_low(7 downto 0)=>Leds(7 downto 0));
   
   XLXI_75 : ExtractorShamt
      port map (IM(31 downto 0)=>IM(31 downto 0),
                shamt(31 downto 0)=>shamp(31 downto 0));
   
   XLXI_76 : DivisorReloj
      port map (clk_in=>CLK,
                rst=>rst,
                clk_out=>CLK2);
   
   XLXI_77 : CONTROL_DISPLAY
      port map (ce_prin=>XLXN_270,
                clk=>CLK,
                din(31 downto 0)=>XLXN_305(31 downto 0),
                AN(3 downto 0)=>AN(3 downto 0),
                seg(7 downto 0)=>seg(7 downto 0));
   
   XLXI_79 : UnidorBytes
      port map (B1(7 downto 0)=>XLXN_319(7 downto 0),
                B2(7 downto 0)=>XLXN_313(7 downto 0),
                B3(7 downto 0)=>XLXN_312(7 downto 0),
                B4(7 downto 0)=>XLXN_311(7 downto 0),
                D32(31 downto 0)=>XLXN_318(31 downto 0));
   
   XLXI_80 : MUX_2_1_32b
      port map (IN0(31 downto 0)=>IM(31 downto 0),
                IN1(31 downto 0)=>A2(31 downto 0),
                sel=>selec,
                OUT1(31 downto 0)=>XLXN_305(31 downto 0));
   
   XLXI_83 : A
      port map (ce=>XLXN_181,
                clk=>CLK2,
                D(31 downto 0)=>XLXN_308(31 downto 0),
                Q(31 downto 0)=>A2(31 downto 0));
   
end BEHAVIORAL;


