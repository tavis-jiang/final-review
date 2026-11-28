library ieee;
use ieee.std_logic_1164.all;
entity ripple_adder is
    generic (WIDTH : positive := 4; WITH_CIN : boolean := true);
    port (a,b : in std_logic_vector(WIDTH-1 downto 0);
          ci : in std_logic;
          s : out std_logic_vector(WIDTH-1 downto 0); co : out std_logic);
end entity ripple_adder;
architecture structural of ripple_adder is
    signal carry : std_logic_vector(WIDTH downto 0);
begin
    external_cin : if WITH_CIN generate
        carry(0)<=ci;
    end generate external_cin;
    zero_cin : if not WITH_CIN generate
        carry(0)<='0';
    end generate zero_cin;
    bits : for i in 0 to WIDTH-1 generate
        fa : entity work.full_adder1(rtl)
            port map(a=>a(i),b=>b(i),ci=>carry(i),s=>s(i),co=>carry(i+1));
    end generate bits;
    co<=carry(WIDTH);
end architecture structural;
