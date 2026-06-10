library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MemDatos is
    generic(
        addr_w : integer := 8  -- 256 bytes = 64 palabras
    );
    Port(
        clk    : in  STD_LOGIC;
        en     : in  STD_LOGIC;
        wr     : in  STD_LOGIC;
        addrrd : in  STD_LOGIC_VECTOR(addr_w-1 downto 0);
        addrwr : in  STD_LOGIC_VECTOR(addr_w-1 downto 0);
        din    : in  STD_LOGIC_VECTOR(31 downto 0);
        dout   : out STD_LOGIC_VECTOR(31 downto 0)
    );
end MemDatos;

architecture Behavioral of MemDatos is
    constant NUM_PALABRAS : integer := 2**(addr_w-2);
    type RAM is array (0 to NUM_PALABRAS-1) of STD_LOGIC_VECTOR(31 downto 0);
    
    signal MD : RAM := (others => (others => '0'));
    
begin

    process(clk)
    begin
        if falling_edge(clk) then
            if wr = '1' then
                MD(to_integer(unsigned(addrwr(addr_w-1 downto 2)))) <= din;
            end if;
        end if;
    end process;

    dout <= MD(to_integer(unsigned(addrrd(addr_w-1 downto 2)))) when en = '1'
            else (others => '0');

end Behavioral;