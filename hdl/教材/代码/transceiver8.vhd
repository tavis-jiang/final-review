library ieee;
use ieee.std_logic_1164.all;
entity transceiver8 is
    port (a, b : inout std_logic_vector(7 downto 0);
          dir, gbar : in std_logic);
end entity transceiver8;
architecture rtl of transceiver8 is
begin
    a <= b when (gbar='0') and (dir='0') else (others=>'Z');
    b <= a when (gbar='0') and (dir='1') else (others=>'Z');
end architecture rtl;
