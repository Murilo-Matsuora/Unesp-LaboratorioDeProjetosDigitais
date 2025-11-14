library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity hex_decoder is
    Port (
        entrada : in  std_logic_vector(3 downto 0);
        saida   : out std_logic_vector(6 downto 0)  -- HEX[a-g]
    );
end hex_decoder;

architecture Behavioral of hex_decoder is
begin
    process(entrada)
    begin
        case entrada is
            when "0000" => saida <= "1000000"; -- 0
            when "0001" => saida <= "1111001"; -- 1
            when "0010" => saida <= "0100100"; -- 2
            when "0011" => saida <= "0110000"; -- 3
            when "0100" => saida <= "0011001"; -- 4
            when "0101" => saida <= "0010010"; -- 5
            when "0110" => saida <= "0000010"; -- 6
            when "0111" => saida <= "1111000"; -- 7
            when "1000" => saida <= "0000000"; -- 8
            when "1001" => saida <= "0010000"; -- 9
            when "1010" => saida <= "0001000"; -- A
            when "1011" => saida <= "0000011"; -- b
            when "1100" => saida <= "1000110"; -- C
            when "1101" => saida <= "0100001"; -- d
            when "1110" => saida <= "0000110"; -- E
            when "1111" => saida <= "0001110"; -- F
            when others => saida <= "1111111"; -- Apagado
        end case;
    end process;
end Behavioral;