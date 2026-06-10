library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU is
    Port ( clk  : in  STD_LOGIC;
           ctr  : in  STD_LOGIC_VECTOR (3 downto 0);
           op1  : in  STD_LOGIC_VECTOR (31 downto 0);
           op2  : in  STD_LOGIC_VECTOR (31 downto 0);
           cero : out STD_LOGIC;
           done : out STD_LOGIC;
           R    : out STD_LOGIC_VECTOR (31 downto 0));
end ALU;

architecture Behavioral of ALU is

signal Rt       : STD_LOGIC_VECTOR(31 downto 0);
signal sa       : STD_LOGIC_VECTOR(4 downto 0);
signal dli      : STD_LOGIC_VECTOR(31 downto 0);
signal dld      : STD_LOGIC_VECTOR(31 downto 0);
signal sra_res  : STD_LOGIC_VECTOR(31 downto 0);

begin

    sa <= op2(10 downto 6);

    -- =========================================================
    -- Desplazamiento lógico izquierdo (SLL)
    -- =========================================================
    dli <= op1                                when sa = "00000" else
       op1(30 downto 0) & "0"            when sa = "00001" else
       op1(29 downto 0) & "00"           when sa = "00010" else
       op1(28 downto 0) & "000"          when sa = "00011" else
       op1(27 downto 0) & "0000"         when sa = "00100" else
       op1(26 downto 0) & "00000"        when sa = "00101" else
       op1(25 downto 0) & "000000"       when sa = "00110" else
       op1(24 downto 0) & "0000000"      when sa = "00111" else
       op1(23 downto 0) & "00000000"     when sa = "01000" else
       op1(22 downto 0) & "000000000"    when sa = "01001" else
       op1(21 downto 0) & "0000000000"   when sa = "01010" else
       op1(20 downto 0) & "00000000000"  when sa = "01011" else
       op1(19 downto 0) & "000000000000" when sa = "01100" else
       op1(18 downto 0) & "0000000000000"  when sa = "01101" else
       op1(17 downto 0) & "00000000000000" when sa = "01110" else
       op1(16 downto 0) & "000000000000000"  when sa = "01111" else
       op1(15 downto 0) & "0000000000000000"  when sa = "10000" else
       op1(14 downto 0) & "00000000000000000" when sa = "10001" else
       op1(13 downto 0) & "000000000000000000"  when sa = "10010" else
       op1(12 downto 0) & "0000000000000000000" when sa = "10011" else
       op1(11 downto 0) & "00000000000000000000"  when sa = "10100" else
       op1(10 downto 0) & "000000000000000000000" when sa = "10101" else
       op1(9 downto 0)  & "0000000000000000000000"  when sa = "10110" else
       op1(8 downto 0)  & "00000000000000000000000" when sa = "10111" else
       op1(7 downto 0)  & "000000000000000000000000"  when sa = "11000" else
       op1(6 downto 0)  & "0000000000000000000000000" when sa = "11001" else
       op1(5 downto 0)  & "00000000000000000000000000"  when sa = "11010" else
       op1(4 downto 0)  & "000000000000000000000000000" when sa = "11011" else
       op1(3 downto 0)  & "0000000000000000000000000000"  when sa = "11100" else
       op1(2 downto 0)  & "00000000000000000000000000000" when sa = "11101" else
       op1(1 downto 0)  & "000000000000000000000000000000" when sa = "11110" else
       op1(0)           & "0000000000000000000000000000000" when sa = "11111" else
       (others => '0');

    -- =========================================================
    -- Desplazamiento lógico derecho (SRL)
    -- =========================================================
	dld <= op1                              when sa = "00000" else
       "0" & op1(31 downto 1)          when sa = "00001" else
       "00" & op1(31 downto 2)         when sa = "00010" else
       "000" & op1(31 downto 3)        when sa = "00011" else
       "0000" & op1(31 downto 4)       when sa = "00100" else
       "00000" & op1(31 downto 5)      when sa = "00101" else
       "000000" & op1(31 downto 6)     when sa = "00110" else
       "0000000" & op1(31 downto 7)    when sa = "00111" else
       "00000000" & op1(31 downto 8)   when sa = "01000" else
       "000000000" & op1(31 downto 9)  when sa = "01001" else
       "0000000000" & op1(31 downto 10)  when sa = "01010" else
       "00000000000" & op1(31 downto 11) when sa = "01011" else
       "000000000000" & op1(31 downto 12)  when sa = "01100" else
       "0000000000000" & op1(31 downto 13) when sa = "01101" else
       "00000000000000" & op1(31 downto 14)  when sa = "01110" else
       "000000000000000" & op1(31 downto 15) when sa = "01111" else
       "0000000000000000" & op1(31 downto 16)  when sa = "10000" else
       "00000000000000000" & op1(31 downto 17) when sa = "10001" else
       "000000000000000000" & op1(31 downto 18)  when sa = "10010" else
       "0000000000000000000" & op1(31 downto 19) when sa = "10011" else
       "00000000000000000000" & op1(31 downto 20)  when sa = "10100" else
       "000000000000000000000" & op1(31 downto 21) when sa = "10101" else
       "0000000000000000000000" & op1(31 downto 22)  when sa = "10110" else
       "00000000000000000000000" & op1(31 downto 23) when sa = "10111" else
       "000000000000000000000000" & op1(31 downto 24)  when sa = "11000" else
       "0000000000000000000000000" & op1(31 downto 25) when sa = "11001" else
       "00000000000000000000000000" & op1(31 downto 26)  when sa = "11010" else
       "000000000000000000000000000" & op1(31 downto 27) when sa = "11011" else
       "0000000000000000000000000000" & op1(31 downto 28)  when sa = "11100" else
       "00000000000000000000000000000" & op1(31 downto 29) when sa = "11101" else
       "000000000000000000000000000000" & op1(31 downto 30) when sa = "11110" else
       "0000000000000000000000000000000" & op1(31) when sa = "11111" else
       (others => '0');

    -- =========================================================
    -- Desplazamiento aritmético derecho (SRA)
    -- =========================================================
    sra_res <= op1 when sa = "00000" else
    op1(31) & op1(31 downto 1) when sa = "00001" else
    op1(31) & op1(31) & op1(31 downto 2) when sa = "00010" else
    op1(31) & op1(31) & op1(31) & op1(31 downto 3) when sa = "00011" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 4) when sa = "00100" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 5) when sa = "00101" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 6) when sa = "00110" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 7) when sa = "00111" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 8) when sa = "01000" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 9) when sa = "01001" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 10) when sa = "01010" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 11) when sa = "01011" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 12) when sa = "01100" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 13) when sa = "01101" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 14) when sa = "01110" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 15) when sa = "01111" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 16) when sa = "10000" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 17) when sa = "10001" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 18) when sa = "10010" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 19) when sa = "10011" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 20) when sa = "10100" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 21) when sa = "10101" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 22) when sa = "10110" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 23) when sa = "10111" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 24) when sa = "11000" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 25) when sa = "11001" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 26) when sa = "11010" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 27) when sa = "11011" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 28) when sa = "11100" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 29) when sa = "11101" else
    op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31) & op1(31 downto 30) when sa = "11110" else
    (others => op1(31)) when sa = "11111" else
    (others => '0');

    -- =========================================================
    -- Proceso combinacional: operación de la ALU
    -- =========================================================
    process (ctr, op1, op2, dli, dld, sra_res)
    begin
        Rt <= (others => '0');
        case ctr is
            when "0000" => Rt <= op1 + op2;           -- ADD
            when "0001" => Rt <= std_logic_vector(signed(op1) - signed(op2));  --SUB
            when "0010" => Rt <= op1 or op2;          -- OR
            when "0011" => Rt <= op1 and op2;         -- AND
            when "0100" => Rt <= op2(15 downto 0) & "0000000000000000"; -- LUI
            when "0101" => Rt <= dli;                 -- SLL
            when "0110" =>                            -- SLT
                if op1 < op2 then
                    Rt <= x"00000001";
                else
                    Rt <= x"00000000";
                end if;
            when "0111" => Rt <= dld;                 -- SRL
				when "1000" => Rt <= op1(31 downto 28) & op2(25 downto 0) & "00";  -- JUMP
            when "1111" => Rt <= sra_res;             -- SRA
            when others => null;
        end case;
    end process;


    process(clk)
        variable ctr_prev : STD_LOGIC_VECTOR(3 downto 0) := "1110"; -- valor inválido inicial
    begin
        if rising_edge(clk) then
            if ctr /= ctr_prev and
               (ctr = "0000" or ctr = "0001" or ctr = "0010" or
                ctr = "0011" or ctr = "0100" or ctr = "0101" or
                ctr = "0110" or ctr = "0111" or ctr = "1111") then
                done <= '1';
            else
                done <= '0';
            end if;
            ctr_prev := ctr;
        end if;
    end process;

    -- =========================================================
    -- Salidas
    -- =========================================================
    R    <= Rt;
    cero <= '1' when Rt = x"00000000" else '0';

end Behavioral;