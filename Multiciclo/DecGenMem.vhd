library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DecoByteSel is
    Port (
        LoadSel : in  STD_LOGIC_VECTOR (2 downto 0);   -- 000=LW, 001=LH, 010=LB
        AddrLow : in  STD_LOGIC_VECTOR (1 downto 0);   -- a1, a0
        ByteSel : out STD_LOGIC_VECTOR (2 downto 0)    -- B2, B1, B0
    );
end DecoByteSel;

architecture Behavioral of DecoByteSel is
    signal LW, LH, LB, a1, a0 : STD_LOGIC;
    signal B2, B1, B0 : STD_LOGIC;
begin

    LW <= LoadSel(0);
    LH <= LoadSel(1);
    LB <= LoadSel(2);
    a1 <= AddrLow(1);
    a0 <= AddrLow(0);

    B2 <= LB and (a1 or a0);   -- LB*(a1+a0)

B1 <= (a1 and not a0 and LH) or
      (not a1 and not a0 and LB) or
      (a1 and a0 and LB);

B0 <= (not a1 and not a0 and (LH or LB)) or
      (a1 and not a0 and LB);

    ByteSel <= B2 & B1 & B0;

end Behavioral;