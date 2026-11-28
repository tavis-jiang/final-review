library ieee;
use ieee.std_logic_1164.all;
entity latch1 is
    port (d, en : in std_logic; q : out std_logic);
end entity latch1;
architecture rtl of latch1 is
begin
    process(d, en)
    begin
        if en = '1' then
            q <= d;
        end if;
    end process;
end architecture rtl;
