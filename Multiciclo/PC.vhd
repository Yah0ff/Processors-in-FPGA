library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity PC is
    Port ( 
        ce     : in  STD_LOGIC;
        rst    : in  STD_LOGIC;
        Q      : out STD_LOGIC_VECTOR (31 downto 0);
        Q_low  : out STD_LOGIC_VECTOR (7 downto 0);   
        D      : in  STD_LOGIC_VECTOR (31 downto 0);
        clk    : in  STD_LOGIC
    );
end PC;

architecture Behavioral of PC is
    signal Q_int : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
begin
    Q     <= Q_int;
    Q_low <= Q_int(7 downto 0);   
    
    process(clk, rst)
    begin
        if rst = '1' then
            Q_int <= (others => '0');
        elsif falling_edge(clk) then
            if ce = '1' then 
                Q_int <= D;
            end if;
        end if;
    end process;
end Behavioral;