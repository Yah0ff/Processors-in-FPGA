library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DesplExtSign is
    Port ( Entrada : in  STD_LOGIC_VECTOR (31 downto 0);
           Salida : out  STD_LOGIC_VECTOR (31 downto 0));
end DesplExtSign;

architecture Behavioral of DesplExtSign is

signal auxEntrada : std_logic_vector(29 downto 0);

begin
	auxEntrada <= Entrada(29 downto 0 );
	Salida <= auxEntrada&"00";

end Behavioral;