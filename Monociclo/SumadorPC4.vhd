library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.all;

entity SumadorPC4 is
    Port ( a : in  STD_LOGIC_VECTOR (31 downto 0);
           Salida : out  STD_LOGIC_VECTOR (31 downto 0));
end SumadorPC4;

architecture Behavioral of SumadorPC4 is

begin

    Salida <= a + 4;

end Behavioral;
