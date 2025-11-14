library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity banco_registradores is
    Port (
        CLK         : in  std_logic;
        WE3		     : in  std_logic;
        A1			  : in  std_logic_vector(4 downto 0);
        A2  		  : in  std_logic_vector(4 downto 0);
        A3			  : in  std_logic_vector(4 downto 0);
        WD3			  : in  std_logic_vector(31 downto 0);
        RD1	  		  : out std_logic_vector(31 downto 0);
        RD2			  : out std_logic_vector(31 downto 0)
    );
end banco_registradores;

architecture Behavioral of banco_registradores is
    type ramtype is array (0 to 31) of std_logic_vector(31 downto 0);
    signal mem : ramtype := (others => (others => '0'));
begin

    -- Escrita síncrona
    process(CLK)
    begin
        if rising_edge(CLK) then
            if WE3 = '1' then
                mem(to_integer(unsigned(A3))) <= WD3;
            end if;
        end if;
    end process;
	 
	 process(A1,A2)
	 begin
		if (to_integer(unsigned(A1)) = 0) then RD1 <= X"00000000";
			 --register 0 holds 0
			else RD1 <= mem(to_integer(unsigned(A1)));
		end if;
			if (to_integer(unsigned(A2)) = 0) then RD2 <= X"00000000";
			else RD2 <= mem(to_integer(unsigned(A2)));
		end if;
	end process;

end Behavioral;