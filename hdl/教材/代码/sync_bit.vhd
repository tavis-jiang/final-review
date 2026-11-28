library ieee;
use ieee.std_logic_1164.all;
entity sync_bit is
    port (clk_dst, rst_dst, async_in : in std_logic;
          sync_out : out std_logic);
end entity sync_bit;
architecture rtl of sync_bit is
    signal meta, synced : std_logic;
begin
    process(clk_dst)
    begin
        if rising_edge(clk_dst) then
            if rst_dst = '1' then
                meta <= '0'; synced <= '0';
            else
                meta <= async_in;
                synced <= meta;
            end if;
        end if;
    end process;
    sync_out <= synced;
end architecture rtl;
