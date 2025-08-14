library ieee;
use ieee.std_logic_1164.all;

entity comparator is
    port (
        a, b : in std_logic_vector(7 downto 0);
        lt, gt, eq : out std_logic
    );
end comparator;

architecture rtl of comparator is
    begin
        lt <= '1' when a < b else '0';
        gt <= '1' when a > b else '0';
        eq <= '1' when a = b else '0';
    end rtl;