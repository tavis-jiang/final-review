library ieee;
use ieee.std_logic_1164.all;
entity tb_delta is end entity tb_delta;
architecture sim of tb_delta is
    signal a, b, c : std_logic := '0';
begin
    b <= a;
    c <= b;
    process
    begin
        wait for 10 ns;
        a <= '1';
        assert a = '0' report "a updated too early" severity failure;
        wait for 0 ns;
        assert a = '1' and b = '0' and c = '0'
            report "delta 1 mismatch" severity failure;
        wait for 0 ns;
        assert b = '1' and c = '0'
            report "delta 2 mismatch" severity failure;
        wait for 0 ns;
        assert c = '1' report "delta 3 mismatch" severity failure;
        report "PASS tb_delta" severity note;
        wait;
    end process;
end architecture sim;
