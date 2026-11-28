library ieee;
use ieee.std_logic_1164.all;
entity type_layout_demo is
    port (d : in std_logic_vector(15 downto 0);
          ready : in std_logic;
          hi, lo : out std_logic_vector(7 downto 0);
          valid_out : out std_logic);
end entity type_layout_demo;
architecture rtl of type_layout_demo is
    subtype byte_t is std_logic_vector(7 downto 0);
    type words_t is array(0 to 1) of byte_t;
    type packet_t is record
        valid : std_logic;
        data : words_t;
    end record;
    signal packet : packet_t;
begin
    packet.valid <= ready;
    packet.data(0) <= d(15 downto 8);
    packet.data(1) <= d(7 downto 0);
    hi <= packet.data(0);
    lo <= packet.data(1);
    valid_out <= packet.valid;
end architecture rtl;
