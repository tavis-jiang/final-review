library ieee;
use ieee.std_logic_1164.all;
entity vote5_sampled is
    port (clk,rst,en : in std_logic;
          v : in std_logic_vector(4 downto 0);
          approve : out std_logic);
end entity vote5_sampled;
architecture rtl of vote5_sampled is
begin
    process(clk)
        variable n : natural range 0 to 5;
    begin
        if rising_edge(clk) then
            if rst='1' then approve<='0';
            elsif en='1' then
                n:=0;
                for i in v'range loop
                    if v(i)='1' then n:=n+1; end if;
                end loop;
                if n>=3 then approve<='1'; else approve<='0'; end if;
            end if;
        end if;
    end process;
end architecture rtl;
