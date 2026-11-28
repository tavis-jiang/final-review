library ieee;
use ieee.std_logic_1164.all;
entity reg8_sync is
    port (clk, rst, en : in std_logic;
          d : in std_logic_vector(7 downto 0);
          q : out std_logic_vector(7 downto 0));
end entity reg8_sync;
architecture rtl of reg8_sync is
    signal q_i : std_logic_vector(7 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                q_i <= (others => '0');
            elsif en = '1' then
                q_i <= d;
            end if;
        end if;
    end process;
    q <= q_i;
end architecture rtl;
