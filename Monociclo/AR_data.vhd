library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity AR_data is
    Port ( Entrada0 : in STD_LOGIC_VECTOR (31 downto 0);
           Entrada1 : in STD_LOGIC_VECTOR (31 downto 0);
           Salida : out  STD_LOGIC_VECTOR (31 downto 0);
           Seleccion : in  STD_LOGIC );
end AR_data;

architecture Behavioral of AR_data is

begin

    Salida <= Entrada0 when seleccion = '0' else
		        Entrada1;

end Behavioral;