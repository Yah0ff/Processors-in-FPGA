

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;
use IEEE.std_logic_signed.all;

entity FSM_Dir is 
	port (
		CLK: in STD_LOGIC;
		Rst: in STD_LOGIC;
		I_Dato: in STD_LOGIC_VECTOR (7 downto 0);
		DD: in STD_LOGIC;
		SeleMux: out STD_LOGIC;
		O_Dir: out STD_LOGIC_VECTOR (31 downto 0);
		we: out STD_LOGIC;
		RD: out STD_LOGIC;
		O_Loc: out STD_LOGIC_VECTOR (7 downto 0);
		O_Dir1: out STD_LOGIC_VECTOR (7 downto 0);
		O_Dir2: out STD_LOGIC_VECTOR (7 downto 0);
		O_Dir3: out STD_LOGIC_VECTOR (7 downto 0);
		O_Dir4: out STD_LOGIC_VECTOR (7 downto 0);
		O_Leds: out STD_LOGIC_VECTOR (7 downto 0)
);
end FSM_Dir;

architecture FSM_Dir of FSM_Dir is

signal delay_counter_Sreg0: INTEGER range 0 to 10;
signal M_Dir1: STD_LOGIC_VECTOR (7 downto 0);
signal M_Dir2: STD_LOGIC_VECTOR (7 downto 0);
signal M_Dir3: STD_LOGIC_VECTOR (7 downto 0);
signal M_Dir4: STD_LOGIC_VECTOR (7 downto 0);
signal M_Dir5: STD_LOGIC_VECTOR (31 downto 0);
signal M_Loc1: STD_LOGIC_VECTOR (7 downto 0);
signal M_Loc2: STD_LOGIC_VECTOR (7 downto 0);
signal M_Loc: STD_LOGIC_VECTOR (7 downto 0);

attribute ENUM_ENCODING: string;
type Sreg0_type is (
	S1, S2, S3, S4, S5, S6, S7, S8, S13, S9, S14, S15, S10, S16, S11, S17, D1_DS1, S18, D2_DS2
);
attribute ENUM_ENCODING of Sreg0_type: type is
	"00000 " &		-- S1
	"00001 " &		-- S2
	"00010 " &		-- S3
	"00011 " &		-- S4
	"00100 " &		-- S5
	"00101 " &		-- S6
	"00110 " &		-- S7
	"00111 " &		-- S8
	"01000 " &		-- S13
	"01001 " &		-- S9
	"01010 " &		-- S14
	"01011 " &		-- S15
	"01100 " &		-- S10
	"01101 " &		-- S16
	"01110 " &		-- S11
	"01111 " &		-- S17
	"10000 " &		-- D1_DS1
	"10001 " &		-- S18
	"10010" ;		-- D2_DS2

signal Sreg0, NextState_Sreg0: Sreg0_type;

-- Declarations of pre-registered internal signals
signal int_SeleMux, next_SeleMux: STD_LOGIC;
signal int_O_Dir, next_O_Dir: STD_LOGIC_VECTOR (31 downto 0);
signal int_we, next_we: STD_LOGIC;
signal int_O_Loc, next_O_Loc: STD_LOGIC_VECTOR (7 downto 0);
signal int_O_Dir1, next_O_Dir1: STD_LOGIC_VECTOR (7 downto 0);
signal int_O_Dir2, next_O_Dir2: STD_LOGIC_VECTOR (7 downto 0);
signal int_O_Dir3, next_O_Dir3: STD_LOGIC_VECTOR (7 downto 0);
signal int_O_Dir4, next_O_Dir4: STD_LOGIC_VECTOR (7 downto 0);
signal int_O_Leds, next_O_Leds: STD_LOGIC_VECTOR (7 downto 0);
signal next_delay_counter_Sreg0: INTEGER range 0 to 10;

begin

Sreg0_NextState: process (Rst, I_Dato, DD, int_SeleMux, int_O_Dir, int_we, int_O_Loc, int_O_Dir1, int_O_Dir2,
	int_O_Dir3, int_O_Dir4, int_O_Leds, delay_counter_Sreg0, M_Dir1, M_Dir2, M_Dir3, M_Dir4, M_Dir5, M_Loc1,
	Sreg0)
