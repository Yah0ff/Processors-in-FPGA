library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DesplJ is
    Port ( Entrada : in  STD_LOGIC_VECTOR (25 downto 0);
           Salida : out  STD_LOGIC_VECTOR (27 downto 0));
end DesplJ;

architecture Behavioral of DesplJ is

begin
	Salida <= Entrada(25 downto 0 )&"00";

end Behavioral;