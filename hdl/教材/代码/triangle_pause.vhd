library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity triangle_pause is
    generic (MAX : natural range 0 to 65535 := 70);
    port (clk,rst,en : in std_logic; q : out unsigned(15 downto 0));
end entity triangle_pause;
architecture rtl of triangle_pause is
    signal value : natural range 0 to MAX;
    signal up : boolean;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst='1' then value<=0;up<=true;
            elsif en='1' then
                if MAX=0 then value<=0;up<=true;
                elsif up then
                    if value=MAX then value<=MAX-1;up<=false;
                    else value<=value+1;
                    end if;
                else
                    if value=0 then value<=1;up<=true;
                    else value<=value-1;
                    end if;
                end if;
            end if;
        end if;
    end process;
    q<=to_unsigned(value,16);
end architecture rtl;
