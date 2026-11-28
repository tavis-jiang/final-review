library ieee;
use ieee.std_logic_1164.all;
entity seq101_valid is
    port (clk,rst,in_valid,x : in std_logic; hit : out std_logic);
end entity seq101_valid;
architecture rtl of seq101_valid is
    type state_t is (s0,s1,s10);
    signal state : state_t;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            hit<='0';
            if rst='1' then state<=s0;
            elsif in_valid='1' then
                case state is
                    when s0 => if x='1' then state<=s1; end if;
                    when s1 => if x='0' then state<=s10; end if;
                    when s10 =>
                        if x='1' then state<=s1;hit<='1';
                        else state<=s0;
                        end if;
                end case;
            end if;
        end if;
    end process;
end architecture rtl;
