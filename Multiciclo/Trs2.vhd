library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Serializador is
    Port ( clk        : in  STD_LOGIC;
           enable     : in  STD_LOGIC;
           data_in    : in  STD_LOGIC_VECTOR (23 downto 0);
           serial_out : out STD_LOGIC);
end Serializador;

architecture Behavioral of Serializador is
    constant BAUD_DIVIDER : integer := 10417;  -- 100MHz / 9600
    type state_type is (idle, start_bit, data_bits, stop_bit);
    
    signal uart_state     : state_type := idle;
    signal clk_counter    : integer range 0 to BAUD_DIVIDER - 1;
    signal tick           : STD_LOGIC;
    
    signal data_24bits    : STD_LOGIC_VECTOR(23 downto 0);
    signal byte_counter   : integer range 0 to 2;
    signal current_byte   : STD_LOGIC_VECTOR(7 downto 0);
    signal bit_index      : integer range 0 to 7;
    signal sending        : STD_LOGIC := '0';
    signal enable_prev    : STD_LOGIC := '0';
    
begin

-- Generador de tick
process(clk)
begin
    if rising_edge(clk) then
        if clk_counter = BAUD_DIVIDER - 1 then
            clk_counter <= 0;
            tick <= '1';
        else
            clk_counter <= clk_counter + 1;
            tick <= '0';
        end if;
    end if;
end process;

-- Máquina UART
process(clk)
begin
    if rising_edge(clk) then
        if tick = '1' then
            -- Detectar flanco de enable
            if enable = '1' and enable_prev = '0' then
                data_24bits <= data_in;
                byte_counter <= 0;
                sending <= '1';
            end if;
            enable_prev <= enable;
            
            if sending = '1' then
                case uart_state is
                    when idle =>
                        serial_out <= '0';  -- START bit
                        uart_state <= start_bit;
                    
                    when start_bit =>
                        -- Seleccionar byte según contador
                        case byte_counter is
                            when 0 => current_byte <= data_24bits(23 downto 16);
                            when 1 => current_byte <= data_24bits(15 downto 8);
                            when 2 => current_byte <= data_24bits(7 downto 0);
                        end case;
                        bit_index <= 0;
                        uart_state <= data_bits;
                    
                    when data_bits =>
                        serial_out <= current_byte(bit_index);  -- LSB primero
                        if bit_index = 7 then
                            uart_state <= stop_bit;
                        else
                            bit_index <= bit_index + 1;
                        end if;
                    
                    when stop_bit =>
                        serial_out <= '1';  -- STOP bit
                        uart_state <= idle;
                        if byte_counter = 2 then
                            sending <= '0';
                        else
                            byte_counter <= byte_counter + 1;
                        end if;
                        
                end case;
            else
                serial_out <= '1';  -- Línea en reposo
                uart_state <= idle;
            end if;
        end if;
    end if;
end process;

end Behavioral;