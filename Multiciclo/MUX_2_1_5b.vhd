library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MUX_2_1_7b is
    Port ( IN0 : in  STD_LOGIC_VECTOR (7 downto 0);
           IN1 : in  STD_LOGIC_VECTOR (7 downto 0);
           OUT1 : out  STD_LOGIC_VECTOR (7 downto 0);
           sel : in  STD_LOGIC);
end MUX_2_1_7b;

architecture Behavioral of MUX_2_1_7b is

begin

OUT1 <= IN0 when sel = '0' else
		  IN1 when sel = '1';

end Behavioral;
