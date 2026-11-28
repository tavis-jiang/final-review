library ieee;
use ieee.std_logic_1164.all;
entity full_adder1 is
    port (a, b, ci : in std_logic; s, co : out std_logic);
end entity full_adder1;
architecture rtl of full_adder1 is
begin
    s <= a xor b xor ci;
    co <= (a and b) or (a and ci) or (b and ci);
end architecture rtl;
