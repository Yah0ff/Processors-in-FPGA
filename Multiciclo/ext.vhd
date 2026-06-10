library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Ext8to32 is
    Port (
        din  : in  STD_LOGIC_VECTOR(7 downto 0);
        dout : out STD_LOGIC_VECTOR(31 downto 0)
    );
end Ext8to32;

architecture Behavioral of Ext8to32 is
begin

    dout <= x"000000" & din;

end Behavioral;