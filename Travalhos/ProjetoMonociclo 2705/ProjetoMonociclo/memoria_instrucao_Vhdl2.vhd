library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity imem is
	port(
		a : in STD_LOGIC_VECTOR(5 downto 0);
		rd : out STD_LOGIC_VECTOR(31 downto 0)
	);
end imem;

architecture behaviour of imem is
	type ramtype is array (0 to 63) of STD_LOGIC_VECTOR(31 downto 0);
--	signal mem : ramtype;
	signal mem : ramtype := (
		0 => X"20080005",  -- Instrução 1
		1 => X"2009000A",  -- Instrução 2
		2 => X"01095020",
		3 => X"012A5822",
		4 => X"01095824",
		5 => X"01095825",
		6 => X"0109502A",
		7 => X"11090003",
		8 => X"2008000A",
		9 => X"11090001",
		10 => X"20080001",
		11 => X"08000000",
		others => (X"00000000")
	);
	signal instr : integer;
begin
	instr <= (to_integer(unsigned(a(5 downto 0))) * 8) / 32; 
	rd <= mem(instr);
--	rd <= X"21090002";

end behaviour;