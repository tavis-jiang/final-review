library ieee;
use ieee.std_logic_1164.all;
entity and_bank is
    generic (WIDTH : positive := 4);
    port (a, b : in std_logic_vector(WIDTH-1 downto 0);
          y : out std_logic_vector(WIDTH-1 downto 0));
end entity and_bank;
architecture structural of and_bank is
begin
    g: for i in 0 to WIDTH-1 generate
        u: entity work.and_gate(rtl)
            port map(a => a(i), b => b(i), y => y(i));
    end generate g;
end architecture structural;
