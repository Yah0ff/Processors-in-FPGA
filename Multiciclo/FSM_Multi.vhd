-------------------------------------------------------------------------------
--
-- Title       : No Title
-- Design      : 
-- Author      : Yahoff
-- Company     : 1
--
-------------------------------------------------------------------------------
--
-- File        : C:/My_Designs/FSM_Multi/FSM_Multi/compile/FSM_Multi.vhd
-- Generated   : Tue May 19 01:03:14 2026
-- From        : C:/My_Designs/FSM_Multi/FSM_Multi/src/FSM_Multi.asf
-- By          : Active-HDL 12 FSM Code Generator ver. 6.0
--
-------------------------------------------------------------------------------
--
-- Description : 
--
-------------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;
use IEEE.std_logic_signed.all;

entity FSM_Multi is 
	port (
		CLK: in STD_LOGIC;
		Rst: in STD_LOGIC;
		I_PC: in STD_ULOGIC_VECTOR (5 downto 0);
		R_CIR: in STD_LOGIC;
		Ctrl: out STD_LOGIC_VECTOR (19 downto 0);
		R_ALU: in STD_LOGIC;
		I_F: in STD_ULOGIC_VECTOR (5 downto 0);
		I_Cero: in STD_LOGIC;
		CtrlDir: out STD_LOGIC;
		CtrlSub: out STD_LOGIC_VECTOR (2 downto 0);
		CtrlMem: out STD_LOGIC_VECTOR (5 downto 0)
);
end FSM_Multi;

architecture FSM_Multi of FSM_Multi is

-- diagram signals declarations
signal B_Cero: STD_LOGIC;
signal M_F: STD_ULOGIC_VECTOR (5 downto 0);
signal M_PC: STD_ULOGIC_VECTOR (5 downto 0);

-- BINARY ENCODED state machine: Sreg0
attribute ENUM_ENCODING: string;
type Sreg0_type is (
	S1, S2, S15_S139, S12_S141, S91_S107, S14_S136, S12_S20, S16_S144, S17_S145, S17_S142, S132_S137,
	S14_S146, S91_S147, S91_S148, S14_S53_S131, S16_S143, S16_S67, S16_S68, S16_S69, S16_S70, S114_S115,
	S114_S128, S12_S33, S15_S34, S15_S35, S15_S36, S14_S38, S14_S39_S42, S14_S39_S43, S14_S39_S44,
	S14_S39_S45, S14_S39_S46, S14_S39_S47, S14_S39_S48, S17_S72, S14_S39_S49, S17_S73, S14_S39_S50, S17_S74,
	S18_S76, S14_S53_S63, S14_S53_S64, S14_S52, S12_S130, S132_S133, S132_S134, S132_S135, S19_S140, S14_S138,
	S19_S78, S19_S79, S17_S149, S17_S150, S114_S129, S19_S82_S83, S19_S82_S84, S19_S82_S85, S19_S82_S86,
	S19_S82_S87, S16_S151, S16_S152
);
attribute ENUM_ENCODING of Sreg0_type: type is
	"000000 " &		-- S1
	"000001 " &		-- S2
	"000010 " &		-- S15_S139
	"000011 " &		-- S12_S141
	"000100 " &		-- S91_S107
	"000101 " &		-- S14_S136
	"000110 " &		-- S12_S20
	"000111 " &		-- S16_S144
	"001000 " &		-- S17_S145
	"001001 " &		-- S17_S142
	"001010 " &		-- S132_S137
	"001011 " &		-- S14_S146
	"001100 " &		-- S91_S147
	"001101 " &		-- S91_S148
	"001110 " &		-- S14_S53_S131
	"001111 " &		-- S16_S143
	"010000 " &		-- S16_S67
	"010001 " &		-- S16_S68
	"010010 " &		-- S16_S69
	"010011 " &		-- S16_S70
	"010100 " &		-- S114_S115
	"010101 " &		-- S114_S128
	"010110 " &		-- S12_S33
	"010111 " &		-- S15_S34
	"011000 " &		-- S15_S35
	"011001 " &		-- S15_S36
	"011010 " &		-- S14_S38
	"011011 " &		-- S14_S39_S42
	"011100 " &		-- S14_S39_S43
	"011101 " &		-- S14_S39_S44
	"011110 " &		-- S14_S39_S45
	"011111 " &		-- S14_S39_S46
	"100000 " &		-- S14_S39_S47
	"100001 " &		-- S14_S39_S48
	"100010 " &		-- S17_S72
	"100011 " &		-- S14_S39_S49
	"100100 " &		-- S17_S73
	"100101 " &		-- S14_S39_S50
	"100110 " &		-- S17_S74
	"100111 " &		-- S18_S76
	"101000 " &		-- S14_S53_S63
	"101001 " &		-- S14_S53_S64
	"101010 " &		-- S14_S52
	"101011 " &		-- S12_S130
	"101100 " &		-- S132_S133
	"101101 " &		-- S132_S134
	"101110 " &		-- S132_S135
	"101111 " &		-- S19_S140
	"110000 " &		-- S14_S138
	"110001 " &		-- S19_S78
	"110010 " &		-- S19_S79
	"110011 " &		-- S17_S149
	"110100 " &		-- S17_S150
	"110101 " &		-- S114_S129
	"110110 " &		-- S19_S82_S83
	"110111 " &		-- S19_S82_S84
	"111000 " &		-- S19_S82_S85
	"111001 " &		-- S19_S82_S86
	"111010 " &		-- S19_S82_S87
	"111011 " &		-- S16_S151
	"111100" ;		-- S16_S152

