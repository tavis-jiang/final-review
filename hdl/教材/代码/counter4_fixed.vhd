library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity counter4_fixed is
    port (clk, rst, en : in std_logic;
          q : out std_logic_vector(3 downto 0));
end entity counter4_fixed;
architecture rtl of counter4_fixed is
    signal count : unsigned(3 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                count <= (others => '0');
            elsif en = '1' then
                count <= count + 1;
            end if;
        end if;
    end process;
    q <= std_logic_vector(count);
end architecture rtl;
