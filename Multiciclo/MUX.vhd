library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MUX2a1_7b is
    Port ( IN1 : in  STD_LOGIC_VECTOR (7 downto 0);
           IN2 : in  STD_LOGIC_VECTOR (7 downto 0);
           OUT1 : out  STD_LOGIC_VECTOR (7 downto 0);
			  SEL :in  STD_LOGIC);
end MUX2a1_7b;

architecture Behavioral of MUX2a1_7b is

begin

OUT1 <= IN1 when SEL = '1' else
		  IN2 when SEL = '0';

end Behavioral;

