library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity combinador is
	port(
		
		n1 : in STD_LOGIC_VECTOR(3 downto 0);
		n2 : in STD_LOGIC_VECTOR(27 downto 0);
		combinado : out STD_LOGIC_VECTOR(31 downto 0)
	);
end combinador;

architecture behaviour of combinador is
begin

	combinado <= n1 & n2;

end behaviour;