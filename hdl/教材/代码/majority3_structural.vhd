library ieee;
use ieee.std_logic_1164.all;
entity majority3_structural is
    port (a,b,c : in std_logic; y : out std_logic);
end entity majority3_structural;
architecture structural of majority3_structural is
    component and_gate is
        port (a,b : in std_logic; y : out std_logic);
    end component;
    signal ab,ac,bc : std_logic;
begin
    u_ab : and_gate port map(a=>a,b=>b,y=>ab);
    u_ac : and_gate port map(a=>a,b=>c,y=>ac);
    u_bc : and_gate port map(a=>b,b=>c,y=>bc);
    y <= ab or ac or bc;
end architecture structural;
