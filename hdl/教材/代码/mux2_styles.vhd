library ieee;
use ieee.std_logic_1164.all;
entity mux2_styles is
    port (a, b, sel : in std_logic;
          y_gate, y_cond, y_proc : out std_logic);
end entity mux2_styles;
architecture rtl of mux2_styles is
begin
    y_gate <= ((not sel) and a) or (sel and b);
    y_cond <= a when sel = '0' else b;
    process(a, b, sel)
    begin
        case sel is
            when '0' => y_proc <= a;
            when '1' => y_proc <= b;
            when others => y_proc <= '0';
        end case;
    end process;
end architecture rtl;
