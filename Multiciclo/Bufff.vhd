library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity BufferSimple is
    Port (
        entrada  : in  STD_LOGIC;
        salida   : out STD_LOGIC
    );
end BufferSimple;

architecture Behavioral of BufferSimple is
begin
    salida <= entrada;
end Behavioral;