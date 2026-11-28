library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity add4_full is
    port (a, b : in std_logic_vector(3 downto 0);
          sum  : out std_logic_vector(4 downto 0);
          low4 : out std_logic_vector(3 downto 0);
          carry : out std_logic);
end entity add4_full;
architecture rtl of add4_full is
    signal sum_i : unsigned(4 downto 0);
begin
    sum_i <= resize(unsigned(a), 5) + resize(unsigned(b), 5);
    sum   <= std_logic_vector(sum_i);
    low4  <= std_logic_vector(sum_i(3 downto 0));
    carry <= sum_i(4);
end architecture rtl;
