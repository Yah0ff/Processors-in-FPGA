library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity GeneradorMem is
    Port (
        Mem1      : in  STD_LOGIC_VECTOR (7 downto 0);
        Mem2      : in  STD_LOGIC_VECTOR (7 downto 0);
        Mem3      : in  STD_LOGIC_VECTOR (7 downto 0);
        Mem4      : in  STD_LOGIC_VECTOR (7 downto 0);
        sign_ext  : in  STD_LOGIC;
        sel       : in  STD_LOGIC_VECTOR (2 downto 0);
        DataOut   : out STD_LOGIC_VECTOR (31 downto 0)
    );
end GeneradorMem;

architecture Behavioral of GeneradorMem is
    signal Word32, Half0, Half1, Byte0, Byte1, Byte2, Byte3 : STD_LOGIC_VECTOR (31 downto 0);
begin

    Word32 <= Mem4 & Mem3 & Mem2 & Mem1;
    Half0  <= x"0000" & Mem2 & Mem1 when sign_ext = '0' or Mem2(7) = '0' else x"FFFF" & Mem2 & Mem1;
    Half1  <= x"0000" & Mem4 & Mem3 when sign_ext = '0' or Mem4(7) = '0' else x"FFFF" & Mem4 & Mem3;
    Byte0  <= x"000000" & Mem1 when sign_ext = '0' or Mem1(7) = '0' else x"FFFFFF" & Mem1;
    Byte1  <= x"000000" & Mem2 when sign_ext = '0' or Mem2(7) = '0' else x"FFFFFF" & Mem2;
    Byte2  <= x"000000" & Mem3 when sign_ext = '0' or Mem3(7) = '0' else x"FFFFFF" & Mem3;
    Byte3  <= x"000000" & Mem4 when sign_ext = '0' or Mem4(7) = '0' else x"FFFFFF" & Mem4;

    with sel select
        DataOut <= Word32 when "000",
                   Half0  when "001",
                   Half1  when "010",
                   Byte0  when "011",
                   Byte1  when "100",
                   Byte2  when "101",
                   Byte3  when "110",
                   (others => '0') when others;

end Behavioral;