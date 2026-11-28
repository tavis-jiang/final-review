library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity sync_ram16x8 is
    port (clk, en, we : in std_logic;
          addr : in std_logic_vector(3 downto 0);
          din : in std_logic_vector(7 downto 0);
          q : out std_logic_vector(7 downto 0));
end entity sync_ram16x8;
architecture rtl of sync_ram16x8 is
    type ram_t is array (0 to 15) of std_logic_vector(7 downto 0);
    signal ram : ram_t;
begin
    process(clk)
        variable index : natural range 0 to 15;
    begin
        if rising_edge(clk) then
            if en = '1' then
                index := to_integer(unsigned(addr));
                if we = '1' then
                    ram(index) <= din;
                end if;
                q <= ram(index);
            end if;
        end if;
    end process;
end architecture rtl;
