library ieee;
use ieee.std_logic_1164.all;
entity and_reduce is
    generic (WIDTH : positive := 4);
    port (x : in std_logic_vector(WIDTH-1 downto 0); y : out std_logic);
end entity and_reduce;
architecture rtl of and_reduce is
begin
    process(x)
        variable temp : std_logic;
    begin
        temp := '1';
        for i in x'range loop
            temp := temp and x(i);
        end loop;
        y <= temp;
    end process;
end architecture rtl;
