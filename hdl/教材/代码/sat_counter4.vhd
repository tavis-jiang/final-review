library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity sat_counter4 is
    port (clk, rst_n, ld, en : in std_logic;
          din : in std_logic_vector(3 downto 0);
          q : out std_logic_vector(3 downto 0));
end entity sat_counter4;
architecture rtl of sat_counter4 is
    signal count : unsigned(3 downto 0);
begin
    process(clk, rst_n)
    begin
        if rst_n = '0' then
            count <= (others => '0');
        elsif rising_edge(clk) then
            if ld = '1' then
                count <= unsigned(din);
            elsif en = '1' then
                if count /= 15 then
                    count <= count + 1;
                end if;
            end if;
        end if;
    end process;
    q <= std_logic_vector(count);
end architecture rtl;
