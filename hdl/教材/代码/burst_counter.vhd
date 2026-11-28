library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity burst_counter is
    port (clk, rst, start, en : in std_logic;
          length : in std_logic_vector(3 downto 0);
          q : out std_logic_vector(3 downto 0);
          busy, done : out std_logic);
end entity burst_counter;
architecture rtl of burst_counter is
    type state_t is (idle, run);
    signal state : state_t;
    signal count, goal : unsigned(3 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                state <= idle;
                count <= (others => '0'); goal <= (others => '0');
                done <= '0';
            else
                done <= '0';
                case state is
                    when idle =>
                        if start = '1' then
                            count <= (others => '0');
                            goal <= unsigned(length);
                            if unsigned(length) = 0 then
                                done <= '1';
                            else
                                state <= run;
                            end if;
                        end if;
                    when run =>
                        if en = '1' then
                            count <= count + 1;
                            if count = goal - 1 then
                                state <= idle;
                                done <= '1';
                            end if;
                        end if;
                end case;
            end if;
        end if;
    end process;
    q <= std_logic_vector(count);
    busy <= '1' when state = run else '0';
end architecture rtl;