signal Sreg0, NextState_Sreg0: Sreg0_type;

-- Declarations of pre-registered internal signals
signal int_Ctrl, next_Ctrl: STD_LOGIC_VECTOR (19 downto 0);
signal int_CtrlDir, next_CtrlDir: STD_LOGIC;
signal int_CtrlSub, next_CtrlSub: STD_LOGIC_VECTOR (2 downto 0);
signal int_CtrlMem, next_CtrlMem: STD_LOGIC_VECTOR (5 downto 0);
signal next_M_PC: STD_ULOGIC_VECTOR (5 downto 0);
signal next_B_Cero: STD_LOGIC;
signal next_M_F: STD_ULOGIC_VECTOR (5 downto 0);

begin

-- FSM coverage pragmas
-- Aldec enum Machine_Sreg0 CURRENT=Sreg0
-- Aldec enum Machine_Sreg0 NEXT=NextState_Sreg0
-- Aldec enum Machine_Sreg0 INITIAL_STATE=S1
-- Aldec enum Machine_Sreg0 STATES=S114_S115,S114_S128,S114_S129,S12_S130,S12_S141,S12_S20,S12_S33,S132_S133
-- Aldec enum Machine_Sreg0 STATES=S132_S134,S132_S135,S132_S137,S14_S136,S14_S138,S14_S146,S14_S38
-- Aldec enum Machine_Sreg0 STATES=S14_S39_S42,S14_S39_S43,S14_S39_S44,S14_S39_S45,S14_S39_S46,S14_S39_S47
-- Aldec enum Machine_Sreg0 STATES=S14_S39_S48,S14_S39_S49,S14_S39_S50,S14_S52,S14_S53_S131,S14_S53_S63
-- Aldec enum Machine_Sreg0 STATES=S14_S53_S64,S15_S139,S15_S34,S15_S35,S15_S36,S16_S143,S16_S144,S16_S151
-- Aldec enum Machine_Sreg0 STATES=S16_S152,S16_S67,S16_S68,S16_S69,S16_S70,S17_S142,S17_S145,S17_S149
-- Aldec enum Machine_Sreg0 STATES=S17_S150,S17_S72,S17_S73,S17_S74,S18_S76,S19_S140,S19_S78,S19_S79
-- Aldec enum Machine_Sreg0 STATES=S19_S82_S83,S19_S82_S84,S19_S82_S85,S19_S82_S86,S19_S82_S87,S2,S91_S107
-- Aldec enum Machine_Sreg0 STATES=S91_S147,S91_S148
-- Aldec enum Machine_Sreg0 TRANS=S1->S1,S1->S2,S114_S115->S114_S129,S114_S129->S114_S128,S12_S130->S12_S33
-- Aldec enum Machine_Sreg0 TRANS=S12_S20->S12_S130,S12_S33->S12_S141,S132_S133->S132_S135
-- Aldec enum Machine_Sreg0 TRANS=S132_S134->S132_S137,S132_S135->S132_S134,S14_S138->S14_S136
-- Aldec enum Machine_Sreg0 TRANS=S14_S146->S14_S136,S14_S38->S14_S39_S42,S14_S38->S14_S39_S43
-- Aldec enum Machine_Sreg0 TRANS=S14_S38->S14_S39_S44,S14_S38->S14_S39_S45,S14_S38->S14_S39_S46
-- Aldec enum Machine_Sreg0 TRANS=S14_S38->S14_S39_S47,S14_S38->S14_S39_S48,S14_S38->S14_S39_S49
-- Aldec enum Machine_Sreg0 TRANS=S14_S38->S14_S39_S50,S14_S39_S42->S14_S138,S14_S39_S43->S14_S138
-- Aldec enum Machine_Sreg0 TRANS=S14_S39_S44->S14_S138,S14_S39_S45->S14_S138,S14_S39_S46->S14_S138
-- Aldec enum Machine_Sreg0 TRANS=S14_S39_S47->S14_S138,S14_S39_S48->S14_S138,S14_S39_S49->S14_S138
-- Aldec enum Machine_Sreg0 TRANS=S14_S39_S50->S14_S138,S14_S52->S14_S53_S131,S14_S52->S14_S53_S63
-- Aldec enum Machine_Sreg0 TRANS=S14_S52->S14_S53_S64,S14_S53_S131->S14_S138,S14_S53_S63->S14_S138
-- Aldec enum Machine_Sreg0 TRANS=S14_S53_S64->S14_S138,S15_S34->S15_S35,S15_S35->S15_S36,S15_S36->S15_S139
-- Aldec enum Machine_Sreg0 TRANS=S16_S144->S16_S143,S16_S151->S16_S69,S16_S152->S16_S69,S16_S67->S16_S151
-- Aldec enum Machine_Sreg0 TRANS=S16_S67->S16_S152,S16_S67->S16_S68,S16_S68->S16_S69,S16_S69->S16_S70
-- Aldec enum Machine_Sreg0 TRANS=S16_S70->S16_S144,S17_S145->S17_S142,S17_S149->S17_S145,S17_S150->S17_S145
-- Aldec enum Machine_Sreg0 TRANS=S17_S72->S17_S73,S17_S73->S17_S149,S17_S73->S17_S150,S17_S73->S17_S74
-- Aldec enum Machine_Sreg0 TRANS=S17_S74->S17_S145,S19_S78->S19_S79,S19_S79->S19_S82_S87
-- Aldec enum Machine_Sreg0 TRANS=S19_S82_S83->S19_S140,S19_S82_S84->S19_S140,S19_S82_S85->S19_S140
-- Aldec enum Machine_Sreg0 TRANS=S19_S82_S86->S19_S140,S19_S82_S87->S19_S82_S83,S19_S82_S87->S19_S82_S84
-- Aldec enum Machine_Sreg0 TRANS=S19_S82_S87->S19_S82_S85,S19_S82_S87->S19_S82_S86,S2->S114_S115,S2->S12_S20
-- Aldec enum Machine_Sreg0 TRANS=S2->S132_S133,S2->S14_S146,S2->S14_S38,S2->S14_S52,S2->S15_S34,S2->S16_S67
-- Aldec enum Machine_Sreg0 TRANS=S2->S17_S72,S2->S18_S76,S2->S19_S78,S2->S91_S107,S91_S107->S91_S147
-- Aldec enum Machine_Sreg0 TRANS=S91_S147->S91_S148

