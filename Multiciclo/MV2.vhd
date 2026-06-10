library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MemByte is
    generic(
        addr_w : integer := 8  
    );
    Port(
        clk    : in  STD_LOGIC;
        en     : in  STD_LOGIC;
        wr     : in  STD_LOGIC;
        addrrd : in  STD_LOGIC_VECTOR(addr_w-1 downto 0);
        addrwr : in  STD_LOGIC_VECTOR(addr_w-1 downto 0);
        din    : in  STD_LOGIC_VECTOR(7 downto 0);
        dout   : out STD_LOGIC_VECTOR(7 downto 0)
    );
end MemByte;

architecture Behavioral of MemByte is
    constant NUM_BYTES : integer := 2**addr_w;
    type RAM is array (0 to NUM_BYTES-1) of STD_LOGIC_VECTOR(7 downto 0);
    
    signal MB : RAM := (others => (others => '0'));
    signal addr_wr_aligned : STD_LOGIC_VECTOR(addr_w-1 downto 0);
    signal addr_rd_aligned : STD_LOGIC_VECTOR(addr_w-1 downto 0);
    
begin

    -- Forzar bits 1:0 a 0
    addr_wr_aligned <= addrwr(addr_w-1 downto 2) & "00";
    addr_rd_aligned <= addrrd(addr_w-1 downto 2) & "00";

    process(clk)
    begin
        if falling_edge(clk) then
            if wr = '1' then
                MB(to_integer(unsigned(addr_wr_aligned))) <= din;
            end if;
        end if;
    end process;

    dout <= MB(to_integer(unsigned(addr_rd_aligned))) when en = '1'
            else (others => '0');

end Behavioral;