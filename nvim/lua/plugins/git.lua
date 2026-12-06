return {
  -- Extend NvChad's gitsigns config (preserves base46 highlights and signs).
  {
    "lewis6991/gitsigns.nvim",
    opts = function(_, opts)
      local prev_on_attach = opts.on_attach
      opts.on_attach = function(bufnr)
        if prev_on_attach then
          prev_on_attach(bufnr)
        end

        local gs = require "gitsigns"
        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map("n", "]h", function()
          if vim.wo.diff then
            vim.cmd.normal { "]c", bang = true }
          else
            gs.nav_hunk "next"
          end
        end, "Next git hunk")

        map("n", "[h", function()
          if vim.wo.diff then
            vim.cmd.normal { "[c", bang = true }
          else
            gs.nav_hunk "prev"
          end
        end, "Prev git hunk")

        map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
        map("n", "<leader>gh", gs.stage_hunk, "Stage hunk")
        map("v", "<leader>gh", function()
          gs.stage_hunk { vim.fn.line ".", vim.fn.line "v" }
        end, "Stage hunk")
        map("n", "<leader>gr", gs.reset_hunk, "Reset hunk")
        map("v", "<leader>gr", function()
          gs.reset_hunk { vim.fn.line ".", vim.fn.line "v" }
        end, "Reset hunk")
        map("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle git blame line")
      end
      return opts
    end,
  },

  -- Diff review UI: file tree, staged/unstaged tabs, per-hunk stage/revert,
  -- commit from the buffer.
  {
    "dlyongemallo/diffview.nvim",
    cmd = {
      "DiffviewOpen",
      "DiffviewToggle",
      "DiffviewClose",
      "DiffviewFileHistory",
      "DiffviewToggleFiles",
      "DiffviewWorktreeOverview",
    },
    config = function()
      require("diffview").setup()
    end,
    keys = {
      { "<leader>gD", "<cmd>DiffviewToggle<cr>", desc = "toggle diffview" },
      { "<leader>gd", "<cmd>DiffviewFileHistory %<cr>", desc = "file history" },
      { "<leader>gS", "<cmd>DiffviewFileHistory<cr>", desc = "repo history" },
      { "<leader>gf", "<cmd>DiffviewToggleFiles<cr>", desc = "toggle files" },
    },
  },

  -- Yank a git:// permalink for the current line or selection.
  {
    "linrongbin16/gitlinker.nvim",
    cmd = "GitLink",
    config = true,
    keys = {
      { "<leader>gL", "<cmd>GitLink<cr>", mode = "x", desc = "yank git url" },
    },
  },

  -- Lazygit in a floating window. Needs the lazygit binary on PATH.
  {
    "kdheepak/lazygit.nvim",
    cmd = "LazyGit",
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "lazygit" },
    },
  },
}
