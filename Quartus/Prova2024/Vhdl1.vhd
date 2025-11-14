library IEEE;
using IEEE.LOGIC_STD.ALL;
using IEEE.STD_NUMERIC.ALL;

entity registrador is
	PORT(
		CLK: in std_logic;
		WD: in std_logic;
		WE: in std_logic_vector(7 downto 0);
		RD: out std_logic_vector(7 downto 0)
	);
end registrador;

architecture Behaviour of registrador is
	signal reg is std_logic_vector(7 downto 0) := (others => '0');

begin
		process(CLK)
		begin
			if rising_edge(CLK)
				if(WD = '1') then
					reg <= WE;
				end if;
			elsif falling_edge(CLK) then
				reg <= "00000000";
			end if;
		end process;
		
		RD <= reg;

end Behaviour;

