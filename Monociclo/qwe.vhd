----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    20:19:52 05/19/2026 
-- Design Name: 
-- Module Name:    qwe - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ExtractorShamt is
    Port (
        IM      : in  STD_LOGIC_VECTOR (31 downto 0);
        shamt   : out STD_LOGIC_VECTOR (31 downto 0)   -- 5 bits de shamt, resto 0
    );
end ExtractorShamt;

architecture Behavioral of ExtractorShamt is
begin
    shamt <= "0000000000000000000000000000" & IM(10 downto 7);
end Behavioral;