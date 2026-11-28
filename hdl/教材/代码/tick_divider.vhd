library ieee;
use ieee.std_logic_1164.all;
entity tick_divider is
    generic (DIVISOR : positive := 4);
    port (clk, rst : in std_logic; tick : out std_logic);
end entity tick_divider;
architecture rtl of tick_divider is
    signal count : natural range 0 to DIVISOR-1;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                count <= 0;
                tick <= '0';
            else
                tick <= '0';
                if count = DIVISOR-1 then
                    count <= 0;
                    tick <= '1';
                else
                    count <= count + 1;
                end if;
            end if;
        end if;
    end process;
end architecture rtl;
