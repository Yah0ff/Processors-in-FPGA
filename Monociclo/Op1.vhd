library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Op1 is
    Port ( Entrada0 : in STD_LOGIC_VECTOR (31 downto 0);
           Entrada1 : in STD_LOGIC_VECTOR (4 downto 0);
           Salida : out  STD_LOGIC_VECTOR (31 downto 0);
           Seleccion : in  STD_LOGIC );
end Op1;

architecture Behavioral of Op1 is

begin
    Salida <= Entrada0 when Seleccion = '0' else 
              (31 downto 5 => '0') & Entrada1;
    
end Behavioral;