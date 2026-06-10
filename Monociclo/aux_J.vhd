library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity aux_J is
	Port(   PC_J1 : in STD_LOGIC_VECTOR (3 downto 0);
           PC_J2 : in STD_LOGIC_VECTOR (27 downto 0);
			  salida   : out STD_LOGIC_VECTOR (31 downto 0));
end aux_J;

architecture Behavioral of aux_J is

begin

salida (27 downto 0)  <= PC_J2;
salida (31 downto 28) <= PC_J1;

end Behavioral;

