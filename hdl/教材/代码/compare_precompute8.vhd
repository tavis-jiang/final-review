library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity compare_precompute8 is
    port(a,b: in std_logic_vector(7 downto 0); lt24: out std_logic);
end entity;
architecture rtl of compare_precompute8 is
begin
    process(a,b)
        variable ub, threshold: unsigned(7 downto 0);
    begin
        ub := unsigned(b);
        lt24 <= '0';
        if ub < to_unsigned(24,8) then
            threshold := to_unsigned(24,8)-ub;
            if unsigned(a) < threshold then lt24 <= '1'; end if;
        end if;
    end process;
end architecture;
