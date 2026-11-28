library ieee;
use ieee.std_logic_1164.all;
entity decoder2 is
    port (sel : in std_logic_vector(1 downto 0);
          en : in std_logic;
          y : out std_logic_vector(3 downto 0));
end entity decoder2;
architecture rtl of decoder2 is
begin
    process(sel, en)
    begin
        y <= "0000";
        if en = '1' then
            case sel is
                when "00" => y <= "0001";
                when "01" => y <= "0010";
                when "10" => y <= "0100";
                when "11" => y <= "1000";
                when others => y <= "0000";
            end case;
        end if;
    end process;
end architecture rtl;
