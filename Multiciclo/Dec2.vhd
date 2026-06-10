library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DecoMux is
    Port (
        dir     : in  STD_LOGIC_VECTOR(31 downto 0);
        dir_out : out STD_LOGIC_VECTOR(7 downto 0);
        sel     : out STD_LOGIC_VECTOR(1 downto 0)
    );
end DecoMux;

architecture Behavioral of DecoMux is
begin

    dir_out <= dir(7 downto 0);
    
    process(dir)
    begin
        if dir(13) = '0' then
            sel <= "00";           -- MemCodigo (0x0000-0x1FFF)
        elsif dir(12) = '0' then
            sel <= "01";           -- MemDatos (0x2000-0x2FFF)
        else
            sel <= "11";           -- MemStack (0x3000-0x3FFF)
        end if;
    end process;

end Behavioral;