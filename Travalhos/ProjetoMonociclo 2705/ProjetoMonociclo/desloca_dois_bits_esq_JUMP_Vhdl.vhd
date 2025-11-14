library IEEE; use IEEE.STD_LOGIC_1164.all;

entity deslocaDoisBitsEsqJump is
	generic (width: integer := 32);
	port (entrada: in STD_LOGIC_VECTOR(width-3 downto 0);
			saida: out STD_LOGIC_VECTOR(width-1 downto 0));
end;

architecture behave of deslocaDoisBitsEsqJump is
	begin
		saida(width-1 downto 0) <= entrada(width-3 downto 0) & "00";
end;
