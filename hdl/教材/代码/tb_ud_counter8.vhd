library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity tb_ud_counter8 is end entity tb_ud_counter8;
architecture sim of tb_ud_counter8 is
    signal clk : std_logic := '0';
    signal rst, ld, en, up : std_logic := '0';
    signal din, q : std_logic_vector(7 downto 0) := (others => '0');
    signal done : boolean := false;
begin
    dut: entity work.ud_counter8(rtl)
        port map(clk => clk, rst => rst, ld => ld, en => en,
                 up => up, din => din, q => q);
    clock_gen: process
    begin
        while not done loop
            clk <= '0'; wait for 5 ns;
            clk <= '1'; wait for 5 ns;
        end loop;
        wait;
    end process;
    stimulus: process
        procedure check(constant expected : natural) is
        begin
            wait until rising_edge(clk);
            wait for 1 ns;
            assert q = std_logic_vector(to_unsigned(expected, 8))
                report "counter value mismatch" severity failure;
        end procedure;
    begin
        rst <= '1'; ld <= '1'; en <= '1'; din <= x"C8";
        check(0);
        wait until falling_edge(clk);
        rst <= '0'; ld <= '1'; en <= '0'; din <= x"FE";
        check(254);
        wait until falling_edge(clk);
        ld <= '0'; en <= '1'; up <= '1';
        check(255);
        check(0);
        wait until falling_edge(clk);
        up <= '0';
        check(255);
        wait until falling_edge(clk);
        en <= '0';
        check(255);
        done <= true;
        report "PASS tb_ud_counter8" severity note;
        wait;
    end process;
end architecture sim;
