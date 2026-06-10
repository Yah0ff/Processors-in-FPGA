library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity GeneradorStore is
    Port (
        DataIn   : in  STD_LOGIC_VECTOR (31 downto 0);
        A        : in  STD_LOGIC;
        B        : in  STD_LOGIC;
        C        : in  STD_LOGIC;
        D        : in  STD_LOGIC;
        M4       : out STD_LOGIC_VECTOR (7 downto 0);
        M3       : out STD_LOGIC_VECTOR (7 downto 0);
        M2       : out STD_LOGIC_VECTOR (7 downto 0);
        M1       : out STD_LOGIC_VECTOR (7 downto 0)
    );
end GeneradorStore;

architecture Behavioral of GeneradorStore is
    signal B4, B3, B2, B1 : STD_LOGIC_VECTOR (7 downto 0);
    signal ctrl : STD_LOGIC_VECTOR (3 downto 0);
begin

    B4 <= DataIn(31 downto 24);
    B3 <= DataIn(23 downto 16);
    B2 <= DataIn(15 downto 8);
    B1 <= DataIn(7 downto 0);
    
    ctrl <= D & C & B & A;

    process(ctrl, B4, B3, B2, B1)
    begin
        case ctrl is
            when "0001" => M4 <= B1; M3 <= x"00"; M2 <= x"00"; M1 <= x"00";
            when "0010" => M4 <= x"00"; M3 <= B1; M2 <= B1; M1 <= x"00";
            when "0100" => M4 <= x"00"; M3 <= x"00"; M2 <= B1; M1 <= x"00";
            when "1000" => M4 <= x"00"; M3 <= x"00"; M2 <= x"00"; M1 <= B1;
            when "0011" => M4 <= B1; M3 <= B2; M2 <= x"00"; M1 <= x"00";
            when "1100" => M4 <= x"00"; M3 <= x"00"; M2 <= B1; M1 <= B2;
            when "1111" => M4 <= B1; M3 <= B2; M2 <= B3; M1 <= B4;
            when others => M4 <= x"00"; M3 <= x"00"; M2 <= x"00"; M1 <= x"00";
        end case;
    end process;

end Behavioral;