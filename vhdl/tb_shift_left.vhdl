library ieee;
use ieee.std_logic_1164.all;

entity tb_shift_left is
end tb_shift_left;

architecture behavior of tb_shift_left is

    component shift_left
        port(
            operand_1 : in std_logic_vector(7 downto 0);
            result    : out std_logic_vector(7 downto 0)
        );
    end component;

    signal operand_1 : std_logic_vector(7 downto 0) := (others => '0');
    signal result    : std_logic_vector(7 downto 0);

begin

    uut: shift_left
        port map (
            operand_1 => operand_1,
            result    => result
        );

    stim_proc: process
    begin
        
        operand_1 <= "00000000";
        wait for 10 ns;

        operand_1 <= "11111111";
        wait for 10 ns;

        operand_1 <= "10101010";
        wait for 10 ns;

        operand_1 <= "10000000";
        wait for 10 ns;

        operand_1 <= "00000001";
        wait for 10 ns;

        operand_1 <= "01100110";
        wait for 10 ns;

        wait;
    end process;

end behavior;
