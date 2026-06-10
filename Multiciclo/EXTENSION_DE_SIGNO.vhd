library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity EXTENSION_DE_SIGNO is
    Port ( A : in  STD_LOGIC_VECTOR (15 downto 0);
           B : out  STD_LOGIC_VECTOR (31 downto 0));
end EXTENSION_DE_SIGNO;

architecture Behavioral of EXTENSION_DE_SIGNO is

begin
B(15 downto 0) <= A;
B(31 downto 16) <= (others => A(15));

end Behavioral;
