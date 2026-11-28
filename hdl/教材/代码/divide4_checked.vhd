library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity divide4_checked is
    port (a, b : in unsigned(3 downto 0);
          q, r : out unsigned(3 downto 0);
          err : out std_logic);
end entity;
architecture rtl of divide4_checked is
begin
    process(a, b)
        variable remainder_v : natural range 0 to 15;
        variable trial : natural range 0 to 120;
        variable quotient_v : unsigned(3 downto 0);
    begin
        remainder_v := to_integer(a);
        quotient_v := (others => '0');
        err <= '0';
        if b = 0 then
            err <= '1';
        else
            for i in 3 downto 0 loop
                trial := to_integer(b) * (2**i);
                if remainder_v >= trial then
                    remainder_v := remainder_v - trial;
                    quotient_v(i) := '1';
                end if;
            end loop;
        end if;
        q <= quotient_v;
        r <= to_unsigned(remainder_v, 4);
    end process;
end architecture;
