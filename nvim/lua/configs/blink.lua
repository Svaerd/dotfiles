-- Overrides layered on top of `nvchad.blink.config` (see plugins/init.lua).

return {
  enabled = function()
    return vim.g.blink_enabled ~= false and vim.b.completion ~= false
  end,

  completion = {
    -- Keep blink ghost_text off so it does not collide with copilot.lua.
    ghost_text = { enabled = false },

    -- nvChad's kind icons are double-width, which throws the menu columns
    -- out of alignment. Right-side-only padding fixes it.
    -- https://github.com/NvChad/NvChad/discussions/3244
    menu = { draw = { padding = { 0, 1 } } },
  },
}
