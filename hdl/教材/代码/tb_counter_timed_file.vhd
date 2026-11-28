library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
entity tb_counter_timed_file is end entity tb_counter_timed_file;
architecture sim of tb_counter_timed_file is
    signal clk : std_logic := '0';
    signal rst,ld,en,up : std_logic := '0';
    signal din,q : std_logic_vector(7 downto 0) := (others=>'0');
    signal done : boolean := false;
    function logic(n : integer) return std_logic is
    begin
        assert n=0 or n=1 report "control outside binary range" severity failure;
        if n=1 then return '1'; else return '0'; end if;
    end function;
begin
    dut : entity work.ud_counter8 port map(clk,rst,ld,en,up,din,q);
    process
    begin
        while not done loop
            clk<='0';wait for 5 ns;clk<='1';wait for 5 ns;
        end loop;
        wait;
    end process;
    process
        file fin : text open read_mode is "counter_timed_vectors.txt";
        file fout : text open write_mode is "counter_observed.txt";
        variable li,lo : line;
        variable t,r,l,e,u,d,expected : integer;
        variable rows : natural := 0;
        procedure field(variable buf : inout line; variable value : out integer) is
            variable good : boolean;
        begin
            read(buf,value,good);
            assert good report "malformed vector field" severity failure;
        end procedure;
    begin
        while not endfile(fin) loop
            readline(fin,li);
            field(li,t);field(li,r);field(li,l);field(li,e);
            field(li,u);field(li,d);field(li,expected);
            assert t>=0 and t mod 10=0 report "stimulus must precede rising edge" severity failure;
            assert t*1 ns>=now report "vector time moved backward" severity failure;
            assert d>=0 and d<=255 and expected>=0 and expected<=255
                report "numeric field outside range" severity failure;
            if t*1 ns>now then wait for t*1 ns-now; end if;
            rst<=logic(r);ld<=logic(l);en<=logic(e);up<=logic(u);
            din<=std_logic_vector(to_unsigned(d,8));
            wait until rising_edge(clk);wait for 1 ns;
            assert to_integer(unsigned(q))=expected report "timed vector mismatch" severity failure;
            write(lo,now);write(lo,string'(" "));
            write(lo,to_integer(unsigned(q)));writeline(fout,lo);
            rows:=rows+1;
        end loop;
        assert rows>0 report "empty stimulus file" severity failure;
        done<=true;
        report "PASS tb_counter_timed_file" severity note;
        wait;
    end process;
end architecture sim;
