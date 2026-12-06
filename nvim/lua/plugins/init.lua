return {
  -- ── Completion: nvim-cmp -> blink.cmp ─────────────────────────────────
  -- siduck's official bridge (NvChad/NvChad#3244). Disables nvim-cmp and
  -- pulls in blink.cmp with LuaSnip, friendly-snippets and nvim-autopairs.
  { import = "nvchad.blink.lazyspec" },

  -- nvChad's blink keymap is kept: <Tab> is select_next -> snippet_forward
  -- -> fallback.
  {
    "saghen/blink.cmp",
    opts = require "configs.blink",
  },

  -- ── Lua / Neovim API completion ───────────────────────────────────────
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        "nvchad_types",
      },
    },
  },

  -- ── Formatting ────────────────────────────────────────────────────────
  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = require "configs.conform",
  },

  -- ── LSP ───────────────────────────────────────────────────────────────
  {
    "neovim/nvim-lspconfig",
    event = "User FilePost",
    config = function()
      require("configs.lspconfig").setup()
    end,
  },

  {
    "mason-org/mason-lspconfig.nvim",
    event = "User FilePost",
    config = function()
      require("mason-lspconfig").setup {
        ensure_installed = require("configs.lspconfig").servers,
        automatic_enable = { exclude = { "copilot", "elixirls" } },
      }
    end,
  },

  -- ── Treesitter ────────────────────────────────────────────────────────
  -- Preserve NvChad's opts function (loads base46 syntax/treesitter) while
  -- overriding ensure_installed with our parser list.
  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    build = ":TSUpdate",
    opts = function(_, opts)
      opts = opts or {}
      opts.ensure_installed = require("configs.treesitter").parsers
      return opts
    end,
    config = function()
      require("nvim-treesitter").setup()
    end,
  },

  -- ── UI: notifications + cmdline ───────────────────────────────────────
  {
    "rcarriga/nvim-notify",
    opts = function()
      return {
        stages = "fade",
        timeout = 3000,
        render = "default",
        top_down = true,
      }
    end,
    config = function(_, opts)
      require("notify").setup(opts)
      vim.notify = require "notify"
    end,
  },

  -- Popup cmdline, message history, popupmenu, and LSP progress (replacing
  -- fidget.nvim). Signature stays with NvChad's lsp.signature.
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    opts = {
      cmdline = { enabled = true, view = "cmdline_popup" },
      messages = { enabled = true },
      popupmenu = { enabled = true },
      lsp = {
        progress = { enabled = true },
        signature = { enabled = false },
      },
    },
    keys = {
      {
        "<leader>nl",
        function()
          require("noice").cmd "last"
        end,
        desc = "noice: last notification",
      },
      {
        "<leader>nh",
        function()
          require("noice").cmd "history"
        end,
        desc = "noice: notification history",
      },
      {
        "<leader>nd",
        function()
          require("noice").cmd "dismiss"
        end,
        desc = "noice: dismiss notifications",
      },
    },
  },
}
