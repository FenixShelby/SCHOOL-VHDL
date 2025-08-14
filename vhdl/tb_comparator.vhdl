library ieee;
use ieee.std_logic_1164.all;

entity tb_comparator is
end tb_comparator;

architecture rtl of tb_comparator is
  component comparator is
    port (
        a, b : in std_logic_vector(7 downto 0);
        lt, gt, eq : out std_logic
    );
end component;

signal tb_a, tb_b : std_logic_vector (7 downto 0);
signal tb_lt, tb_gt, tb_eq : std_logic;

begin
    comparator_module : comparator port map(tb_a, tb_b, tb_lt, tb_gt, tb_eq);
    process
    begin
        
        tb_a <= x"00";
        tb_b <= x"AB";

        wait for 10 ns;

        wait;
        end process;
    end rtl;