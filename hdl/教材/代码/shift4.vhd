library ieee;
use ieee.std_logic_1164.all;
entity shift4 is
    port (clk, rst, en, sin : in std_logic;
          q : out std_logic_vector(3 downto 0));
end entity shift4;
architecture rtl of shift4 is
    signal q_i : std_logic_vector(3 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                q_i <= (others => '0');
            elsif en = '1' then
                q_i <= q_i(2 downto 0) & sin;
            end if;
        end if;
    end process;
    q <= q_i;
end architecture rtl;
