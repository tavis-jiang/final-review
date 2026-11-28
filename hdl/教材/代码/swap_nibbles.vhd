library ieee;
use ieee.std_logic_1164.all;
entity swap_nibbles is
    port (d : in std_logic_vector(7 downto 0);
          q : out std_logic_vector(7 downto 0));
end entity swap_nibbles;
architecture rtl of swap_nibbles is
begin
    q <= d(3 downto 0) & d(7 downto 4);
end architecture rtl;
