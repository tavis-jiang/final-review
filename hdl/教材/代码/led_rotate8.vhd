library ieee;
use ieee.std_logic_1164.all;
entity led_rotate8 is
    port (clk, rst, load, step : in std_logic;
          pattern : in std_logic_vector(1 to 8);
          led : out std_logic_vector(1 to 8));
end entity led_rotate8;
architecture rtl of led_rotate8 is
    signal qi : std_logic_vector(1 to 8);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst='1' then qi <= (others=>'1');
            elsif load='1' then qi<=pattern;
            elsif step='1' then qi<=qi(2 to 8) & qi(1);
            end if;
        end if;
    end process;
    led<=qi;
end architecture rtl;
