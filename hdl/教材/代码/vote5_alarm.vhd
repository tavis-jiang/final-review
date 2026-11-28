library ieee;
use ieee.std_logic_1164.all;
entity vote5_alarm is
    port (a : in std_logic_vector(4 downto 0);
          en, key_n : in std_logic; led_n : out std_logic);
end entity vote5_alarm;
architecture rtl of vote5_alarm is
    signal vote : std_logic;
begin
    u_vote : entity work.vote5(rtl) port map(a => a, f => vote);
    led_n <= key_n and not (en and vote);
end architecture rtl;
