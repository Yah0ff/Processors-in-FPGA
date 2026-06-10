library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity UnidadControl is
    Port ( IM      :in  STD_LOGIC_VECTOR (31 downto 26);
	        cero    :in  STD_LOGIC; 
			  IM_S    :in  STD_LOGIC_VECTOR (5 downto 0);
           Sel_rd  :out  STD_LOGIC; 
           Ar_wr   :out  STD_LOGIC;
           Op1     :out  STD_LOGIC;
           Op2     :out  STD_LOGIC_VECTOR (1 downto 0);
           Mem_wr  :out  STD_LOGIC;
			  PC_in   :out STD_LOGIC_VECTOR (1 downto 0);
			  ALU_ctr :out STD_LOGIC_VECTOR (3 downto 0);
           AR_data :out  STD_LOGIC);
end UnidadControl;

architecture Behavioral of UnidadCOntrol is
	signal auxL_A: STD_LOGIC;
	signal auxSL: STD_LOGIC;
	signal auxADDI: STD_LOGIC;
	signal auxADDIU: STD_LOGIC;
	signal auxORI: STD_LOGIC;
	signal auxLUI: STD_LOGIC;
	signal auxSW: STD_LOGIC;
	signal auxLW: STD_LOGIC;
	signal auxBEQ: STD_LOGIC;
	signal auxBNE: STD_LOGIC;
	signal auxJ: STD_LOGIC;
	
	signal BEQ_J: STD_LOGIC_VECTOR (1 downto 0);
	signal ALU_op: STD_LOGIC_VECTOR (2 downto 0);
	signal ALU00: STD_LOGIC;
		
begin
	Process(IM,IM_S)
		begin
		--asignacion de auxiliares (compuertas para indicar cada instruccion)
		-- BIEN
------
			auxSL <= not IM(31) and not IM(29) and not IM(28) and not IM(27) and not IM(26) 
         and (   (not IM_S(5) and not IM_S(4) and not IM_S(3) and not IM_S(2) and not IM_S(1) and not IM_S(0))   -- SLL
              or (not IM_S(5) and not IM_S(4) and not IM_S(3) and not IM_S(2) and     IM_S(1) and not IM_S(0))   -- SRL
              or (not IM_S(5) and not IM_S(4) and not IM_S(3) and not IM_S(2) and     IM_S(1) and     IM_S(0))); -- SRA
------		
		auxADDI  <= not IM(31)and  IM(29) and not IM(26); -- 0 X 1 X X 0
------		
		auxADDIU <= not IM(31)and  IM(29) and not IM(28)and IM(26); -- 0 X 1 0 X 1
------		
		auxORI   <= not IM(31)and  IM(29) and IM(28)and  not IM(27); -- 0 X 1 1 0 X
------		
		auxLUI   <= not IM(31)and  IM(29) and  IM(28)and IM(27) and IM(26); -- 0 X 1 1 1 1
------		
		auxLW    <= IM(31)and not IM(29); -- 1 X 0 X X X
		auxSW    <= IM(31)and IM(29); -- 1 X 1 X X X
------		
		auxBEQ   <= not IM(31)and not IM(29) and IM(28) and not IM(26); -- 0 X 0 1 X 0
		auxBNE   <= not IM(31) and not IM(29) and IM(28) and IM(26); -- 0 X 0 1 X 1
------		
		auxJ     <= not IM(31)and IM(27)and not IM(26); -- 0 X X X 1 0
		
		auxL_A <= not IM(31) and not IM(29) and not IM(28) and not IM(27) and not IM(26) 
                  and not (   (not IM_S(5) and not IM_S(4) and not IM_S(3) and not IM_S(2) and not IM_S(1) and not IM_S(0))   -- SLL
                           or (not IM_S(5) and not IM_S(4) and not IM_S(3) and not IM_S(2) and     IM_S(1) and not IM_S(0))   -- SRL
                           or (not IM_S(5) and not IM_S(4) and not IM_S(3) and not IM_S(2) and     IM_S(1) and     IM_S(0))); -- SRA
