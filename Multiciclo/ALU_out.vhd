library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ALU_out is
    Port ( ce : in  STD_LOGIC;
           Q : out  STD_LOGIC_VECTOR (31 downto 0);
           D : in  STD_LOGIC_VECTOR (31 downto 0);
           clk : in  STD_LOGIC);
end ALU_out;

architecture Behavioral of ALU_out is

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

