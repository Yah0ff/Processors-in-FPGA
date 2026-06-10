library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity U_Control is
    Port ( IM: in STD_LOGIC_VECTOR (31 downto 0);
			  IM_aux: in STD_LOGIC_VECTOR (31 downto 0);
           cero : in  STD_LOGIC;
			  clk : in  STD_LOGIC;
			  rst : in  STD_LOGIC;
           CE_PC : out STD_LOGIC;
           S_Addr : out  STD_LOGIC;
           WR_Mem : out  STD_LOGIC;
           CE_IR : out  STD_LOGIC;
           CE_MDR : out  STD_LOGIC;
           S_RF : out  STD_LOGIC;
           S_RD : out  STD_LOGIC;
           AR_Data : out  STD_LOGIC;
           WR_AR : out  STD_LOGIC;
           Ce_RA : out  STD_LOGIC;
           Ce_RB : out  STD_LOGIC;
           S_Op1 : out  STD_LOGIC;
           S_Op2 : out  STD_LOGIC_VECTOR (2 downto 0);
           CTR_ALU : out  STD_LOGIC_VECTOR (3 downto 0);
           CE_RALU : out  STD_LOGIC);
end U_Control;


architecture Behavioral of U_Control is

signal OP_P_aux: STD_LOGIC_VECTOR (31 downto 26);
signal OP_P: STD_LOGIC_VECTOR (31 downto 26);
signal OP_S: STD_LOGIC_VECTOR (5 downto 0);


