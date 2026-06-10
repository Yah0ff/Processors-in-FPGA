library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Sel_rd is
    Port ( Entrada0 : in STD_LOGIC_VECTOR (4 downto 0);
           Entrada1 : in STD_LOGIC_VECTOR (4 downto 0);
           Salida : out  STD_LOGIC_VECTOR (4 downto 0);
           Seleccion : in  STD_LOGIC );
end Sel_rd;

architecture Behavioral of Sel_rd is

begin
    Salida <= Entrada0 when seleccion = '1' else
		        Entrada1;

end Behavioral;

