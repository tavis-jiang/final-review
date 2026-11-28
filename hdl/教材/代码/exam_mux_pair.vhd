library ieee;
use ieee.std_logic_1164.all;
entity exam_mux_pair is
    port (a, b, c, d, s, x, y : in std_logic;
          f_short, f_chain : out std_logic);
end entity exam_mux_pair;
architecture rtl of exam_mux_pair is
begin
    f_short <= a when ((s='0') and (c='0')) or
                      ((s='1') and (d='0')) else b;
    process(a, b, c, d, x, y)
    begin
        if x='0' then
            f_chain <= a;
        elsif y='0' then
            f_chain <= c;
        else
            f_chain <= d;
        end if;
    end process;
end architecture rtl;
