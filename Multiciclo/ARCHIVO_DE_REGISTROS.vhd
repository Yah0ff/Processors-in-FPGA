library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_unsigned.ALL;

entity ARCHIVO_DE_REGISTROS is
    Port ( addR1 : in  STD_LOGIC_VECTOR (4 downto 0);
           addR2 : in  STD_LOGIC_VECTOR (4 downto 0);
           addRd : in  STD_LOGIC_VECTOR (4 downto 0);
           dwr : in  STD_LOGIC_VECTOR (31 downto 0);
           clk : in  STD_LOGIC;
           wr : in  STD_LOGIC;
           R1 : out  STD_LOGIC_VECTOR (31 downto 0);
           R2 : out  STD_LOGIC_VECTOR (31 downto 0));
end ARCHIVO_DE_REGISTROS;

architecture Behavioral of ARCHIVO_DE_REGISTROS is
    Type mem is array(31 downto 0) of std_logic_vector(31 downto 0);
    
    impure function init_AR return mem is
        variable temp : mem;
    begin
        for i in 0 to 31 loop
            temp(i) := (others => '0');
        end loop;
       
        temp(29) := x"00003FFC";
        return temp;
    end function;
    
    Signal AR : mem := init_AR;
    
begin

    process(clk)
    begin
        if falling_edge(clk) then
            if wr = '1' and addRd /= "00000" then
                AR(conv_integer(addRd)) <= dwr;
            end if;
        end if;
    end process;
    
    R1 <= (others => '0') when addR1 = "00000" else AR(conv_integer(addR1));
    R2 <= (others => '0') when addR2 = "00000" else AR(conv_integer(addR2));

end Behavioral;