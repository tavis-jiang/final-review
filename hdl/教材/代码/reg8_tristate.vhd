library ieee;
use ieee.std_logic_1164.all;
entity reg8_tristate is
    port (clk, oe_n : in std_logic;
          data : in std_logic_vector(7 downto 0);
          qout : out std_logic_vector(7 downto 0));
end entity reg8_tristate;
architecture rtl of reg8_tristate is
    signal qi : std_logic_vector(7 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then qi<=data; end if;
    end process;
    qout <= qi when oe_n='0' else (others=>'Z');
end architecture rtl;
