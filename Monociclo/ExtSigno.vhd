library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ExtSigno is
    Port ( a : in  STD_LOGIC_VECTOR (15 downto 0);
           b : out  STD_LOGIC_VECTOR (31 downto 0));
end ExtSigno;

architecture Behavioral of ExtSigno is

begin
    b(15 downto 0) <= a;
    b(31 downto 16) <= (others => a(15));

end Behavioral;