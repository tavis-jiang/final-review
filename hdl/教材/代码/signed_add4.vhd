library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity signed_add4 is
    port (a, b : in std_logic_vector(3 downto 0);
          sum_full : out std_logic_vector(4 downto 0);
          sum_low : out std_logic_vector(3 downto 0);
          overflow : out std_logic);
end entity signed_add4;
architecture rtl of signed_add4 is
    signal wide : signed(4 downto 0);
begin
    wide <= resize(signed(a),5) + resize(signed(b),5);
    sum_full <= std_logic_vector(wide);
    sum_low <= std_logic_vector(wide(3 downto 0));
    overflow <= (not (a(3) xor b(3))) and (a(3) xor wide(3));
end architecture rtl;
