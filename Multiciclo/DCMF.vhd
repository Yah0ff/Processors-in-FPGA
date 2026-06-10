library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity DivisorReloj is
    Port (
        clk_in  : in  STD_LOGIC;
        rst     : in  STD_LOGIC;
        clk_out : out STD_LOGIC
    );
end DivisorReloj;

architecture Behavioral of DivisorReloj is
    signal counter : integer := 0;
    signal clk_int : STD_LOGIC := '0';
begin

    process(clk_in, rst)
    begin
        if rst = '1' then
            counter <= 0;
            clk_int <= '0';
        elsif rising_edge(clk_in) then
            if counter = 49 then  --49        
    counter <= 0;
    clk_int <= not clk_int;
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;

    clk_out <= clk_int;

end Behavioral;