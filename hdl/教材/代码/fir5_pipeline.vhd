library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity fir5_pipeline is
    generic(C0:natural range 0 to 255:=1; C1:natural range 0 to 255:=2;
            C2:natural range 0 to 255:=3; C3:natural range 0 to 255:=2;
            C4:natural range 0 to 255:=1);
    port(clk,rst,in_valid: in std_logic; x: in std_logic_vector(7 downto 0);
         y: out std_logic_vector(18 downto 0); out_valid: out std_logic);
end entity;
architecture rtl of fir5_pipeline is
    type hist_t is array(1 to 4) of unsigned(7 downto 0);
    type prod_t is array(0 to 4) of unsigned(15 downto 0);
    signal h: hist_t;
    signal p: prod_t;
    signal v: std_logic;
begin
    process(clk)
        variable s01,s23: unsigned(16 downto 0);
        variable s03: unsigned(17 downto 0);
    begin
        if rising_edge(clk) then
            if rst='1' then
                h<=(others=>(others=>'0')); p<=(others=>(others=>'0'));
                v<='0'; out_valid<='0'; y<=(others=>'0');
            else
                v<=in_valid; out_valid<=v;
                if in_valid='1' then
                    h(1)<=unsigned(x);
                    for i in 2 to 4 loop h(i)<=h(i-1); end loop;
                    p(0)<=unsigned(x)*to_unsigned(C0,8);
                    p(1)<=h(1)*to_unsigned(C1,8);
                    p(2)<=h(2)*to_unsigned(C2,8);
                    p(3)<=h(3)*to_unsigned(C3,8);
                    p(4)<=h(4)*to_unsigned(C4,8);
                end if;
                s01:=resize(p(0),17)+resize(p(1),17);
                s23:=resize(p(2),17)+resize(p(3),17);
                s03:=resize(s01,18)+resize(s23,18);
                y<=std_logic_vector(resize(s03,19)+resize(p(4),19));
            end if;
        end if;
    end process;
end architecture;
