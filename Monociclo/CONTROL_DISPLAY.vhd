library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_unsigned.ALL;

-----------------------------------------------------------------------------------

entity CONTROL_DISPLAY is
	Port ( clk : in  STD_LOGIC;
           ce_prin : in  STD_LOGIC;
			  AN : out  STD_LOGIC_VECTOR (3 downto 0);
			  din : in  STD_LOGIC_VECTOR (31 downto 0);
			  --din : in  STD_LOGIC_VECTOR (7 downto 0);
           seg : out  STD_LOGIC_VECTOR (7 downto 0));
end CONTROL_DISPLAY;

-----------------------------------------------------------------------------------

architecture Behavioral of CONTROL_DISPLAY is

signal D0 : std_logic_vector(7 downto 0);
signal D1 : std_logic_vector(7 downto 0);
signal D2 : std_logic_vector(7 downto 0);
signal D3 : std_logic_vector(7 downto 0);

signal rst : STD_LOGIC;
signal ce : STD_LOGIC;
signal tseg : std_logic_vector(7 downto 0);
--signal qs : std_logic_vector(1 downto 0);
signal qs : integer range 0 to 3;
signal cce : integer range 0 to 50000;

-----------------------------------------------------------------------------------

begin

	D0 <= din(7 downto 0);
	D1 <= din(15 downto 8);
	D2 <= din(23 downto 16);
	D3 <= din(31 downto 24);

	cce <= 0 when rst = '1' else
		cce+1 when falling_edge(clk);
	
	ce <= '1' when cce = 49999 else '0';
	
	rst <= '1' when cce = 50000 else '0';

	AN <= "1110" when qs = 0 else	
			"1101" when qs = 1 else
			"1011" when qs = 2 else
			"0111" ;
	
	tseg <= D0 when qs = 0 else
			D1 when qs = 1 else
			D2 when qs = 2 else
			D3 ;

--if ce_prin = '1' then	
	  
--	seg <= not tseg;

	seg <= not tseg when ce_prin = '1' else "00000000";

	qs <= qs+1 when falling_edge(clk) and ce = '1' else 0 when qs > 3;

end Behavioral;