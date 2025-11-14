library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity registrador is 
    Port (
        CLK  : in  std_logic;
        WE3  : in  std_logic;
        WD3  : in  std_logic_vector(31 downto 0);
        RD   : out std_logic_vector(31 downto 0)
    );
end registrador; 

architecture Behavioral of registrador is 
    signal reg : std_logic_vector(31 downto 0) := (others => '0');
begin

    process(CLK)
    begin
        if rising_edge(CLK) then
            if WE3 = '1' then
                reg <= WD3;
            end if;
        elsif falling_edge(CLK) then
            reg <= (others => '0');
        end if;
    end process;

    RD <= reg; -- saída contínua (fora do processo)

end Behavioral;