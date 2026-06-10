library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Extend_20to24 is
    Port ( 
        data_in  : in  STD_LOGIC_VECTOR (19 downto 0);  -- Entrada de 20 bits
        data_out : out STD_LOGIC_VECTOR (23 downto 0)   -- Salida de 24 bits (MSB rellenos con 0)
    );
end Extend_20to24;

architecture Behavioral of Extend_20to24 is
begin

    -- Rellenar los 4 bits más significativos con ceros
    -- bits 23-20 = "0000"
    -- bits 19-0  = data_in
    data_out <= "0000" & data_in;

end Behavioral;