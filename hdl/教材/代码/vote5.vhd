library ieee;
use ieee.std_logic_1164.all;
entity vote5 is
    port (a : in std_logic_vector(4 downto 0); f : out std_logic);
end entity vote5;
architecture rtl of vote5 is
begin
    f <= (a(4) and a(3) and a(2)) or
         (a(4) and a(3) and a(1)) or
         (a(4) and a(3) and a(0)) or
         (a(4) and a(2) and a(1)) or
         (a(4) and a(2) and a(0)) or
         (a(4) and a(1) and a(0)) or
         (a(3) and a(2) and a(1)) or
         (a(3) and a(2) and a(0)) or
         (a(3) and a(1) and a(0)) or
         (a(2) and a(1) and a(0));
end architecture rtl;
