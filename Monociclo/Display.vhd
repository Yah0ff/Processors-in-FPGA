library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Display is
    Port ( clk : in  STD_LOGIC;
			  D0 : in STD_LOGIC_VECTOR(7 downto 0);
			  D1 : in STD_LOGIC_VECTOR(7 downto 0);
			  D2 : in STD_LOGIC_VECTOR(7 downto 0);
			  D3 : in STD_LOGIC_VECTOR(7 downto 0);
			  AN : out STD_LOGIC_VECTOR(3 downto 0);
			  seg :out  STD_LOGIC_VECTOR(7 downto 0));
end Display;

architecture Behavioral of Display is
	signal ce :  STD_LOGIC;
	signal cce : integer range 0 to 50000;
	signal tseg :  STD_LOGIC_VECTOR(7 downto 0);
	signal cam : integer range 0 to 3;
	signal rst :   STD_LOGIC;
	begin
		cce <= 0 when rst = '1' else
				cce+1 when falling_edge(clk);
		ce <= '1' when cce = 49999 else '0';
		rst <= '1' when cce = 50000 else '0';

		AN <= "1110" when cam = 1 else
			"1101" when cam = 2 else
			"1011" when cam = 3 else
			"0111";

		tseg <= D0 when cam = 1 else
			  D1 when cam = 2 else
			  D2 when cam = 3 else
			  D3;

		seg <= not tseg;

		cam <= cam +1 when falling_edge(clk) AND ce='1'else 0 when cam>3;
	
end Behavioral;