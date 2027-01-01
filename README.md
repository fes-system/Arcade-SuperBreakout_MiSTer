**This is the [FES](https://github.com/fes-system/fes) version, for the DE25-Nano.** It builds the arcade game Super Breakout as `mister.superbreakout`, from [MiSTer-devel/Arcade-SuperBreakout_MiSTer](https://github.com/MiSTer-devel/Arcade-SuperBreakout_MiSTer). The work is on the `fes` branch.

What FES changed:

- The Control setting's Analog Stick choice works with the pad's left stick, and the paddle keeps its position between clock edges.
- The Cyclone V memories are replaced by block RAM that the DE25 has.
- High scores are not saved. The game ROMs are not in this repository: you supply your own MAME set.

Every change, with its reason, is in [fes/README.md](fes/README.md). Games tested on FES are listed at [fes-system.org](https://fes-system.org/cores/).

The rest of this page is upstream's and describes the MiSTer build. Its installation steps and some of its features don't apply to FES.

---

# SuperBreakout
FPGA implementation by james10952001 of [Super Breakout](https://github.com/james10952001/SuperBreakout "SuperBreakout") arcade game released by Atari in 1978

Port to MiSTer by Alan Steremberg

# Keyboard inputs :
```
   F1          : Coin + Start 1P
   F2          : Coin + Start 2P
   LEFT,RIGHT arrows : Controls
   space/ctrl  : Serve

   MAME/IPAC/JPAC Style Keyboard inputs:
     5           : Coin 1
     6           : Coin 2
     1           : Start 1 Player
     2           : Start 2 Players
     D,G     : Player 2 Movements
     A           : Player 2 Serve
 Joystick support. (two supported)
```
 
# ROMs
```
                                *** Attention ***

ROMs are not included. In order to use this arcade, you need to provide the
correct ROMs.

To simplify the process .mra files are provided in the releases folder, that
specifies the required ROMs with checksums. The ROMs .zip filename refers to the
corresponding file of the M.A.M.E. project.

Please refer to https://github.com/MiSTer-devel/Main_MiSTer/wiki/Arcade-Roms for
information on how to setup and use the environment.

Quickreference for folders and file placement:

/_Arcade/<game name>.mra
/_Arcade/cores/<game rbf>.rbf
/_Arcade/mame/<mame rom>.zip
/_Arcade/hbmame/<hbmame rom>.zip

```
