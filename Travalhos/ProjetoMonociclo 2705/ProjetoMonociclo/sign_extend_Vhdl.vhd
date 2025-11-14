library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity signExtend is
        PORT (	Instr : IN std_logic_vector(15 downto 0);
					SignImm: OUT std_logic_vector(31 downto 0)
					);
end signExtend;


architecture behavior of signExtend is
begin
	SignImm <= X"0000" & Instr when Instr (15) = '0' else X"ffff" & Instr;
end behavior;