library ieee;
use ieee.std_logic_1164.all;
entity exam_latch is
    port (reset_n, enable_n, d, clk : in std_logic; q : out std_logic);
end entity exam_latch;
architecture model of exam_latch is
    signal qi : std_logic := '1'; -- Original exercise assumes Q initially 1.
begin
    process(reset_n, enable_n, d, clk)
    begin
        if reset_n='0' then
            qi <= '0';
        elsif (clk='1') and (enable_n='0') then
            qi <= d;
        end if;
    end process;
    q <= qi;
end architecture model;
