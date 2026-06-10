library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MemCodigo is
    generic(
        addr_w : integer := 8  
    );
    Port(
        clk    : in  STD_LOGIC;
        en     : in  STD_LOGIC;      -- Enable de lectura
        wr     : in  STD_LOGIC;      -- Write enable
        addrrd : in  STD_LOGIC_VECTOR(addr_w-1 downto 0);  -- Dirección lectura (bytes)
        addrwr : in  STD_LOGIC_VECTOR(addr_w-1 downto 0);  -- Dirección escritura (bytes)
        din    : in  STD_LOGIC_VECTOR(31 downto 0);        -- Dato entrada (32 bits)
        dout   : out STD_LOGIC_VECTOR(31 downto 0)         -- Dato salida (32 bits)
    );
end MemCodigo;

architecture Behavioral of MemCodigo is
    constant NUM_PALABRAS : integer := 2**(addr_w-2);
    type RAM is array (0 to NUM_PALABRAS-1) of STD_LOGIC_VECTOR(31 downto 0);
    

impure function init_mem return RAM is
    variable temp : RAM;
begin
    for i in 0 to NUM_PALABRAS-1 loop
        temp(i) := x"00000000";
    end loop;
    

    
    temp(NUM_PALABRAS-1) := x"08000000";
    return temp;
end function;

    -- Señal de memoria inicializada con la función
    signal MC : RAM := init_mem;
    
begin

    -- Escritura síncrona
    process(clk)
    begin
        if falling_edge(clk) then
            if wr = '1' then
                MC(to_integer(unsigned(addrwr(addr_w-1 downto 2)))) <= din;
            end if;
        end if;
    end process;

    -- Lectura asíncrona
    dout <= MC(to_integer(unsigned(addrrd(addr_w-1 downto 2)))) when en = '1'
            else (others => '0');

end Behavioral;