library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DecodificadorMem is
    Port (
        dir      : in  STD_LOGIC_VECTOR(31 downto 0);
        we_in    : in  STD_LOGIC;
        we_code  : out STD_LOGIC;
        we_data  : out STD_LOGIC;
        we_stack : out STD_LOGIC;
        we_gpio  : out STD_LOGIC;
        dir_out  : out STD_LOGIC_VECTOR(7 downto 0)
    );
end DecodificadorMem;

architecture Behavioral of DecodificadorMem is
begin
    dir_out <= dir(7 downto 0);
    
    -- 0x0000-0x1FFF: Código (bit 14 = 0, bit 13 = 0)
    we_code  <= we_in when dir(14) = '0' and dir(13) = '0' else '0';
    
    -- 0x2000-0x2FFF: Datos (bit 14 = 0, bit 13 = 1, bit 12 = 0)
    we_data  <= we_in when dir(14) = '0' and dir(13) = '1' and dir(12) = '0' else '0';
    
    -- 0x3000-0x3FFF: Stack (bit 14 = 0, bit 13 = 1, bit 12 = 1)
    we_stack <= we_in when dir(14) = '0' and dir(13) = '1' and dir(12) = '1' else '0';
    
    -- 0x4000-0x5FFF: GPIO (bit 14 = 1)
    we_gpio  <= we_in when dir(14) = '1' else '0';

end Behavioral;