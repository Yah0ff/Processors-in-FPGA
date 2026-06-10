library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity RestarUno is
    Port(
        entrada : in  STD_LOGIC_VECTOR(7 downto 0);  -- Señal de 7 bits
        salida  : out STD_LOGIC_VECTOR(7 downto 0)   -- Resultado (entrada - 1)
    );
end RestarUno;

architecture Behavioral of RestarUno is
begin
    -- Convertir a unsigned, restar 1, y convertir de vuelta
    salida <= std_logic_vector(unsigned(entrada) - 4);
end Behavioral;