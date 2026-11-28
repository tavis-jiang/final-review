library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity decade_counter is
    port (clk, rst, en : in std_logic;
          q : out std_logic_vector(3 downto 0));
end entity decade_counter;
architecture rtl of decade_counter is
    signal count : natural range 0 to 9;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                count <= 0;
            elsif en = '1' then
                if count = 9 then
                    count <= 0;
                else
                    count <= count + 1;
                end if;
            end if;
        end if;
    end process;
    q <= std_logic_vector(to_unsigned(count, 4));
end architecture rtl;
