library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
entity tb_add_file is end entity tb_add_file;
architecture sim of tb_add_file is
    signal a, b, low4 : std_logic_vector(3 downto 0) := (others => '0');
    signal sum : std_logic_vector(4 downto 0);
    signal carry : std_logic;
begin
    dut: entity work.add4_full(rtl)
        port map(a => a, b => b, sum => sum, low4 => low4, carry => carry);
    process
        file vectors : text open read_mode is "add_vectors.txt";
        variable line_in : line;
        variable av, bv, expected : integer;
        variable good : boolean;
    begin
        while not endfile(vectors) loop
            readline(vectors, line_in);
            read(line_in, av, good);
            assert good report "bad a field" severity failure;
            read(line_in, bv, good);
            assert good report "bad b field" severity failure;
            read(line_in, expected, good);
            assert good report "bad expected field" severity failure;
            assert av >= 0 and av <= 15 and bv >= 0 and bv <= 15
                and expected >= 0 and expected <= 30
                report "vector outside range" severity failure;
            a <= std_logic_vector(to_unsigned(av, 4));
            b <= std_logic_vector(to_unsigned(bv, 4));
            wait for 1 ns;
            assert sum = std_logic_vector(to_unsigned(expected, 5))
                report "file vector mismatch" severity failure;
        end loop;
        report "PASS tb_add_file" severity note;
        wait;
    end process;
end architecture sim;
