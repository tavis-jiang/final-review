library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity range_sum4 is
    port (a, b : in std_logic_vector(3 downto 0);
          sum_full : out std_logic_vector(4 downto 0);
          ok : out std_logic);
end entity range_sum4;
architecture rtl of range_sum4 is
    signal wide : signed(4 downto 0);
begin
    wide <= resize(signed(a),5) + resize(signed(b),5);
    sum_full <= std_logic_vector(wide);
    ok <= '1' when (wide >= 0) and (wide <= 9) else '0';
end architecture rtl;