begin
	NextState_Sreg0 <= Sreg0;
	-- Set default values for outputs and signals
	next_SeleMux <= int_SeleMux;
	next_O_Dir <= int_O_Dir;
	next_we <= int_we;
	next_O_Loc <= int_O_Loc;
	next_O_Dir1 <= int_O_Dir1;
	next_O_Dir2 <= int_O_Dir2;
	next_O_Dir3 <= int_O_Dir3;
	next_O_Dir4 <= int_O_Dir4;
	next_O_Leds <= int_O_Leds;
	next_delay_counter_Sreg0 <= delay_counter_Sreg0;
	case Sreg0 is
		when S1 =>
			case Rst is
				when '0' =>
					NextState_Sreg0 <= S13;
				when '1' =>
					NextState_Sreg0 <= S1;
				when others =>
					null;
			end case;
		when S2 =>
			RD<='0';
			case DD is
				when '0' =>
					NextState_Sreg0 <= S2;
				when '1' =>
					NextState_Sreg0 <= S3;
				when others =>
					null;
			end case;
		when S3 =>
			next_O_Dir1<=I_Dato;
			RD<='1';
			next_O_Leds<="10100000";
			NextState_Sreg0 <= S4;
		when S4 =>
			RD<='0';
			case DD is
				when '1' =>
					NextState_Sreg0 <= S5;
				when '0' =>
					NextState_Sreg0 <= S4;
				when others =>
					null;
			end case;
		when S5 =>
			next_O_Dir2<=I_Dato;
			RD<='1';
			next_O_Leds<="10110000";
			NextState_Sreg0 <= S6;
		when S6 =>
			RD<='0';
			case DD is
				when '0' =>
					NextState_Sreg0 <= S6;
				when '1' =>
					NextState_Sreg0 <= S7;
				when others =>
					null;
			end case;
		when S7 =>
			next_O_Dir3<=I_Dato;
			RD<='1';
			next_O_Leds<="10111000";
			NextState_Sreg0 <= S8;
		when S8 =>
			RD<='0';
			case DD is
				when '0' =>
					NextState_Sreg0 <= S8;
				when '1' =>
					NextState_Sreg0 <= S9;
				when others =>
					null;
			end case;
		when S13 =>
			next_SeleMux<='0';
			next_we<='0';
			next_O_Leds<="10000001";
			case DD is
				when '0' =>
					NextState_Sreg0 <= S13;
				when '1' =>
					NextState_Sreg0 <= S14;
				when others =>
					null;
			end case;
		when S9 =>
			next_O_Dir4<=I_Dato;
			RD<='1';
			NextState_Sreg0 <= S10;
		when S14 =>
			RD<='1';
			M_Loc<=I_Dato;
			NextState_Sreg0 <= S15;
		when S15 =>
			RD<='0';
			case DD is
				when '0' =>
					NextState_Sreg0 <= S15;
				when '1' =>
					NextState_Sreg0 <= S16;
				when others =>
					null;
			end case;
		when S10 =>
			M_Dir5<=M_Dir1 & M_Dir2 & M_Dir3 & M_Dir4;
			M_Loc2<= M_Loc1;
			RD<='0';
			NextState_Sreg0 <= S11;
		when S16 =>
			M_Loc1<=I_Dato;
			RD<='1';
			NextState_Sreg0 <= S17;
		when S11 =>
			next_SeleMux<='0';
			next_O_Dir<=M_Dir5;
			NextState_Sreg0 <= D1_DS1;
			next_delay_counter_Sreg0 <= 10 - 1;
		when S17 =>
			next_O_Loc<=M_Loc1;
			NextState_Sreg0 <= S2;
		when D1_DS1 =>
			case delay_counter_Sreg0 is
				when 0 =>
					NextState_Sreg0 <= S18;
				when others =>
					NextState_Sreg0 <= D1_DS1;
					if delay_counter_Sreg0 /= 0 then
						next_delay_counter_Sreg0 <= delay_counter_Sreg0 - 1;
					end if;
			end case;
		when S18 =>
			next_we<='1';
			next_SeleMux<='1';
			NextState_Sreg0 <= D2_DS2;
			next_delay_counter_Sreg0 <= 10 - 1;
		when D2_DS2 =>
			case delay_counter_Sreg0 is
				when 0 =>
					NextState_Sreg0 <= S13;
				when others =>
					NextState_Sreg0 <= D2_DS2;
					if delay_counter_Sreg0 /= 0 then
						next_delay_counter_Sreg0 <= delay_counter_Sreg0 - 1;
					end if;
			end case;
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
		-- Ports, signals or variables without value assigned in reset state.
		-- int_SeleMux, int_O_Dir, int_we, int_O_Loc, int_O_Dir1, int_O_Dir2, int_O_Dir3, int_O_Dir4,
		-- int_O_Leds
	elsif CLK'event and CLK = '1' then
		int_SeleMux <= next_SeleMux;
		int_O_Dir <= next_O_Dir;
		int_we <= next_we;
		int_O_Loc <= next_O_Loc;
		int_O_Dir1 <= next_O_Dir1;
		int_O_Dir2 <= next_O_Dir2;
		int_O_Dir3 <= next_O_Dir3;
		int_O_Dir4 <= next_O_Dir4;
		int_O_Leds <= next_O_Leds;
		delay_counter_Sreg0 <= next_delay_counter_Sreg0;
	end if;
end process;

-- Copy temporary signals to target ports
SeleMux <= int_SeleMux;
O_Dir <= int_O_Dir;
we <= int_we;
O_Loc <= int_O_Loc;
O_Dir1 <= int_O_Dir1;
O_Dir2 <= int_O_Dir2;
O_Dir3 <= int_O_Dir3;
O_Dir4 <= int_O_Dir4;
O_Leds <= int_O_Leds;

end FSM_Dir;
