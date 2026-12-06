return {
  -- Run :Copilot auth once after installing.
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      -- v2 defaults auto_trigger to false; hide_during_completion keeps
      -- copilot ghost text out of the way while the blink menu is open.
      suggestion = {
        auto_trigger = true,
        hide_during_completion = true,
      },
      server_opts_overrides = {
        settings = {
          ["github"] = { endpoint = "https://api.githubcopilot.com" },
        },
      },
    },
  },
}
