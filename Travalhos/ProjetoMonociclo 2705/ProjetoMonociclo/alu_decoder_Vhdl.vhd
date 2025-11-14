library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;


entity aluDecoder is
        PORT (	ALUOp: IN std_logic_vector(1 downto 0);
					Funct: IN std_logic_vector(5 downto 0);
					alucontrol: OUT std_logic_vector(2 downto 0)
					
               );
end aluDecoder;


architecture behavior of aluDecoder is
begin
	process (ALUOp, Funct) begin
		case ALUOp is
		
			when "00" => alucontrol <= "010"; -- add pros tipo-i q usam adição
			when "01" => alucontrol <= "110"; -- sub pros tipo-i q usam subtração
			when others => case Funct is -- R-type instructions
				when "100000" => alucontrol <= "010"; -- add
				when "100010" => alucontrol <= "110"; -- sub
				when "100100" => alucontrol <= "000"; -- and
				when "100101" => alucontrol <= "001"; -- or
				when "101010" => alucontrol <= "111"; -- slt
				when others => alucontrol <= "---";
				end case;
		end case;		
	end process;

end behavior;