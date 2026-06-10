library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MuxDecoMem is
    Port (
        dir         : in  STD_LOGIC_VECTOR(31 downto 0);
        mem_code    : in  STD_LOGIC_VECTOR(31 downto 0);
        mem_data    : in  STD_LOGIC_VECTOR(31 downto 0);
        mem_stack   : in  STD_LOGIC_VECTOR(31 downto 0);
        mem_gpio    : in  STD_LOGIC_VECTOR(31 downto 0);    
        data_out    : out STD_LOGIC_VECTOR(31 downto 0);
        dir_out     : out STD_LOGIC_VECTOR(7 downto 0)
    );
end MuxDecoMem;

architecture Behavioral of MuxDecoMem is
    signal sel : STD_LOGIC_VECTOR(2 downto 0);
begin

    dir_out <= dir(7 downto 0);
    
    sel <= dir(14 downto 12);
    
    with sel select
        data_out <= mem_code  when "000" | "001",   -- 0x0000-0x1FFF
                    mem_data  when "010",           -- 0x2000-0x2FFF
                    mem_stack when "011",           -- 0x3000-0x3FFF
                    mem_gpio  when "100" | "101" | "110" | "111",  -- 0x4000-0x7FFF
                    (others => '0') when others;

end Behavioral;