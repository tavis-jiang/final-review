library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity counter is
    generic (MAX : integer := 100);
    port (clock, reset : in std_logic;
          dout : out std_logic_vector(15 downto 0));
end entity counter;
architecture rtl of counter is
    signal count : unsigned(15 downto 0);
    signal upward : std_logic;
begin
    assert MAX>=0 and MAX<=65535
        report "MAX must fit the 16-bit nonnegative output" severity failure;
    process(clock)
    begin
        if rising_edge(clock) then
            if reset='1' then
                count <= (others=>'0');
                upward <= '1';
            elsif MAX=0 then
                count <= (others=>'0');
                upward <= '1';
            elsif upward='1' then
                if count=to_unsigned(MAX,16) then
                    count <= count-1;
                    upward <= '0';
                else
                    count <= count+1;
                end if;
            else
                if count=0 then
                    count <= to_unsigned(1,16);
                    upward <= '1';
                else
                    count <= count-1;
                end if;
            end if;
        end if;
    end process;
    dout <= std_logic_vector(count);
end architecture rtl;
