return {
  -- Telescope with native C fuzzy sorter for faster/sharper matching.
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    opts = {
      defaults = {
        layout_strategy = "flex",
        layout_config = {
          flex = {
            flip_columns = 120,
          },
          vertical = {
            prompt_position = "top",
            mirror = true,
            preview_cutoff = 25,
          },
        },
      },
    },
    config = function(_, opts)
      local telescope = require "telescope"
      telescope.setup(opts)
      pcall(telescope.load_extension, "fzf")
    end,
  },

  -- TUI file manager opening at the current buffer. NvChad disables netrw,
  -- so this fills the hole. Requires the `yazi` binary.
  {
    "mikavilpas/yazi.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { { "nvim-lua/plenary.nvim", lazy = true } },
    opts = {
      open_for_directories = false,
      keymaps = { show_help = "<f1>" },
    },
    keys = {
      { "<leader>yy", "<cmd>Yazi<cr>", mode = { "n", "v" }, desc = "yazi current file" },
      { "<leader>yc", "<cmd>Yazi cwd<cr>", desc = "yazi cwd" },
      { "<leader>yr", "<cmd>Yazi toggle<cr>", desc = "yazi resume" },
    },
  },

  -- Project-wide find-and-replace with a live results tree.
  {
    "MagicDuck/grug-far.nvim",
    keys = {
      {
        "<leader>rr",
        function()
          require("grug-far").open()
        end,
        mode = "n",
        desc = "refactor",
      },
      {
        "<leader>rA",
        function()
          require("grug-far").open { engine = "astgrep" }
        end,
        mode = "n",
        desc = "refactor (ast-grep)",
      },
      {
        "<leader>rw",
        function()
          require("grug-far").open { prefills = { search = vim.fn.expand "<cword>" } }
        end,
        mode = { "n", "v" },
        desc = "refactor word",
      },
      {
        "<leader>rW",
        function()
          require("grug-far").open {
            prefills = { search = vim.fn.expand "<cword>", paths = vim.fn.expand "%" },
          }
        end,
        mode = { "n", "v" },
        desc = "refactor in file",
      },
      {
        "<leader>rf",
        function()
          require("grug-far").open { prefills = { paths = vim.fn.expand "%" } }
        end,
        mode = { "n", "v" },
        desc = "refactor file",
      },
    },
  },

  -- cdir to the project root. Pairs with grug-far so "the project" is
  -- defined consistently.
  {
    "airblade/vim-rooter",
    event = "VeryLazy",
    config = function()
      vim.g.rooter_patterns = {
        "sketch.yaml",
        ".arduino_config.lua",
        "pnpm-workspace.yaml",
        "turbo.json",
        "nx.json",
        "lerna.json",
        "rush.json",
        ".git",
        "Makefile",
      }
      vim.g.rooter_silent_chdir = 1
      vim.g.rooter_resolve_links = 1
    end,
  },

  -- Folds header/mention lines in markdown and other prose.
  {
    "Kenzo-Wada/boundary.nvim",
    ft = { "markdown", "markdown.mdx", "text", "help" },
    config = true,
  },

  -- Folds long Tailwind class lists so the markup stays readable.
  {
    "razak17/tailwind-fold.nvim",
    ft = { "html", "svelte", "astro", "vue", "typescriptreact" },
    cmd = { "TailwindFoldEnable", "TailwindFoldDisable", "TailwindFoldToggle" },
    opts = { min_chars = 50 },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
  },

  -- Named marks with a picker on ' and `.
  {
    "chentoast/marks.nvim",
    event = "BufEnter",
    config = true,
  },

  -- TODO/FIX/PERF comment navigation.
  {
    "folke/todo-comments.nvim",
    event = "User FilePost",
    cmd = { "TodoTelescope", "TodoQuickFix", "TodoLocList" },
    opts = {
      signs = true,
      sign_priority = 8,
      keywords = {
        FIX = { alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
        WARN = { alt = { "WARNING" } },
        PERF = { alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
      },
      highlight = {
        keyword = "wide",
        after = "fg",
        pattern = [[.*<(KEYWORDS)\s*:]],
        comments_only = true,
        max_line_len = 400,
      },
    },
    keys = {
      {
        "]t",
        function()
          require("todo-comments").jump_next()
        end,
        mode = "n",
        desc = "next todo",
      },
      {
        "[t",
        function()
          require("todo-comments").jump_prev()
        end,
        mode = "n",
        desc = "prev todo",
      },
      {
        "<leader>ft",
        "<cmd>TodoTelescope<cr>",
        desc = "todos",
      },
    },
  },

  -- s / S for flash jumps. `;` is left alone so it keeps acting as `:`.
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    keys = {
      {
        "s",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
        desc = "flash",
      },
      {
        "S",
        mode = { "n", "x", "o" },
        function()
          require("flash").treesitter()
        end,
        desc = "flash TS",
      },
    },
    opts = {
      char = { keys = { "f", "F", "t", "T" } },
      highlight = { backdrop = false },
      jump = { autojump = true, nohlsearch = true },
      modes = {
        char = {
          enabled = true,
          keys = { "f", "F", "t", "T" },
          char_actions = function()
            return { ["F"] = "left", ["f"] = "right" }
          end,
          highlight = { backdrop = false },
          jump_labels = false,
          multi_line = true,
        },
        search = {
          enabled = true,
          highlight = { backdrop = false },
          jump = { autojump = false },
        },
      },
      prompt = { win_config = { border = "none" } },
      search = { wrap = true },
    },
  },

  -- Merge with NvChad's opts function so base46 whichkey highlights load.
  {
    "folke/which-key.nvim",
    keys = { "<leader>", "<c-w>", '"', "'", "`", "c", "v", "g" },
    cmd = "WhichKey",
    opts = function(_, opts)
      opts.spec = opts.spec or {}
      vim.list_extend(opts.spec, {
        -- Main groups
        { "<leader>a", group = "arduino" },
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "code" },
        { "<leader>f", group = "find/telescope" },
        { "<leader>g", group = "git" },
        { "<leader>l", group = "lsp" },
        { "<leader>lw", group = "workspace" },
        { "<leader>n", group = "notifications" },
        { "<leader>p", group = "package" },
        { "<leader>r", group = "refactor" },
        { "<leader>t", group = "terminal" },
        { "<leader>u", group = "ui/toggles" },
        { "<leader>x", group = "trouble" },
        { "<leader>y", group = "yazi" },

        -- Specific mappings defined elsewhere
        { "<leader>cu", desc = "toggle symbol usage" },
        { "ga", desc = "align" },
        { "gA", desc = "align (preview)" },

        -- Git mappings
        { "<leader>gD", desc = "toggle diffview" },
        { "<leader>gd", desc = "file history" },
        { "<leader>gS", desc = "repo history" },
        { "<leader>gf", desc = "toggle files" },
        { "<leader>gL", desc = "yank git url" },

        { "<leader>ft", desc = "todo comments" },
        { "<leader>cv", desc = "tailwind values" },
      })
      return opts
    end,
  },

  -- package.json version virtual text + install/update/delete.
  {
    "vuki656/package-info.nvim",
    event = "BufEnter package.json",
    opts = {
      autostart = true,
      hide_up_to_date = true,
      hide_unstable_versions = true,
      package_manager = "npm",
      icons = { enable = true },
    },
    keys = {
      {
        "<leader>pu",
        function()
          require("package-info").update()
        end,
        mode = { "n", "x" },
        desc = "update package",
      },
      {
        "<leader>pi",
        function()
          require("package-info").install()
        end,
        mode = { "n", "x" },
        desc = "install package",
      },
      {
        "<leader>pd",
        function()
          require("package-info").delete()
        end,
        mode = { "n", "x" },
        desc = "delete package",
      },
      {
        "<leader>ph",
        function()
          require("package-info").hide()
        end,
        mode = { "n", "x" },
        desc = "hide",
      },
      {
        "<leader>ps",
        function()
          require("package-info").show()
        end,
        mode = { "n", "x" },
        desc = "show",
      },
    },
  },

  {
    "MaximilianLloyd/tw-values.nvim",
    keys = {
      { "<leader>cv", "<cmd>TWValues<cr>", desc = "tailwind value" },
    },
    opts = { show_unknown_classes = true },
  },
}
