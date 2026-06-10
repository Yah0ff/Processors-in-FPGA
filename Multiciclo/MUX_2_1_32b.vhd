library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MUX_2_1_32b is
    Port ( IN0 : in  STD_LOGIC_VECTOR (31 downto 0);
           IN1 : in  STD_LOGIC_VECTOR (31 downto 0);
           OUT1 : out  STD_LOGIC_VECTOR (31 downto 0);
           sel : in  STD_LOGIC);
end MUX_2_1_32b;

architecture Behavioral of MUX_2_1_32b is

begin

OUT1 <= IN0 when sel = '1' else
		  IN1 when sel = '0';

end Behavioral;

