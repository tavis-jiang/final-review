library ieee;
use ieee.std_logic_1164.all;
entity seq101_mealy is
    port (clk, rst, x : in std_logic; hit : out std_logic);
end entity seq101_mealy;
architecture rtl of seq101_mealy is
    type state_t is (s0, s1, s10);
    signal state, next_state : state_t;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                state <= s0;
            else
                state <= next_state;
            end if;
        end if;
    end process;
    process(state, x)
    begin
        next_state <= state;
        hit <= '0';
        case state is
            when s0 =>
                if x = '1' then next_state <= s1; end if;
            when s1 =>
                if x = '0' then next_state <= s10; end if;
            when s10 =>
                if x = '1' then
                    next_state <= s1;
                    hit <= '1';
                else
                    next_state <= s0;
                end if;
        end case;
    end process;
end architecture rtl;
