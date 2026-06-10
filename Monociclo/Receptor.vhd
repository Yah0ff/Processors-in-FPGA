library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Receptor is
    Port ( 
        clk : in  STD_LOGIC;
        rst : in  STD_LOGIC;
        RD  : in  STD_LOGIC;
        RxD : in  STD_LOGIC;
        DD  : out STD_LOGIC;
        FE  : out STD_LOGIC;
        DRx : out STD_LOGIC_VECTOR (7 downto 0)
    );
end Receptor;

architecture Behavioral of Receptor is
    signal TRxD : std_logic;
    signal BI   : std_logic;
    signal TDRx : std_logic_vector(7 downto 0);
    signal fmRx : std_logic;
    signal contRx : integer range 0 to 51 := 0;
begin

    process(clk)
        variable cm: integer range 0 to 15;
        variable cb: integer range 0 to 9;
    begin
        if falling_edge(clk) then
        
            
            if contRx = 51 then
                contRx <= 0;
            else
                contRx <= contRx + 1;
            end if;
            
            fmRx <= '0';
            if contRx = 50 then
                fmRx <= '1';
            end if;
        
            if rst = '1' then
                cm := 0;
                cb := 0;
                DD <= '0';
                FE <= '0';
                BI <= '0';
                TDRx <= (others => '0');
            else
                if RD = '1' then
                    DD <= '0';
                end if;
                
                if fmRx = '1' then
                    if BI = '0' then
                        if RxD = '0' then
                            BI <= '1';
                            cm := cm + 1;
                        end if;
                    else
                        if cm = 8 then
                            TRxD <= RxD;
                            cm := cm + 1;
                        elsif cm = 15 then
                            cm := 0;
                            case cb is
                                when 0 =>
                                    if TRxD = '0' then
                                        cb := cb + 1;
                                    else
                                        BI <= '0';
                                    end if;
                                when 1 to 8 =>
                                    cb := cb + 1;
                                    TDRx <= TRxD & TDRx(7 downto 1);
                                when 9 =>
                                    if TRxD = '1' then
                                        FE <= '0';
                                    else
                                        FE <= '1';
                                    end if;
                                    DRx <= TDRx;
                                    DD <= '1';
                                    BI <= '0';
                                    cb := 0;
                                when others => null;
                            end case;
                        else
                            cm := cm + 1;
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;
    
end Behavioral;