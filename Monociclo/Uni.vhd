library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity UnidorBytes is
    Port (
        B1 : in  STD_LOGIC_VECTOR (7 downto 0);
        B2 : in  STD_LOGIC_VECTOR (7 downto 0);
        B3 : in  STD_LOGIC_VECTOR (7 downto 0);
        B4 : in  STD_LOGIC_VECTOR (7 downto 0);
        D32 : out STD_LOGIC_VECTOR (31 downto 0)
    );
end UnidorBytes;

architecture Behavioral of UnidorBytes is
begin
    D32 <= B4 & B3 & B2 & B1;
end Behavioral;