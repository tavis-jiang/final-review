library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity async_fifo_half is
    generic(ADDR_BITS: positive:=2; DATA_W: positive:=16);
    port(wr_clk,rd_clk,rst,wr_en,rd_en: in std_logic;
         din: in std_logic_vector(DATA_W-1 downto 0);
         dout: out std_logic_vector(DATA_W/2-1 downto 0);
         full,empty,rd_valid: out std_logic);
end entity;
architecture rtl of async_fifo_half is
    constant DEPTH: positive:=2**ADDR_BITS;
    subtype ptr_t is unsigned(ADDR_BITS downto 0);
    type ram_t is array(0 to DEPTH-1) of std_logic_vector(DATA_W-1 downto 0);
    signal ram: ram_t;
    signal wb,rb,wg,rg: ptr_t;
    signal rg_w1,rg_w2,wg_r1,wg_r2: ptr_t;
    signal full_i,empty_i,half: std_logic;
    function gray(b:ptr_t) return ptr_t is
    begin return b xor shift_right(b,1); end;
    function full_target(g:ptr_t) return ptr_t is
        variable t:ptr_t:=g;
    begin
        t(ADDR_BITS downto ADDR_BITS-1):=not g(ADDR_BITS downto ADDR_BITS-1);
        return t;
    end;
begin
    assert DATA_W>=2 and DATA_W mod 2=0 report "DATA_W must be positive even >=2" severity failure;
    full<=full_i; empty<=empty_i;
    process(wr_clk)
        variable next_b:ptr_t;
    begin
        if rising_edge(wr_clk) then
            if rst='1' then
                wb<=(others=>'0'); wg<=(others=>'0');
                rg_w1<=(others=>'0'); rg_w2<=(others=>'0'); full_i<='0';
            else
                rg_w1<=rg; rg_w2<=rg_w1;
                next_b:=wb;
                if wr_en='1' and full_i='0' then
                    ram(to_integer(wb(ADDR_BITS-1 downto 0)))<=din;
                    next_b:=wb+1;
                end if;
                wb<=next_b; wg<=gray(next_b);
                if gray(next_b)=full_target(rg_w2) then full_i<='1';
                else full_i<='0'; end if;
            end if;
        end if;
    end process;
    process(rd_clk)
        variable next_b:ptr_t;
    begin
        if rising_edge(rd_clk) then
            if rst='1' then
                rb<=(others=>'0'); rg<=(others=>'0');
                wg_r1<=(others=>'0'); wg_r2<=(others=>'0');
                empty_i<='1'; half<='0'; rd_valid<='0'; dout<=(others=>'0');
            else
                wg_r1<=wg; wg_r2<=wg_r1;
                next_b:=rb; rd_valid<='0';
                if rd_en='1' and empty_i='0' then
                    rd_valid<='1';
                    if half='0' then
                        dout<=ram(to_integer(rb(ADDR_BITS-1 downto 0)))(DATA_W/2-1 downto 0);
                        half<='1';
                    else
                        dout<=ram(to_integer(rb(ADDR_BITS-1 downto 0)))(DATA_W-1 downto DATA_W/2);
                        half<='0'; next_b:=rb+1;
                    end if;
                end if;
                rb<=next_b; rg<=gray(next_b);
                if gray(next_b)=wg_r2 then empty_i<='1';
                else empty_i<='0'; end if;
            end if;
        end if;
    end process;
end architecture;
