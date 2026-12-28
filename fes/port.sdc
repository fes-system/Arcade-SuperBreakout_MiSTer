# The lowest horizontal counter bit toggles at each 12 MHz rising edge,
# including the line wrap from 1023 to 256, and starts at zero.
# Time the divide-by-two pixel clock and all master-to-pixel paths.
set breakout_pixel_reg [get_registers "${base}|emu|super_breakout|Vid_sync|h_counter\[0\]"]
set breakout_pixel_source [get_pins -compatibility_mode -nocase "${base}|emu|super_breakout|Vid_sync|h_counter\[0\]|clk"]
if {[get_collection_size $breakout_pixel_reg] != 1 || [get_collection_size $breakout_pixel_source] != 1} {
    error "Super Breakout pixel divider register or source clock changed"
}
create_generated_clock -name superbreakout_pixel -source $breakout_pixel_source -divide_by 2 $breakout_pixel_reg
