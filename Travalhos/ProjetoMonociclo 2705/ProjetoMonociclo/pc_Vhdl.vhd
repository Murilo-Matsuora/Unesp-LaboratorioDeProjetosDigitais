library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pc is
	port(
		clk: in STD_LOGIC;
		pc_l : in STD_LOGIC_VECTOR(31 downto 0);
		pc : out STD_LOGIC_VECTOR(31 downto 0)
	);
end pc;

architecture behaviour of pc is
	signal pc_reg : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');  -- Inicializa com zero
begin

	process(clk)
	begin
		if rising_edge(clk) then
			pc_reg <= pc_l;
		end if;
	end process;

	pc <= pc_reg;

end behaviour;