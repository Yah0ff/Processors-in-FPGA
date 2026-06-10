library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_unsigned.ALL;

----------------------------------------------------------------------

entity UC_DATOS is
	Port (	DatoRx: in STD_LOGIC_VECTOR(7 downto 0);
			dato1: out STD_LOGIC_VECTOR(7 downto 0);
			DD: in std_logic;
			RD: out std_logic;
			dir: out STD_LOGIC_VECTOR(15 downto 0);
			bdato: out STD_LOGIC_VECTOR(31 downto 0);
			we: out std_logic;
			rst_Pi: out std_logic;
			rst: in std_logic;
			clk : in std_logic);
end UC_DATOS;

----------------------------------------------------------------------

architecture Behavioral of UC_DATOS is

signal TDD : std_logic;
signal dato : std_logic_vector(7 downto 0);
signal cont : std_logic_vector(7 downto 0); 
signal tdir : std_logic_vector(15 downto 0);
----------------------------------------------------------------------

begin

Process(clk)
variable edo: integer range 0 to 7;
variable edwr: integer range 0 to 3;

begin

	if falling_edge(clk) then
		if rst='1' then
			edo:=0;
			RD<='0';
			we<='0';
			rst_Pi<='1';
			TDD<='0';
			dato1 <= "01010101";
		else
			if TDD='0' then
				if DD ='1' then
					dato<=DatoRx;
					dato1<=DatoRx;
					RD<='1';
					TDD<='1';
				end if;
			else
				case edo is
					when 0=>
						RD<='0';
						TDD<='0';
						-- Ya no espera comando 0x30, directamente usa el dato recibido
						cont <= dato;  -- El primer dato es el número de datos (N)
						edo := 1;
						rst_Pi <= '1';
						
					when 1=>
						RD<='0';
						TDD<='0';
						-- Esperando dirección alta
						tdir(15 downto 8) <= dato;
						edo := 2;
						
					when 2=> 
						RD<='0';
						TDD<='0';
						-- Esperando dirección baja y formando dirección final
						tdir <= "00" & tdir(15 downto 8) & dato(7 downto 2);
						edo := 3;
						
					when 3=> 
						RD<='0';
						TDD<='0';
						-- Recibe byte 3 (MSB) del dato
						bdato(31 downto 24) <= dato;
						edo := 4;
						
					when 4=> 
						RD<='0';
						TDD<='0';
						-- Recibe byte 2 del dato
						bdato(23 downto 16) <= dato;
						edo := 5;
						
					when 5=> 
						RD<='0';
						TDD<='0';
						-- Recibe byte 1 del dato
						bdato(15 downto 8) <= dato;
						edo := 6;
						cont <= cont - 4;
						
					when 6=> 
						RD<='0';
						-- Recibe byte 0 (LSB) del dato y gestiona escritura
						bdato(7 downto 0) <= dato;
						case edwr is 
							when 0=>
								edwr := 1;
							when 1=>
								we <= '1';
								edwr := 2;
							when 2=>
								we <= '0';
								edwr := 3;
							when 3=>
								TDD <= '0';
								edwr := 0;
								if cont = "00000000" then
									edo := 0;  -- Terminó, vuelve a esperar nuevo bloque
									rst_Pi <= '0';
								else
									edo := 3;  -- Recibe siguiente dato
									tdir <= tdir + 1;  -- Incrementa dirección
								end if;
						end case;
						
					when others =>
						edo := 0;
						
				end case;
			end if;
		end if;
	end if;
	
	dir <= tdir;

end process;

end Behavioral;