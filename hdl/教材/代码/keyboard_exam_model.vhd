library ieee;
use ieee.std_logic_1164.all;
entity keyboard_exam_model is
    generic (CLOCK_HZ : positive := 12000000);
    port (clk : in std_logic;
          btn : in std_logic_vector(3 downto 0);
          led : out std_logic_vector(1 to 8));
end entity keyboard_exam_model;
architecture model of keyboard_exam_model is
    signal btn_sample : std_logic_vector(3 downto 0) := "1111";
    signal cnt : natural range 0 to CLOCK_HZ-1 := 0;
    signal qi : std_logic_vector(1 to 8) := (others=>'1');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            btn_sample <= btn;
            if btn_sample/="1111" then cnt<=0;
            elsif cnt=CLOCK_HZ-1 then cnt<=0;
            else cnt<=cnt+1;
            end if;
        end if;
    end process;
    process(clk)
    begin
        if rising_edge(clk) then
            case btn_sample is
                when "1110" => qi<="11111110";
                when "1101" => qi<="11111100";
                when "1011" => qi<="11111000";
                when "0111" => qi<="11110000";
                when "1111" =>
                    if cnt=CLOCK_HZ-1 then qi<=qi(2 to 8)&qi(1); end if;
                when others => null;
            end case;
        end if;
    end process;
    led<=qi;
end architecture model;
