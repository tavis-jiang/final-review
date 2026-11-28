library ieee;
use ieee.std_logic_1164.all;
entity vote5_count is
    port (a : in std_logic_vector(4 downto 0);
          f, valid : out std_logic);
end entity vote5_count;
architecture rtl of vote5_count is
begin
    process(a)
        variable count : integer range 0 to 5;
        variable clean : boolean;
    begin
        count := 0;
        clean := true;
        for i in a'range loop
            if a(i)='1' then
                count := count+1;
            elsif a(i)/='0' then
                clean := false;
            end if;
        end loop;
        f <= '0';
        valid <= '0';
        if clean then
            valid <= '1';
            if count >= 3 then f <= '1'; end if;
        end if;
    end process;
end architecture rtl;
