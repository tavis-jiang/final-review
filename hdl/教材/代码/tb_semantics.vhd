library ieee;
use ieee.std_logic_1164.all;
entity tb_semantics is end entity tb_semantics;
architecture sim of tb_semantics is
    signal s, a : std_logic := '0';
    signal yi, yt, yr : std_logic := '0';
begin
    yi <= a after 2 ns;
    yt <= transport a after 2 ns;
    yr <= reject 500 ps inertial a after 2 ns;
    process
    begin
        wait for 5 ns;
        s <= '0'; wait for 0 ns;
        assert s'active and not s'event report "same-value transaction" severity failure;
        wait for 5 ns;
        s <= '1'; wait for 0 ns;
        assert s'event and s'last_value='0' and s'last_event=0 ns
            report "event attributes" severity failure;
        wait for 2 ns;
        assert s'last_event=2 ns report "last event elapsed" severity failure;
        s <= '1'; wait for 0 ns;
        assert s'active and not s'event and s'last_active=0 ns
            and s'last_event=2 ns report "active versus event" severity failure;
        wait for 8 ns; a <= '1';
        wait for 1 ns; a <= '0';
        wait for 1500 ps;
        assert yi='0' and yt='1' and yr='1' report "short pulse" severity failure;
        wait for 1 ns;
        assert yi='0' and yt='0' and yr='0' report "pulse ended" severity failure;
        wait for 6500 ps; a <= '1';
        wait for 3 ns;
        assert yi='1' and yt='1' and yr='1' report "long pulse passes" severity failure;
        a <= '0'; wait for 3 ns;
        assert yi='0' and yt='0' and yr='0' report "long pulse ended" severity failure;
        report "PASS tb_semantics" severity note;
        wait;
    end process;
end architecture sim;
