library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity ud_counter8 is
    port (clk, rst, ld, en, up : in std_logic;
          din : in std_logic_vector(7 downto 0);
          q : out std_logic_vector(7 downto 0));
end entity ud_counter8;
architecture rtl of ud_counter8 is
    signal count : unsigned(7 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                count <= (others => '0');
            elsif ld = '1' then
                count <= unsigned(din);
            elsif en = '1' then
                if up = '1' then
                    count <= count + 1;
                else
                    count <= count - 1;
                end if;
            end if;
        end if;
    end process;
    q <= std_logic_vector(count);
end architecture rtl;
