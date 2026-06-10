library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MUX_8_1_32bits is
    Port ( IN0 : in  STD_LOGIC_VECTOR (31 downto 0);
           IN1 : in  STD_LOGIC_VECTOR (31 downto 0);  
           IN2 : in  STD_LOGIC_VECTOR (31 downto 0);
           IN4 : in  STD_LOGIC_VECTOR (31 downto 0);
           IN5 : in  STD_LOGIC_VECTOR (31 downto 0);
           OUT1 : out  STD_LOGIC_VECTOR (31 downto 0);
           sel : in  STD_LOGIC_VECTOR (2 downto 0));
end MUX_8_1_32bits;

architecture Behavioral of MUX_8_1_32bits is
    signal uno : STD_LOGIC_VECTOR(31 downto 0);
begin

    uno <= x"00000004";

    OUT1 <= IN0                                              when sel = "000" else  -- PC+4
            uno                                             when sel = "001" else  -- 0x00000004
            "0000000000000000" & IN2(15 downto 0)           when sel = "010" else  -- SignExt (16 bits)
            IN1                                             when sel = "011" else  --IN1 completo (32 bits)
            IN4                                             when sel = "100" else
            IN5                                             when sel = "101" else
            (others => '0');

end Behavioral;