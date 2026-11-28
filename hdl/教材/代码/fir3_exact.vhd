library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity fir3_exact is
    port (clk, rst, en : in std_logic;
          x : in signed(7 downto 0);
          y : out signed(9 downto 0));
end entity;
architecture rtl of fir3_exact is
    signal old1, old2 : signed(7 downto 0);
begin
    process(clk)
        variable total : signed(9 downto 0);
    begin
        if rising_edge(clk) then
            if rst = '1' then
                old1 <= (others => '0');
                old2 <= (others => '0');
                y <= (others => '0');
            elsif en = '1' then
                total := resize(x, 10)
                       + shift_left(resize(old1, 10), 1)
                       + resize(old2, 10);
                y <= total;
                old2 <= old1;
                old1 <= x;
            end if;
        end if;
    end process;
end architecture;
