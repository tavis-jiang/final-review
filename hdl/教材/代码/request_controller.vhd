library ieee;
use ieee.std_logic_1164.all;
entity request_controller is
    port (clk, rst, req, ack : in std_logic;
          busy, finished : out std_logic);
end entity request_controller;
architecture rtl of request_controller is
    type state_t is (idle, pending);
    signal state, next_state : state_t;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then state <= idle;
            else state <= next_state;
            end if;
        end if;
    end process;
    process(state, req, ack)
    begin
        next_state <= state;
        busy <= '0'; finished <= '0';
        case state is
            when idle =>
                if req = '1' then next_state <= pending; end if;
            when pending =>
                busy <= '1';
                if ack = '1' then
                    finished <= '1';
                    next_state <= idle;
                end if;
        end case;
    end process;
end architecture rtl;
