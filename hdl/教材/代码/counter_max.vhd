library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity counter_max is
    generic (MAX : integer := 100);
    port (clock, reset : in std_logic;
          dout : out std_logic_vector(15 downto 0));
end entity counter_max;
architecture rtl of counter_max is
    signal count : unsigned(15 downto 0);
begin
    assert MAX>=0 and MAX<=65535 report "MAX out of range" severity failure;
    process(clock)
    begin
        if rising_edge(clock) then
            if reset='1' then count <= (others=>'0');
            elsif count=to_unsigned(MAX,16) then count <= (others=>'0');
            else count <= count+1;
            end if;
        end if;
    end process;
    dout<=std_logic_vector(count);
end architecture rtl;
