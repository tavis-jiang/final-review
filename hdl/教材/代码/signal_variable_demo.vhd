library ieee;
use ieee.std_logic_1164.all;
entity signal_variable_demo is
    port (clk, rst, d : in std_logic; qs, qv : out std_logic);
end entity signal_variable_demo;
architecture rtl of signal_variable_demo is
    signal s : std_logic;
begin
    process(clk)
        variable v : std_logic;
    begin
        if rising_edge(clk) then
            if rst = '1' then
                s <= '0';
                qs <= '0';
                qv <= '0';
            else
                s <= d;
                qs <= s;
                v := d;
                qv <= v;
            end if;
        end if;
    end process;
end architecture rtl;
