library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity MemDatos is
    generic(dir: integer := 10);
    Port ( 
        clk       : in STD_LOGIC;
        seleccion : in STD_LOGIC;   
        addr      : in STD_LOGIC_VECTOR (dir-1 downto 0);
        dato      : in STD_LOGIC_VECTOR(31 downto 0);
        dout      : out STD_LOGIC_VECTOR(31 downto 0)
    );
end MemDatos;

architecture Behavioral of MemDatos is
    type RAM is array(2**dir-1 downto 0) of std_logic_vector(31 downto 0);
    signal MD: RAM;
begin

   
    Process(clk)
    begin
        if falling_edge(clk) then
            if seleccion = '1' then
                MD(conv_integer(addr)) <= dato;
            end if;
        end if;
    end process;
    
  
    dout <= MD(conv_integer(addr));

end Behavioral;