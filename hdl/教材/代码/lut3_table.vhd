entity lut3_table is
    generic (TABLE : bit_vector(7 downto 0) := "11101000");
    port (a : in bit_vector(2 downto 0); y : out bit);
end entity lut3_table;
architecture rtl of lut3_table is
begin
    process(a)
        variable index : natural range 0 to 7;
    begin
        index := 0;
        for i in 0 to 2 loop
            if a(i) = '1' then index := index + 2**i; end if;
        end loop;
        y <= TABLE(index);
    end process;
end architecture rtl;
