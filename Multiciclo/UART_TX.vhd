library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
 
entity UART_TX is
  generic (
    g_CLKS_PER_BIT : integer := 10417     -- 100MHz / 9600 = 10417
    );
  port (
    i_Clk       : in  std_logic;
    i_TX_DV     : in  std_logic;
    i_TX_Data   : in  std_logic_vector(23 downto 0);  -- 24 bits de datos
    o_TX_Active : out std_logic;
    o_TX_Serial : out std_logic;
    o_TX_Done   : out std_logic
    );
end UART_TX;
 
 
architecture RTL of UART_TX is
 
  type t_SM_Main is (s_Idle, s_TX_Start_Bit, s_TX_Data_Bits,
                     s_TX_Stop_Bit, s_Cleanup);
  signal r_SM_Main : t_SM_Main := s_Idle;
 
  signal r_Clk_Count : integer range 0 to g_CLKS_PER_BIT-1 := 0;
  signal r_Bit_Index : integer range 0 to 7 := 0;  -- 8 Bits Total
  signal r_Byte_Index : integer range 0 to 2 := 0;  -- 3 bytes total (24 bits)
  signal r_TX_Data   : std_logic_vector(7 downto 0) := (others => '0');
  signal r_TX_Done   : std_logic := '0';
  signal r_TX_Active : std_logic := '0';
  
  -- Buffer para los 24 bits
  signal r_Data_Buffer : std_logic_vector(23 downto 0) := (others => '0');
  signal r_Sending     : std_logic := '0';
   
begin
 
  o_TX_Active <= r_TX_Active;
  o_TX_Done   <= r_TX_Done;
   
  p_UART_TX : process (i_Clk)
  begin
    if rising_edge(i_Clk) then
     
      case r_SM_Main is
 
        when s_Idle =>
          o_TX_Serial <= '1';         -- Drive Line High for Idle
          r_TX_Done   <= '0';
          r_TX_Active <= '0';
          r_Clk_Count <= 0;
          r_Bit_Index <= 0;
 
          if i_TX_DV = '1' and r_Sending = '0' then
            -- Cargar los 24 bits de datos
            r_Data_Buffer <= i_TX_Data;
            r_Byte_Index <= 0;
            r_Sending <= '1';
            r_SM_Main <= s_TX_Start_Bit;
          else
            r_SM_Main <= s_Idle;
          end if;
 
           
        -- Send out Start Bit. Start bit = 0
        when s_TX_Start_Bit =>
          r_TX_Active <= '1';
          o_TX_Serial <= '0';
 
          -- Wait g_CLKS_PER_BIT-1 clock cycles for start bit to finish
          if r_Clk_Count < g_CLKS_PER_BIT-1 then
            r_Clk_Count <= r_Clk_Count + 1;
            r_SM_Main   <= s_TX_Start_Bit;
          else
            r_Clk_Count <= 0;
            -- Seleccionar el byte actual según el índice
            case r_Byte_Index is
              when 0 => r_TX_Data <= r_Data_Buffer(23 downto 16);  -- Byte alto
              when 1 => r_TX_Data <= r_Data_Buffer(15 downto 8);   -- Byte medio
              when 2 => r_TX_Data <= r_Data_Buffer(7 downto 0);    -- Byte bajo
              when others => r_TX_Data <= (others => '0');
            end case;
            r_SM_Main   <= s_TX_Data_Bits;
          end if;
 
           
        -- Wait g_CLKS_PER_BIT-1 clock cycles for data bits to finish          
        when s_TX_Data_Bits =>
          o_TX_Serial <= r_TX_Data(r_Bit_Index);
           
          if r_Clk_Count < g_CLKS_PER_BIT-1 then
            r_Clk_Count <= r_Clk_Count + 1;
            r_SM_Main   <= s_TX_Data_Bits;
          else
            r_Clk_Count <= 0;
             
            -- Check if we have sent out all bits
            if r_Bit_Index < 7 then
              r_Bit_Index <= r_Bit_Index + 1;
              r_SM_Main   <= s_TX_Data_Bits;
            else
              r_Bit_Index <= 0;
              r_SM_Main   <= s_TX_Stop_Bit;
            end if;
          end if;
 
 
        -- Send out Stop bit.  Stop bit = 1
        when s_TX_Stop_Bit =>
          o_TX_Serial <= '1';
 
          -- Wait g_CLKS_PER_BIT-1 clock cycles for Stop bit to finish
          if r_Clk_Count < g_CLKS_PER_BIT-1 then
            r_Clk_Count <= r_Clk_Count + 1;
            r_SM_Main   <= s_TX_Stop_Bit;
          else
            r_TX_Done   <= '1';
            r_Clk_Count <= 0;
            r_SM_Main   <= s_Cleanup;
          end if;
 
                   
        -- Stay here 1 clock
        when s_Cleanup =>
          r_TX_Active <= '0';
          r_TX_Done   <= '1';
          
          -- Verificar si hay más bytes por enviar
          if r_Byte_Index = 2 then
            r_Sending <= '0';
            r_Byte_Index <= 0;
            r_SM_Main <= s_Idle;
          else
            r_Byte_Index <= r_Byte_Index + 1;
            r_SM_Main <= s_TX_Start_Bit;
          end if;
           
             
        when others =>
          r_SM_Main <= s_Idle;
 
      end case;
    end if;
  end process p_UART_TX;
   
end RTL;