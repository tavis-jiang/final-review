library ieee;
use ieee.std_logic_1164.all;
entity exact2of4 is
    port (a : in std_logic_vector(3 downto 0); f : out std_logic);
end entity exact2of4;
architecture rtl of exact2of4 is
begin
    process(a)
        variable n : integer range 0 to 4;
    begin
        n := 0;
        for i in a'range loop
            if a(i)='1' then n:=n+1; end if;
        end loop;
        f <= '0';
        if n=2 then f<='1'; end if;
    end process;
end architecture rtl;
