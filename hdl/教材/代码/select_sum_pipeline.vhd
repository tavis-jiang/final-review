library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity select_sum_pipeline is
    port(clk,rst,in_valid,sel: in std_logic;
         a,b,c,d: in std_logic_vector(7 downto 0);
         y: out std_logic_vector(8 downto 0); out_valid: out std_logic);
end entity;
architecture rtl of select_sum_pipeline is
    signal ab,cd: unsigned(8 downto 0);
    signal sel_q: std_logic;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst='1' then
                ab<=(others=>'0'); cd<=(others=>'0'); sel_q<='0'; out_valid<='0';
            else
                ab<=resize(unsigned(a),9)+resize(unsigned(b),9);
                cd<=resize(unsigned(c),9)+resize(unsigned(d),9);
                sel_q<=sel; out_valid<=in_valid;
            end if;
        end if;
    end process;
    y<=std_logic_vector(ab) when sel_q='0' else std_logic_vector(cd);
end architecture;
