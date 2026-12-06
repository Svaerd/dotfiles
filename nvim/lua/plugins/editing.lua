return {
  -- Quote/bracket wrapping.
  {
    "kylechui/nvim-surround",
    event = "VeryLazy",
    config = true,
  },

  -- Text objects: if/af around a function, ic/ac inside a class.
  {
    "nvim-mini/mini.ai",
    event = "VeryLazy",
    dependencies = {
      { "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
    },
    opts = function()
      local ai = require "mini.ai"
      return {
        custom_textobjects = {
          f = ai.gen_spec.treesitter { a = "@function.outer", i = "@function.inner" },
          c = ai.gen_spec.treesitter { a = "@class.outer", i = "@class.inner" },
        },
      }
    end,
  },

  -- Aligns assignments/comments/fields across a block (ga / gA).
  {
    "nvim-mini/mini.align",
    event = "VeryLazy",
    version = "*",
    opts = {},
  },

  -- Auto-close and auto-rename HTML/JSX/TSX tags.
  {
    "windwp/nvim-ts-autotag",
    event = "InsertEnter",
    opts = {},
  },

  -- Standalone markdown rendering.
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    cmd = "RenderMarkdown",
    opts = {
      anti_conceal = { enabled = false },
      file_types = { "markdown" },
    },
  },

  -- Generate a carbon.now.sh image of the code block. Needs a C toolchain.
  {
    "mistricky/codesnap.nvim",
    build = "make",
    cmd = { "CodeSnap", "CodeSnapSave", "CodeSnapASCII", "CodeSnapHighlight", "CodeSnapHighlightSave" },
    keys = {
      { "<leader>cs", ":CodeSnap<cr>", mode = "x", desc = "codesnap copy" },
      { "<leader>cS", ":CodeSnapSave<cr>", mode = "x", desc = "codesnap save" },
    },
    opts = { watermark = "" },
  },

  -- Spreadsheet grid for .csv. All keymaps are buffer-local.
  {
    "hat0uma/csvview.nvim",
    ft = "csv",
    cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle", "CsvViewInfo" },
    opts = {
      parser = { comments = { "#", "//" } },
      keymaps = {
        textobject_field_inner = { "if", mode = { "o", "x" } },
        textobject_field_outer = { "af", mode = { "o", "x" } },
        jump_next_field_end = { "<Tab>", mode = { "n", "v" } },
        jump_prev_field_end = { "<S-Tab>", mode = { "n", "v" } },
        jump_next_row = { "<Enter>", mode = { "n", "v" } },
        jump_prev_row = { "<S-Enter>", mode = { "n", "v" } },
      },
    },
    config = function(_, opts)
      local csvview = require "csvview"
      csvview.setup(opts)
      -- Enable immediately for the first .csv buffer that triggered ft loading.
      csvview.enable(vim.api.nvim_get_current_buf())
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "csv",
        callback = function(args)
          csvview.enable(args.buf)
        end,
      })
    end,
  },
}
