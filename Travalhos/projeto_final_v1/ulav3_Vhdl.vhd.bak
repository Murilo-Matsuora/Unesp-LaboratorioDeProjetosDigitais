library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
--use IEEE.NUMERIC_STD_UNSIGNED.all;


entity ula is
        PORT (	A,B : IN std_logic_vector(31 downto 0);
					F: IN std_logic_vector(2 downto 0);
               Y : BUFFER std_logic_vector(31 downto 0);
					Zero : BUFFER std_logic);
end ula;


architecture behavior of ula is
begin
	process (A, B, F) begin
		case F is
			when "000" => Y <= A and B;
			when "001" => Y <= A or B;
			when "010" => Y <= A + B;
			--when "011" => Y <= ;
			when "100" => Y <= A and (not B);
			when "101" => Y <= A or (not B);
			when "110" => Y <= A - B;
			when "111" =>
				 if A < B then
                    Y <= "00000000000000000000000000000001";
             else
                    Y <= "00000000000000000000000000000000";
             end if;
			when others =>
                Y <= (others => '0');
		end case;
		
	end process;
	process(F, Zero) begin
		if Y = "00000000000000000000000000000000" then Zero <= '1';
		else Zero <= '0';
		end if;
	end process;
end behavior;