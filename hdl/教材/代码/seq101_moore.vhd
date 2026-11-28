library ieee;
use ieee.std_logic_1164.all;
entity seq101_moore is
    port (clk, rst, x : in std_logic; hit : out std_logic);
end entity seq101_moore;
architecture rtl of seq101_moore is
    type state_t is (s0, s1, s10, s101);
    signal state, next_state : state_t;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then state <= s0;
            else state <= next_state;
            end if;
        end if;
    end process;
    process(state, x)
    begin
        next_state <= state;
        case state is
            when s0 =>
                if x = '1' then next_state <= s1; end if;
            when s1 =>
                if x = '0' then next_state <= s10; end if;
            when s10 =>
                if x = '1' then next_state <= s101;
                else next_state <= s0;
                end if;
            when s101 =>
                if x = '0' then next_state <= s10;
                else next_state <= s1;
                end if;
        end case;
    end process;
    hit <= '1' when state = s101 else '0';
end architecture rtl;
