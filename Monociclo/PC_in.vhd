library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity PC_in is
    Port ( Entrada0 : in STD_LOGIC_VECTOR (31 downto 0);
           Entrada1 : in STD_LOGIC_VECTOR (31 downto 0);
           Entrada2 : in STD_LOGIC_VECTOR (31 downto 0);
	        Entrada3 : in STD_LOGIC_VECTOR (31 downto 0);
           Salida : out  STD_LOGIC_VECTOR (31 downto 0);
           Seleccion : in  STD_LOGIC_VECTOR (1 downto 0));
end PC_in;

architecture Behavioral of PC_in is

begin

	Salida <= Entrada0 when seleccion = "00" else
		       Entrada1 when seleccion = "01" else
		       Entrada2 when seleccion = "10";

end Behavioral;
