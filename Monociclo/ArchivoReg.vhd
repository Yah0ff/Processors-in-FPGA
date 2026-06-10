library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ArchivoReg is
    Port ( 
        AddrR1    : in  STD_LOGIC_VECTOR (4 downto 0);
        AddrR2    : in  STD_LOGIC_VECTOR (4 downto 0);
        AddrRd    : in  STD_LOGIC_VECTOR (4 downto 0);
        seleccion : in  STD_LOGIC;
        clk       : in  STD_LOGIC;
        datoWr    : in  STD_LOGIC_VECTOR (31 downto 0);
        R1        : out STD_LOGIC_VECTOR (31 downto 0);
        R2        : out STD_LOGIC_VECTOR (31 downto 0)
    );
end ArchivoReg;

architecture Behavioral of ArchivoReg is

    type mem is array(31 downto 0) of std_logic_vector(31 downto 0);
    signal AR: mem := (others => (others => '0'));

begin

    process (clk)
    begin
        if falling_edge (clk) then
            if seleccion = '1' and AddrRd /= "00000" then    -- Proteger $zero
                AR(to_integer(unsigned(AddrRd))) <= datoWr;
            end if;
        end if;
    end process;


    R1 <= (others => '0') when AddrR1 = "00000" else AR(to_integer(unsigned(AddrR1)));
    R2 <= (others => '0') when AddrR2 = "00000" else AR(to_integer(unsigned(AddrR2)));

end Behavioral;