-- User statements

-- Diagram ACTION

----------------------------------------------------------------------
-- Machine: Sreg0
----------------------------------------------------------------------
------------------------------------
-- Next State Logic (combinatorial)
------------------------------------
Sreg0_NextState: process (Rst, I_PC, int_Ctrl, I_F, I_Cero, int_CtrlDir, int_CtrlSub, int_CtrlMem, B_Cero,
	M_F, M_PC, Sreg0)
begin
	NextState_Sreg0 <= Sreg0;
	-- Set default values for outputs and signals
	next_Ctrl <= int_Ctrl;
	next_CtrlDir <= int_CtrlDir;
	next_CtrlSub <= int_CtrlSub;
	next_CtrlMem <= int_CtrlMem;
	next_M_PC <= M_PC;
	next_B_Cero <= B_Cero;
	next_M_F <= M_F;
	case Sreg0 is
		when S1 =>
			next_Ctrl<=x"00000";
			next_M_PC<="000000";
			next_M_F<="000000";
			next_B_Cero<='0';
			next_CtrlDIr<='1';
			next_CtrlMem<="000000";
			case Rst is
				when '0' =>
					NextState_Sreg0 <= S2;
				when '1' =>
					NextState_Sreg0 <= S1;
				when others =>
					null;
			end case;
		when S2 =>
			next_Ctrl<= x"00008";
			next_CtrlSub<= "000";
			next_CtrlDir<='1';
			if I_PC="001101" then
				NextState_Sreg0 <= S12_S20;
			elsif (I_PC="000000") and (I_F="100000" OR I_F="100010" OR I_F="100100" OR I_F="100101" OR
				I_F="101010" OR I_F="100001") then
				NextState_Sreg0 <= S14_S38;
			elsif (I_PC="000000") and (I_F = "000000" OR I_F = "000010" OR I_F="000011") then
				NextState_Sreg0 <= S14_S52;
			elsif (I_PC="000000") and (I_F = "001000") then
				NextState_Sreg0 <= S14_S146;
			elsif I_PC="001111" then
				NextState_Sreg0 <= S15_S34;
			elsif I_PC="100011" OR I_PC="100001" OR I_PC="100000" then
				NextState_Sreg0 <= S16_S67;
			elsif I_PC="101011" OR I_PC="101001" OR I_PC="101000" then
				NextState_Sreg0 <= S17_S72;
			elsif I_PC="000010" then
				NextState_Sreg0 <= S18_S76;
			elsif I_PC="000100" OR I_PC="000101" then
				NextState_Sreg0 <= S19_S78;
			elsif I_PC="000011" then
				NextState_Sreg0 <= S91_S107;
			elsif I_PC="001000" then
				NextState_Sreg0 <= S114_S115;
			elsif I_PC="001001" then
				NextState_Sreg0 <= S132_S133;
			end if;
		when S15_S139 =>
			next_Ctrl<=x"00008";
			next_CtrlDir<='0';
			NextState_Sreg0 <= S2;
		when S12_S141 =>
			next_Ctrl<=x"00008";
			next_CtrlDir<='0';
			NextState_Sreg0 <= S2;
		when S91_S107 =>
			next_Ctrl<=x"01001";
			NextState_Sreg0 <= S91_S147;
		when S14_S136 =>
			next_Ctrl<=x"00008";
			NextState_Sreg0 <= S2;
		when S12_S20 =>
			next_Ctrl<=x"01201";
			NextState_Sreg0 <= S12_S130;
		when S16_S144 =>
			next_Ctrl<=x"00000";
			NextState_Sreg0 <= S16_S143;
		when S17_S145 =>
			next_Ctrl<=x"00000";
			NextState_Sreg0 <= S17_S142;
		when S17_S142 =>
			next_Ctrl<=x"00008";
			next_CtrlDir<='0';
			NextState_Sreg0 <= S2;
		when S132_S137 =>
			next_Ctrl<=x"00008";
			next_CtrlDir<='0';
			NextState_Sreg0 <= S2;
		when S14_S146 =>
			next_Ctrl<=x"00001";
			next_CtrlSub<="001";
			NextState_Sreg0 <= S14_S136;
		when S91_S147 =>
			next_Ctrl<=x"00100";
			next_CtrlSub<="110";
			NextState_Sreg0 <= S91_S148;
		when S91_S148 =>
			next_Ctrl<=x"43001";
			next_CtrlSub<="000";
			NextState_Sreg0 <= S2;
		when S14_S53_S131 =>
			next_Ctrl<=x"FB800";
			NextState_Sreg0 <= S14_S138;
		when S16_S143 =>
			next_Ctrl<=x"00008";
			next_CtrlDir<='0';
			NextState_Sreg0 <= S2;
		when S16_S67 =>
			next_Ctrl<=x"01201";
			next_CtrlMem<="001000";
			case I_PC is
				when "100001" =>
					NextState_Sreg0 <= S16_S68;
				when "100011" =>
					NextState_Sreg0 <= S16_S151;
				when "100000" =>
					NextState_Sreg0 <= S16_S152;
				when others =>
					null;
			end case;
		when S16_S68 =>
			next_Ctrl<=x"85800";
			next_CtrlMem<="010000";
			NextState_Sreg0 <= S16_S69;
		when S16_S69 =>
			next_Ctrl<=x"00012";
			NextState_Sreg0 <= S16_S70;
		when S16_S70 =>
			next_Ctrl<=x"00100";
			NextState_Sreg0 <= S16_S144;
		when S114_S115 =>
			next_Ctrl<=x"01201";
			NextState_Sreg0 <= S114_S129;
		when S114_S128 =>
			next_Ctrl<=x"00128";
			next_CtrlDir<='0';
			NextState_Sreg0 <= S2;
		when S12_S33 =>
			next_Ctrl<=x"00120";
			NextState_Sreg0 <= S12_S141;
		when S15_S34 =>
			next_Ctrl<=x"01201";
			NextState_Sreg0 <= S15_S35;
		when S15_S35 =>
			next_Ctrl<=x"A3200";
			NextState_Sreg0 <= S15_S36;
		when S15_S36 =>
			next_Ctrl<=x"00120";
			NextState_Sreg0 <= S15_S139;
		when S14_S38 =>
			next_Ctrl<=x"01601";
			case I_F is
				when "100000" =>
					NextState_Sreg0 <= S14_S39_S42;
				when "100010" =>
					NextState_Sreg0 <= S14_S39_S43;
				when "100100" =>
					NextState_Sreg0 <= S14_S39_S44;
				when "100101" =>
					NextState_Sreg0 <= S14_S39_S45;
				when "101010" =>
					NextState_Sreg0 <= S14_S39_S46;
				when "100001" =>
					NextState_Sreg0 <= S14_S39_S47;
				when "000000" =>
					NextState_Sreg0 <= S14_S39_S48;
				when "000010" =>
					NextState_Sreg0 <= S14_S39_S49;
				when "000011" =>
					NextState_Sreg0 <= S14_S39_S50;
				when others =>
					null;
			end case;
		when S14_S39_S42 =>
			next_Ctrl<=x"80800";
			NextState_Sreg0 <= S14_S138;
		when S14_S39_S43 =>
			next_Ctrl<=x"88800";
			NextState_Sreg0 <= S14_S138;
		when S14_S39_S44 =>
			next_Ctrl<=x"98800";
			NextState_Sreg0 <= S14_S138;
		when S14_S39_S45 =>
			next_Ctrl<=x"90800";
			NextState_Sreg0 <= S14_S138;
		when S14_S39_S46 =>
			next_Ctrl<=x"B0800";
			NextState_Sreg0 <= S14_S138;
		when S14_S39_S47 =>
			next_Ctrl<=x"54800";
			NextState_Sreg0 <= S14_S138;
		when S14_S39_S48 =>
			next_Ctrl<=x"B0800";
			NextState_Sreg0 <= S14_S138;
		when S17_S72 =>
			next_Ctrl<=x"01601";
			next_CtrlDir<='0';
			NextState_Sreg0 <= S17_S73;
		when S14_S39_S49 =>
			next_Ctrl<=x"B8800";
			NextState_Sreg0 <= S14_S138;
		when S17_S73 =>
			next_Ctrl<=x"85800";
			case I_PC is
				when "101011" =>
					NextState_Sreg0 <= S17_S149;
				when "101001" =>
					NextState_Sreg0 <= S17_S74;
				when "101000" =>
					NextState_Sreg0 <= S17_S150;
				when others =>
					null;
			end case;
		when S14_S39_S50 =>
			next_Ctrl<=x"F8800";
			NextState_Sreg0 <= S14_S138;
		when S17_S74 =>
			next_Ctrl<=x"00004";
			next_CtrlMem<="000010";
			NextState_Sreg0 <= S17_S145;
		when S18_S76 =>
			next_Ctrl<=x"43001";
			NextState_Sreg0 <= S2;
		when S14_S53_S63 =>
			next_Ctrl<=x"AB800";
			NextState_Sreg0 <= S14_S138;
		when S14_S53_S64 =>
			next_Ctrl<=x"BB800";
			NextState_Sreg0 <= S14_S138;
		when S14_S52 =>
			next_Ctrl<=x"01241";
			case I_F is
				when "000000" =>
					NextState_Sreg0 <= S14_S53_S63;
				when "000010" =>
					NextState_Sreg0 <= S14_S53_S64;
				when "000011" =>
					NextState_Sreg0 <= S14_S53_S131;
				when others =>
					null;
			end case;
		when S12_S130 =>
			next_Ctrl<=x"92800";
			NextState_Sreg0 <= S12_S33;
		when S132_S133 =>
			next_Ctrl<=x"01201";
			NextState_Sreg0 <= S132_S135;
		when S132_S134 =>
			next_Ctrl<=x"00120";
			NextState_Sreg0 <= S132_S137;
		when S132_S135 =>
			next_Ctrl<=x"85800";
			NextState_Sreg0 <= S132_S134;
		when S19_S140 =>
			next_Ctrl<=x"00008";
			next_CtrlDir<='0';
			NextState_Sreg0 <= S2;
		when S14_S138 =>
			next_Ctrl<=x"001A0";
			next_CtrlDir<='0';
			NextState_Sreg0 <= S14_S136;
		when S19_S78 =>
			next_Ctrl<=x"01601";
			next_CtrlDir<='0';
			NextState_Sreg0 <= S19_S79;
		when S19_S79 =>
			next_Ctrl<=x"08800";
			NextState_Sreg0 <= S19_S82_S87;
		when S17_S149 =>
			next_Ctrl<=x"00004";
			next_CtrlMem<="000001";
			NextState_Sreg0 <= S17_S145;
		when S17_S150 =>
			next_Ctrl<=x"00004";
			next_CtrlMem<="000100";
			NextState_Sreg0 <= S17_S145;
		when S114_S129 =>
			next_Ctrl<=x"82800";
			NextState_Sreg0 <= S114_S128;
		when S19_S82_S83 =>
			next_Ctrl<=x"04001";
			NextState_Sreg0 <= S19_S140;
		when S19_S82_S84 =>
			next_Ctrl<=x"04000";
			NextState_Sreg0 <= S19_S140;
		when S19_S82_S85 =>
			next_Ctrl<=x"04000";
			NextState_Sreg0 <= S19_S140;
		when S19_S82_S86 =>
			next_Ctrl<=x"04001";
			NextState_Sreg0 <= S19_S140;
		when S19_S82_S87 =>
			if I_Cero='1' AND I_PC="000100" then
				NextState_Sreg0 <= S19_S82_S83;
			elsif I_Cero='0' AND I_PC="000100" then
				NextState_Sreg0 <= S19_S82_S84;
			elsif I_Cero='1' AND I_PC="000101" then
				NextState_Sreg0 <= S19_S82_S85;
			elsif I_Cero='0' AND I_PC="000101" then
				NextState_Sreg0 <= S19_S82_S86;
			end if;
		when S16_S151 =>
			next_Ctrl<=x"85800";
			next_CtrlMem<="001000";
			NextState_Sreg0 <= S16_S69;
		when S16_S152 =>
			next_Ctrl<=x"85800";
			next_CtrlMem<="100000";
			NextState_Sreg0 <= S16_S69;
