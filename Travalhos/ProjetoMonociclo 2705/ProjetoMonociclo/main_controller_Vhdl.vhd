library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
--use IEEE.NUMERIC_STD_UNSIGNED.all;


entity mainController is
        PORT (	Op : IN std_logic_vector(5 downto 0);
					MemtoReg, MemWrite, Branch: OUT std_logic;
					ALUSrc, RegDst, RegWrite, jump: OUT std_logic;
					ALUOp: OUT std_logic_vector(1 downto 0)
               );
end mainController;


architecture behavior of mainController is
	signal controls: STD_LOGIC_VECTOR(8 downto 0);
begin
	process (Op) begin
		case Op is
			when "000000" => controls <= "110000010"; -- R-type
			when "100011" => controls <= "101001000"; -- LW
			when "101011" => controls <= "001010000"; -- SW
			when "000100" => controls <= "000100001"; -- BEQ
			when "001000" => controls <= "101000000"; -- ADDI
			when "000010" => controls <= "000000100"; -- J
			when others => controls <= "---------"; -- illegal op
		end case;
	end process;
	
	RegWrite <= controls(8);
	RegDst <= controls(7);
	ALUSrc <= controls(6);
	Branch <= controls(5);
	MemWrite <= controls(4);
	MemtoReg <= controls(3);
	jump <= controls(2);
	ALUOp <= controls(1 downto 0);
	
end behavior;