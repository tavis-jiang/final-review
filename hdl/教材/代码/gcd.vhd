library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity gcd is
    port (clock,new_input : in std_logic;
          a,b : in unsigned(15 downto 0);
          result : out unsigned(15 downto 0) := to_unsigned(0,16);
          busy : out std_logic);
end entity gcd;
architecture rtl of gcd is
    signal x,y : unsigned(15 downto 0) := (others=>'0');
    signal running : std_logic := '0';
begin
    busy<=running;
    process(clock)
    begin
        if rising_edge(clock) then
            if new_input='1' then
                if a=0 then result<=b;running<='0';
                elsif b=0 then result<=a;running<='0';
                else x<=a;y<=b;running<='1';
                end if;
            elsif running='1' then
                if x=y then result<=x;running<='0';
                elsif x>y then x<=x-y;
                else y<=y-x;
                end if;
            end if;
        end if;
    end process;
end architecture rtl;