------
		end process;
			--BIEN
			--establece funciones para definir las salidas Sel_rd, Ar_wr, Op1, Op2, Mem_wr y AR_data
			Sel_rd  <= auxL_A;
			Ar_wr   <= not (auxSW or auxBEQ or auxBNE or auxJ); -- 1 1 1 1 1 1 1 0 0 0 0 || revisar || not (auxSW or auxBEQ or auxBNE or auxJ);
			Op1 <= auxSL or auxLUI;
			Op2(0)  <= auxADDI or auxADDIU or auxORI or auxLUI; -- 0 0 1 1 1 1 0 0 0 0 X
			Op2(1)  <= auxLW or auxSW; -- 0 0 0 0 0 0 1 1 0 0 X
			Mem_wr  <= auxSW; -- 0 0 0 0 0 0 0 1 0 0 X
			AR_data <= auxLW; -- 0 0 0 0 0 0 1 X X X 0
			
			--establece funciones auxiliares para definir la salidas de control de PC_in
			BEQ_J(0)  <= auxBEQ or auxJ; -- 1 cuando es BEQ, J
			BEQ_J(1)  <= auxBNE or auxJ; -- 1 cuando es BNE, J
			
			--establece funciones de control
			PC_in(0)   <= (BEQ_J(0) and BEQ_J(1)); -- 1 solo para la instrucciion J
			-- Cuando la bandera cero es 1, son iguales
			-- Cuando la bandera cero es 0, son diferentes
			PC_in(1)   <= (BEQ_J(0) and not BEQ_J(1) and cero) or (not BEQ_J(0) and BEQ_J(1) and not cero);

			--establece funciones auxiliares para definir la salidas de control de ALU_ctr
			ALU_op(0) <= auxADDI or auxADDIU or auxLW or auxSW; -- 1 cuando es ADDI, ADDIU, LW o SW
			ALU_op(1) <= auxORI or auxBEQ or auxBNE; -- 1 cuando es ORI, BEQ o BNE
			ALU_op(2) <= auxLUI or auxBEQ or auxBNE; -- 1 cuando es LUI, BEQ o BNE
			
			-- establece funciones de control
			ALU00      <= (not ALU_op(2) and not ALU_op(1) and not ALU_op(0));
			
			ALU_ctr(0) <= (ALU_op(2) and ALU_op(1) and not ALU_op(0)) -- BEQ/BNE
								or (ALU00 and IM_S(5) and not IM_S(3) and IM_S(1)) -- SUB
								or (ALU00 and IM_S(5) and IM_S(2) and not IM_S(1) and not IM_S(0)) -- AND
								or (ALU00 and not IM_S(5) and not IM_S(1)) -- SLL
								or (ALU00 and not IM_S(5) and IM_S(1)) ; -- SRL  y SRA
								
			ALU_ctr(1) <= (not ALU_op(2) and ALU_op(1) and not ALU_op(0)) -- ORI
								or (ALU00 and IM_S(5) and IM_S(2) and not IM_S(1) and not IM_S(0)) -- AND
								or (ALU00 and IM_S(5) and IM_S(2) and IM_S(0)) -- OR
								or (ALU00 and IM_S(5) and IM_S(3)) -- SLT
								or (ALU00 and not IM_S(5) and IM_S(1)) ; -- SRL y SRA
								
			ALU_ctr(2) <= (ALU_op(2) and not ALU_op(1) and not ALU_op(0)) -- LUI
								or (ALU00 and IM_S(5) and IM_S(3)) -- SLT
								or (ALU00 and not IM_S(5) and not IM_S(1)) -- SLL
								or (ALU00 and not IM_S(5) and IM_S(1)); -- SRL y SRA

			ALU_ctr(3) <= ALU00 and not IM_S(5) and IM_S(1) and IM_S(0); -- SRA			
end Behavioral;
