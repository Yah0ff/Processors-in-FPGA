library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.all;

entity UART_RX_D is
    Port ( clk : in  STD_LOGIC;      -- 50 MHz
           rst : in  STD_LOGIC;
           rd : in  STD_LOGIC;
           txd : in  STD_LOGIC;
           dd : out  STD_LOGIC;
           fe : out  STD_LOGIC;
           drx : out  STD_LOGIC_VECTOR (7 downto 0));
end UART_RX_D;

architecture Behavioral of UART_RX_D is

-- Para 9600 baud con 50 MHz
constant CLKS_PER_BIT : integer := 326;  -- 50MHz / (9600*16) ˜ 325.52
constant SAMPLE_POINT : integer := CLKS_PER_BIT/2;  -- Punto medio = 163

signal ttxd, fmRx: std_logic;
signal BI: std_logic;
signal tdrx: std_logic_vector(7 downto 0);
signal contRx: integer range 0 to CLKS_PER_BIT-1;

begin

-- Contador de ciclos por bit
contRx <= 0 when contRx = CLKS_PER_BIT-1 else
    contRx + 1 when falling_edge(clk);
    
-- Flanco de muestreo en el punto medio del bit
fmRx <= '1' when contRx = SAMPLE_POINT-1 else '0';

process(clk)
    variable cm: integer range 0 to 15;  -- Contador de muestras por bit
    variable cb: integer range 0 to 9;   -- Contador de bits
begin
    if falling_edge(clk) then
        if rst = '1' then
            cm := 0;
            cb := 0;
            dd <= '0';
            fe <= '0';
            BI <= '0';
        else
            if rd = '1' then
                dd <= '0';
            end if;
            
            if fmRx = '1' then
                if BI = '0' then
                    -- Buscando bit de inicio
                    if txd = '0' then 
                        BI <= '1';
                        cm := cm + 1;
                    end if;
                else
                    -- Recepción activa
                    if cm = 8 then
                        -- Muestrear en el punto medio
                        ttxd <= txd;
                        cm := cm + 1;
                    elsif cm = 15 then
                        -- Procesar bit muestreado
                        cm := 0;
                        case cb is
                            when 0 =>
                                -- Verificar bit de inicio
                                if ttxd = '0' then
                                    cb := cb + 1;
                                else
                                    BI <= '0';
                                end if;
                            when 1 to 8 =>
                                -- Recibir datos (8 bits)
                                cb := cb + 1;
                                tdrx <= ttxd & tdrx(7 downto 1);
                            when 9 =>
                                -- Verificar bit de stop
                                if ttxd = '1' then
                                    fe <= '0';
                                else
                                    fe <= '1';
                                end if;
                                drx <= tdrx;
                                dd <= '1';
                                BI <= '0';
                                cb := 0;
                            when others =>
                                null;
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