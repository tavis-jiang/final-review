library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity sumprod2 is
    port (clk, rst, en : in std_logic;
          a,b,c,d : in unsigned(7 downto 0);
          q : out unsigned(16 downto 0));
end entity sumprod2;
architecture rtl of sumprod2 is
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst='1' then q <= (others=>'0');
            elsif en='1' then
                q <= resize(a*b,17) + resize(c*d,17);
            end if;
        end if;
    end process;
end architecture rtl;
