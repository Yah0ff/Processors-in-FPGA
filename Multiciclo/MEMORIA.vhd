library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_SIGNED.ALL;
use ieee.numeric_std.all;


entity MEMORIA is
	generic(addr : integer := 5);
    Port ( din : in  STD_LOGIC_VECTOR (31 downto 0);
			  addr_wr : in STD_LOGIC_VECTOR (addr-1 downto 0);
           wr : in  STD_LOGIC;
           --rd : in  STD_LOGIC;
           clk : in  STD_LOGIC;
           dout : out  STD_LOGIC_VECTOR (31 downto 0));
end MEMORIA;

architecture Behavioral of MEMORIA is

--Type RAM is array(0 to 2**addr-1) of std_logic_vector(31 downto 0);
Type RAM is array(2**addr-1 downto 0) of std_logic_vector(31 downto 0);
--signal mc:RAM :=(x"2409000a",
--                 x"240a0005",
--					  x"240b0001",
--					  x"012a6020",
--					  x"08000004",
--					  others => x"00000000") ;

signal mc:RAM;

begin
Process(clk)
Begin
	if falling_edge(clk) then 
		if wr = '1' then
			mc(conv_integer(addr_wr)) <=  din(31 downto 0);
		end if;
	end if;
end Process;

dout <= mc(conv_integer(addr_wr));

end Behavioral;
