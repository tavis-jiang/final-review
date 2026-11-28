library ieee;
use ieee.std_logic_1164.all;
entity reg8_async_pattern is
    port (clk, force_pattern : in std_logic;
          d : in std_logic_vector(7 downto 0);
          q : out std_logic_vector(7 downto 0));
end entity reg8_async_pattern;
architecture rtl of reg8_async_pattern is
begin
    process(clk,force_pattern)
    begin
        if force_pattern='1' then
            q <= "10100100";
        elsif rising_edge(clk) then
            q <= d;
        end if;
    end process;
end architecture rtl;
