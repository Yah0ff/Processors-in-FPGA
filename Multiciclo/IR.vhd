library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity IR is
    Port ( ce : in  STD_LOGIC;
           Q : out  STD_LOGIC_VECTOR (31 downto 0);
           D : in  STD_LOGIC_VECTOR (31 downto 0);
           clk : in  STD_LOGIC);
end IR;

architecture Behavioral of IR is

begin

process(clk)
begin
	if falling_edge(clk) then
		if ce = '1' then 
			Q <= D; 
		end if;
	END IF;
end process;

end Behavioral;

