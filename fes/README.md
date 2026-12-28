# Super Breakout on the FES DE25

This experimental MiSTer port uses the FES DE25 shell.
The `master` branch mirrors [upstream](https://github.com/MiSTer-devel/Arcade-SuperBreakout_MiSTer).
Port changes live on `fes`.

Launch with the game's MRA and your own matching MAME set.
High scores are not saved.

## Changes from upstream

- The top uses `sys/emu_ports.vh` from the shell, declares nets before
  use in Quartus Pro and accepts downloads without wait states.
- The project uses VHDL-2008 for component binding and port maps.
- The joystick encoder keeps its counter between clock edges. The
  analog gamepad interface supplies the horizontal stick axis.
- The PROMs and writable memory use inferred RAM. The VHDL explicitly
  instantiates the RAM entities and matches the paddle input ranges.
- The shell reads the board's rotation from `screen_rotate`.
