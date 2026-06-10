library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_SIGNED.all;

entity Op2 is
    Port ( Entrada0 : in STD_LOGIC_VECTOR (31 downto 0);
           Entrada1 : in STD_LOGIC_VECTOR (15 downto 0);
           Entrada2 : in STD_LOGIC_VECTOR (31 downto 0);
	        Entrada3 : in STD_LOGIC_VECTOR (31 downto 0);
           Salida : out  STD_LOGIC_VECTOR (31 downto 0);
           Seleccion : in  STD_LOGIC_VECTOR (1 downto 0));
end Op2;

architecture Behavioral of Op2 is

signal Entradaaux : STD_LOGIC_VECTOR (31 downto 0);
begin
Entradaaux(15 downto 0) <= Entrada1; 
Entradaaux(31 downto 16) <= (others => '0') ;
	Salida <= Entrada0 when seleccion = "00" else
		       Entradaaux when seleccion = "01" else
		       Entrada2 when seleccion = "10";

end Behavioral;