library ieee;
use ieee.std_logic_1164.all;
entity arbiter2 is
    port (hi, lo : in std_logic;
          dh, dl : in std_logic_vector(7 downto 0);
          dout : out std_logic_vector(7 downto 0); valid : out std_logic);
end entity arbiter2;
architecture rtl of arbiter2 is
begin
    process(hi,lo,dh,dl)
    begin
        dout <= (others=>'0');
        valid <= '0';
        if hi='1' then
            dout <= dh;
            valid <= '1';
        elsif lo='1' then
            dout <= dl;
            valid <= '1';
        end if;
    end process;
end architecture rtl;
