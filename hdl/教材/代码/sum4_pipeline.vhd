library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity sum4_pipeline is
    port (clk, rst, in_valid : in std_logic;
          a, b, c, d : in std_logic_vector(7 downto 0);
          y : out std_logic_vector(9 downto 0);
          out_valid : out std_logic);
end entity sum4_pipeline;
architecture rtl of sum4_pipeline is
    signal ab, cd : unsigned(8 downto 0);
    signal y_i : unsigned(9 downto 0);
    signal v1 : std_logic;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                ab <= (others => '0'); cd <= (others => '0');
                y_i <= (others => '0');
                v1 <= '0'; out_valid <= '0';
            else
                ab <= resize(unsigned(a), 9) + resize(unsigned(b), 9);
                cd <= resize(unsigned(c), 9) + resize(unsigned(d), 9);
                y_i <= resize(ab, 10) + resize(cd, 10);
                v1 <= in_valid;
                out_valid <= v1;
            end if;
        end if;
    end process;
    y <= std_logic_vector(y_i);
end architecture rtl;
