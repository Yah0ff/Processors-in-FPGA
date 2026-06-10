library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MemCodigo is
    generic(
        addr_w : integer := 8
    );
    Port(
        clk    : in  STD_LOGIC;
        en     : in  STD_LOGIC;
        wr     : in  STD_LOGIC;
        addrrd : in  STD_LOGIC_VECTOR(addr_w-1 downto 0);
        addrwr : in  STD_LOGIC_VECTOR(addr_w-1 downto 0);
        din    : in  STD_LOGIC_VECTOR(31 downto 0);
        dout   : out STD_LOGIC_VECTOR(31 downto 0)
    );
end MemCodigo;

architecture Behavioral of MemCodigo is
    constant NUM_PALABRAS : integer := 2**(addr_w-2);
    type RAM is array (0 to NUM_PALABRAS-1) of STD_LOGIC_VECTOR(31 downto 0);
    
impure function init_mem return RAM is
    variable temp : RAM;
begin
    for i in 0 to NUM_PALABRAS-1 loop
        temp(i) := x"00000000";
    end loop;
    
    temp(0)  := x"3408000A";  -- ori $t0, $zero, 10
    temp(1)  := x"34090006";  -- ori $t1, $zero, 6
    temp(2)  := x"340A0003";  -- ori $t2, $zero, 3
    temp(3)  := x"01095820";  -- add $t3, $t0, $t1          ($t3 = 16)
    temp(4)  := x"016A6022";  -- sub $t4, $t3, $t2          ($t4 = 13)
    temp(5)  := x"018B6824";  -- and $t5, $t4, $t3          ($t5 = 0)
    temp(6)  := x"018B6825";  -- or $t5, $t4, $t3           ($t5 = 29)
    temp(7)  := x"01A4402A";  -- slt $t0, $t5, $t4          ($t0 = 0)
    temp(8)  := x"11000001";  -- beq $t0, $zero, 1          (SÍ salta)
    temp(9)  := x"340B0BAD";  -- ori $t3, $zero, 0xBAD      (NO ejecutar)
    temp(10) := x"340B0027";  -- ori $t3, $zero, 0x27       ($t3 = 0x27)
    temp(11) := x"000B5880";  -- sll $t3, $t3, 2            ($t3 = 0x9C)
    temp(12) := x"340C2000";  -- ori $t4, $zero, 0x2000     ($t4 = 0x2000)
    temp(13) := x"AD8B0000";  -- sw $t3, 0($t4)             MD[0x2000] = 0x9C
    temp(14) := x"8D8D0000";  -- lw $t5, 0($t4)             ($t5 = 0x9C)
    temp(15) := x"01AD6820";  -- add $t5, $t5, $t5          ($t5 = 0x138)
    temp(16) := x"08000010";  -- j 16 (loop)
    
    temp(NUM_PALABRAS-1) := x"08000000";
    return temp;
end function;
    
    signal MC : RAM := init_mem;
    
begin

    process(clk)
    begin
        if falling_edge(clk) then
            if wr = '1' then
                MC(to_integer(unsigned(addrwr(addr_w-1 downto 2)))) <= din;
            end if;
        end if;
    end process;

    dout <= MC(to_integer(unsigned(addrrd(addr_w-1 downto 2)))) when en = '1'
            else (others => '0');

end Behavioral;