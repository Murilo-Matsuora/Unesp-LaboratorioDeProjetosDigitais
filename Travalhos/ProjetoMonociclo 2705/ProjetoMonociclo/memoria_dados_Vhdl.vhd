library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.ALL; 

entity dmem is
	port (clk, we: in STD_LOGIC;
	a, wd: in STD_LOGIC_VECTOR (31 downto 0);
	rd: out STD_LOGIC_VECTOR (31 downto 0));
end;

architecture behave of dmem is
	type ramtype is array (63 downto 0) of STD_LOGIC_VECTOR
		(31 downto 0);
	signal mem: ramtype := (others => (others => '0'));
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if we = '1' then
                mem(to_integer(unsigned(a(5 downto 0)))) <= wd;
            end if;
            rd <= mem(to_integer(unsigned(a(5 downto 0))));
        end if;
    end process;
end behave;
