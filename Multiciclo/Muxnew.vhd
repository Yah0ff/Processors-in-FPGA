library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MUX_Mem is
    Port (
        IN0  : in  STD_LOGIC_VECTOR (31 downto 0);
        IN1  : in  STD_LOGIC_VECTOR (31 downto 0);
        OUT1 : out STD_LOGIC_VECTOR (31 downto 0);
        sel  : in  STD_LOGIC
    );
end MUX_Mem;

architecture Behavioral of MUX_Mem is
begin

    process(sel, IN0, IN1)
    begin
        if sel = '0' then
            OUT1 <= IN0;
        else
            OUT1 <= IN1;
        end if;
    end process;

end Behavioral;