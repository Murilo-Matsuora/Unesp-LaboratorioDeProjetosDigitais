library IEEE; use IEEE.STD_LOGIC_1164.all;

entity mux is
	generic (width: integer := 32);
	port (s: in STD_LOGIC;
			d0, d1: in STD_LOGIC_VECTOR(width-1 downto 0);			
			y: out STD_LOGIC_VECTOR(width-1 downto 0));
end;

architecture behave of mux is
	begin
		y <= d0 when s = '0' else d1;
end;