library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MemGPIO is
    Port(
        clk      : in  STD_LOGIC;
        rst      : in  STD_LOGIC;
        en       : in  STD_LOGIC;
        wr       : in  STD_LOGIC;
        addrrd   : in  STD_LOGIC_VECTOR(7 downto 0);
        addrwr   : in  STD_LOGIC_VECTOR(7 downto 0);
        din      : in  STD_LOGIC_VECTOR(31 downto 0);
        dout     : out STD_LOGIC_VECTOR(31 downto 0);
        gpio0    : inout STD_LOGIC;
        gpio1    : inout STD_LOGIC;
        gpio2    : inout STD_LOGIC;
        gpio3    : inout STD_LOGIC
    );
end MemGPIO;

architecture Behavioral of MemGPIO is
    signal PORTx : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal DDRx  : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal PINx  : STD_LOGIC_VECTOR(3 downto 0);
begin

    
    process(clk)
    begin
        if falling_edge(clk) then
            if en = '1' and wr = '1' then
                case addrwr(3 downto 0) is
                    -- gpio0 (0x4000-0x4008)
                    when "0000" => PORTx(0) <= din(0);
                    when "0001" => DDRx(0)  <= din(0);
                    -- gpio1 (0x400C-0x4014)
                    when "0100" => PORTx(1) <= din(0);
                    when "0101" => DDRx(1)  <= din(0);
                    -- gpio2 (0x4018-0x4020)
                    when "1000" => PORTx(2) <= din(0);
                    when "1001" => DDRx(2)  <= din(0);
                    -- gpio3 (0x4024-0x402C)
                    when "1100" => PORTx(3) <= din(0);
                    when "1101" => DDRx(3)  <= din(0);
                    when others => null;
                end case;
            end if;
        end if;
    end process;

    gpio0 <= PORTx(0) when DDRx(0) = '1' else 'Z'; PINx(0) <= gpio0;
    gpio1 <= PORTx(1) when DDRx(1) = '1' else 'Z'; PINx(1) <= gpio1;
    gpio2 <= PORTx(2) when DDRx(2) = '1' else 'Z'; PINx(2) <= gpio2;
    gpio3 <= PORTx(3) when DDRx(3) = '1' else 'Z'; PINx(3) <= gpio3;

    dout <= x"0000000" & "000" & PORTx(0) when addrrd(3 downto 0) = "0000" else
            x"0000000" & "000" & DDRx(0)  when addrrd(3 downto 0) = "0001" else
            x"0000000" & "000" & PINx(0)  when addrrd(3 downto 0) = "0010" else
            x"0000000" & "000" & PORTx(1) when addrrd(3 downto 0) = "0100" else
            x"0000000" & "000" & DDRx(1)  when addrrd(3 downto 0) = "0101" else
            x"0000000" & "000" & PINx(1)  when addrrd(3 downto 0) = "0110" else
            x"0000000" & "000" & PORTx(2) when addrrd(3 downto 0) = "1000" else
            x"0000000" & "000" & DDRx(2)  when addrrd(3 downto 0) = "1001" else
            x"0000000" & "000" & PINx(2)  when addrrd(3 downto 0) = "1010" else
            x"0000000" & "000" & PORTx(3) when addrrd(3 downto 0) = "1100" else
            x"0000000" & "000" & DDRx(3)  when addrrd(3 downto 0) = "1101" else
            x"0000000" & "000" & PINx(3)  when addrrd(3 downto 0) = "1110" else
            (others => '0');

end Behavioral;