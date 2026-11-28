library ieee;
use ieee.std_logic_1164.all;
entity mux_independent is
    port (a,b,c,d,x,y,z : in std_logic; f : out std_logic);
end entity mux_independent;
architecture rtl of mux_independent is
begin
    process(a,b,c,d,x,y,z)
    begin
        f <= '0';
        if x='0' then
            f <= a;
        elsif x='1' then
            if y='1' then f<=d;
            elsif y='0' then
                if z='0' then f<=b;
                elsif z='1' then f<=c;
                end if;
            end if;
        end if;
    end process;
end architecture rtl;
