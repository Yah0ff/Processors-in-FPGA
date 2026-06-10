library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DecoStore is
    Port (
        StoreSel : in  STD_LOGIC_VECTOR (2 downto 0);
        AddrLow  : in  STD_LOGIC_VECTOR (1 downto 0);
        we       : in  STD_LOGIC;                        
        S3       : out STD_LOGIC;
        S2       : out STD_LOGIC;
        S1       : out STD_LOGIC;
        S0       : out STD_LOGIC
    );
end DecoStore;

architecture Behavioral of DecoStore is
    signal SW, SH, SB, a1, a0 : STD_LOGIC;
    signal s3_int, s2_int, s1_int, s0_int : STD_LOGIC;
begin

    SW <= StoreSel(0);
    SH <= StoreSel(1);
    SB <= StoreSel(2);
    a1 <= AddrLow(1);
    a0 <= AddrLow(0);

    s0_int <= SW or 
              (SH and not a1 and not a0) or 
              (SB and not a1 and not a0);
    
    s1_int <= SW or 
              (SH and not a1 and not a0) or 
              (SB and not a1 and a0);
    
    s2_int <= SW or 
              (SH and a1 and not a0) or 
              (SB and a1 and not a0);
    
    s3_int <= SW or 
              (SH and a1 and not a0) or 
              (SB and a1 and a0);

    S0 <= s0_int and we;
    S1 <= s1_int and we;
    S2 <= s2_int and we;
    S3 <= s3_int and we;

end Behavioral;