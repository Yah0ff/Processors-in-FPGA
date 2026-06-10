library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MUX_8_1_32b is
	 --component test
    Port ( IN0 : in  STD_LOGIC_VECTOR (31 downto 0);
           IN1 : in  STD_LOGIC_VECTOR (31 downto 0);
			  IN2 : in  STD_LOGIC_VECTOR (31 downto 0);
			  IN3 : in  STD_LOGIC_VECTOR (31 downto 0);
			  IN4 : in  STD_LOGIC_VECTOR (31 downto 0);
			  IN5 : in  STD_LOGIC_VECTOR (31 downto 0);
			  IN6 : in  STD_LOGIC_VECTOR (31 downto 0);
           IN7 : in  STD_LOGIC_VECTOR (31 downto 0);
			  OUT1 : out  STD_LOGIC_VECTOR (31 downto 0);
           sel : in  STD_LOGIC_VECTOR (2 downto 0));
end MUX_8_1_32b;

architecture Behavioral of MUX_8_1_32b is

begin

--process (IN0, IN1, IN2, IN3, IN4, IN5, IN6, IN7, sel) is 
--begin
--case sel is
--	when "000" => OUT1 <= IN0;
--	when "001" => OUT1 <= IN1;
--	when "010" => OUT1 <= IN2;
--	when "011" => OUT1 <= IN3;
--	when "100" => OUT1 <= IN4;
--	when "101" => OUT1 <= IN5;
--	when "110" => OUT1 <= IN6;
--	when "111" => OUT1 <= IN7;
--	when others => OUT1 <= (others => '0');
--end case;
--end process;

OUT1 <= IN0t when sel = "000" else
		  IN1t when sel = "001" else
		  IN2t when sel = "010" else
		  IN3t when sel = "011" else
		  IN4t when sel = "100" else
		  IN5t when sel = "101" else
		  IN6t when sel = "110" else
		  IN7t when sel = "111" ;

--uut: test port map (IN0, IN1, IN2, IN3, IN4, IN5, IN6, IN7, OUT1 );

end Behavioral;
