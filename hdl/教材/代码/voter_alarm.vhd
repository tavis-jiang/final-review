library ieee;
use ieee.std_logic_1164.all;
entity voter_alarm is
    port (a, b, c, en, emergency : in std_logic; led_n : out std_logic);
end entity voter_alarm;
architecture rtl of voter_alarm is
    signal vote, alarm : std_logic;
begin
    vote <= (a and b) or (a and c) or (b and c);
    alarm <= emergency or (en and vote);
    led_n <= not alarm;
end architecture rtl;