--vhdl_cover_off
		when others =>
			null;
--vhdl_cover_on
	end case;
end process;

------------------------------------
-- Current State Logic (sequential)
------------------------------------
Sreg0_CurrentState: process (CLK, Rst)
begin
	if Rst='1' then
		Sreg0 <= S1;
	elsif CLK'event and CLK = '1' then
		Sreg0 <= NextState_Sreg0;
	end if;
end process;

------------------------------------
-- Registered Outputs Logic
------------------------------------
Sreg0_RegOutput: process (CLK, Rst)
begin
	if Rst='1' then
		int_Ctrl <= x"00000";
		M_PC <= "000000";
		M_F <= "000000";
		B_Cero <= '0';
		int_CtrlDir <= '1';
		int_CtrlMem <= "000000";
		-- Ports, signals or variables without value assigned in reset state.
		-- int_CtrlSub
	elsif CLK'event and CLK = '1' then
		int_Ctrl <= next_Ctrl;
		int_CtrlDir <= next_CtrlDir;
		int_CtrlSub <= next_CtrlSub;
		int_CtrlMem <= next_CtrlMem;
		M_PC <= next_M_PC;
		B_Cero <= next_B_Cero;
		M_F <= next_M_F;
	end if;
end process;

-- Copy temporary signals to target ports
Ctrl <= int_Ctrl;
CtrlDir <= int_CtrlDir;
CtrlSub <= int_CtrlSub;
CtrlMem <= int_CtrlMem;

end FSM_Multi;