begin
OP_P_aux <= IM_aux(31 downto 26);
OP_P<=IM(31 downto 26);
OP_S<=IM(5 downto 0);

 process (clk)
		variable edo: integer range 0 to 16;
	begin 
	 	if falling_edge (clk) then 
			if rst='1' then 
					edo := 0;
					CE_PC<='0';
					S_Addr<='0';
					WR_Mem<='0';
					CE_IR<='0';
					CE_MDR<='0';
					S_RF<='0';
					S_RD<='0';
					AR_Data<='0';
					WR_AR<='0';
					CE_RA<='0';
					CE_RB<='0';
					S_Op1<='0';
					S_Op2<="000";
					CTR_ALU<="0000";
					CE_RALU<='0';
			elsif rst='0' then
				case edo is 
					when 0 =>
						CE_PC<='0';
						S_Addr<='0';
						WR_Mem<='0';
						CE_IR<='1';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='X';
						S_Op2<="XXX";
						CTR_ALU<="XXXX";
						CE_RALU<='0';
						if OP_P_aux = "000010" then 
							edo:= 16;
						else 
							edo:=1;
						end if;
						
					when 1 =>
						CE_PC<='1';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						if OP_P = "000000" and OP_S(5)='0' then 
							S_RF<='1';
						else
							S_RF<='0';
						end if;
						
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='1';
						CE_RB<='1';
						S_Op1<='0';
						S_Op2<="001";
						CTR_ALU<="0000";
						CE_RALU<='0';
						
						if OP_P="000000" and OP_S(5)='1' then 
							edo:=2;
						elsif OP_P = "000000" and OP_S(5)='0' then 
							edo:=4;
						elsif (OP_P="001000" or OP_P="001001") then 
							edo:=5;
						elsif OP_P="001001" then
							edo:=7;
						elsif OP_P="001101" then 
							edo:=8;
						elsif OP_P="001111" then
							edo:=9;
						elsif OP_P="100011" or OP_P="101011" then
							edo:=10;
						elsif OP_P="000100" or OP_P="000101" then
							edo:=14;
						end if;
					
					when 2 =>
						CE_PC<='0';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='1';
						S_Op2<="000";
						CE_RALU<='1';
						if OP_S="100000" then 
							CTR_ALU<="0000";
							elsif OP_S="100010" then
							CTR_ALU<="0001";
							elsif OP_S="100100" then
							CTR_ALU<="0010";
							elsif OP_S="100101" then
							CTR_ALU<="0011";
							elsif OP_S="101010" then
							CTR_ALU<="0100";
							elsif OP_S="100001" then
							CTR_ALU<="0000";
							elsif OP_S="000000" then
							CTR_ALU<="0101";
							--elsif OP_S="000010" then
							--CTR_ALU<="1001";	
							elsif OP_S="100100" then
							CTR_ALU<="0010";
							--elsif OP_S="000001" then
							--CTR_ALU<="1001";
						end if;
						edo:=3;
						
					when 3 =>
						CE_PC<='0';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='0';
						AR_Data<='0';
						WR_AR<='1';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='X';
						S_Op2<="XXX";
						CTR_ALU<="XXXX";
						CE_RALU<='0';
						edo:=0;
					when 4 =>
						CE_PC<='0';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='1';
						S_Op2<="010";					
						CE_RALU<='1';
							if OP_S="100000" then 
							CTR_ALU<="0000";
							elsif OP_S="100010" then
							CTR_ALU<="0001";
							elsif OP_S="100100" then
							CTR_ALU<="0010";
							elsif OP_S="100101" then
							CTR_ALU<="0011";
							elsif OP_S="101010" then
							CTR_ALU<="0100";
							elsif OP_S="100001" then
							CTR_ALU<="0000";
							elsif OP_S="000000" then
							CTR_ALU<="0101";
							--elsif OP_S="000010" then
							--CTR_ALU<="1001";
							--elsif OP_S="000001" then
							--CTR_ALU<="1001";
							elsif OP_S="100100" then
							CTR_ALU<="0010";
						end if;
						edo:=3;
						
					when 5 =>
						CE_PC<='0';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='0';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='1';
						S_Op2<="010";
						CTR_ALU<="0000";
						CE_RALU<='1';
						edo:=6;
					
					when 6 =>
						CE_PC<='0';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='1';
						AR_Data<='0';
						WR_AR<='1';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='X';
						S_Op2<="XXX";
						CTR_ALU<="XXXX";					
						CE_RALU<='0';
						edo:=0;
					when 7 =>
						CE_PC<='0';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='1';
						S_Op2<="010";
						CTR_ALU<="0000";					
						CE_RALU<='1';
						edo:=6;
					when 8 =>
						CE_PC<='0';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='1';
						S_Op2<="010";
						CTR_ALU<="0100";					
						CE_RALU<='1';
						edo:=6;
					when 9 =>
						CE_PC<='0';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='X';
						S_Op2<="010";
						CTR_ALU<="1000";					
						CE_RALU<='1';
						edo:=6;
					when 10 =>
						CE_PC<='0';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='1';
						S_Op2<="100";
						CTR_ALU<="0000";					
						CE_RALU<='1';
						
						if OP_P(29)='0' then
							edo:=11;
						else
							edo:=13;
						end if;
					when 11 =>
						CE_PC<='0';
						S_Addr<='1';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='1';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='X';
						S_Op2<="XXX";
						CTR_ALU<="XXXX";					
						CE_RALU<='0';
						edo:=12;
						
					when 12=>
						CE_PC<='0';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='1';
						AR_Data<='1';
						WR_AR<='1';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='X';
						S_Op2<="XXX";
						CTR_ALU<="XXXX";					
						CE_RALU<='0';
						edo:=0;
					when 13=>
						CE_PC<='0';
						S_Addr<='1';
						WR_Mem<='1';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='0';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='X';
						S_Op2<="XXX";
						CTR_ALU<="XXXX";					
						CE_RALU<='0';
						edo:=0;

					when 14=>
						CE_PC<='0';
						S_Addr<='1';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='1';
						S_Op2<="000";    
						CTR_ALU<="0001";		
						CE_RALU<='0';
						if (cero = '1' and IM(26)='0') or (cero='0' and IM(26)='1') then
							edo:=15;
						elsif (cero = '0' and IM(26)='0') or (cero = '1' and IM(26)='1') then
							edo:=0;
						end if;
						
						when 15=>
						CE_PC<='1';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='0';
						S_Op2<="010";    
						CTR_ALU<="1001";		
						CE_RALU<='0';
						edo:=0;
						
						when 16=>
						CE_PC<='1';
						S_Addr<='X';
						WR_Mem<='0';
						CE_IR<='0';
						CE_MDR<='0';
						S_RF<='X';
						S_RD<='X';
						AR_Data<='X';
						WR_AR<='0';
						CE_RA<='0';
						CE_RB<='0';
						S_Op1<='0';
						S_Op2<="010";    
						CTR_ALU<="1010";		
						CE_RALU<='0';
						edo:=0;
				end case;
			end if ;
		end if;
		
end process ;



end Behavioral;