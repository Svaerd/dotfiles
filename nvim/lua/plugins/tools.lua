return {
  -- Annotates symbols with reference/implementation counts so you can spot
  -- dead code before deleting it.
  {
    "Wansmer/symbol-usage.nvim",
    event = "LspAttach",
    config = function()
      local SymbolKind = vim.lsp.protocol.SymbolKind

      local function text_format(symbol)
        local fragments = {}

        if symbol.references then
          local usage = symbol.references <= 1 and "usage" or "usages"
          local num = symbol.references == 0 and "no" or symbol.references
          fragments[#fragments + 1] = ("%s %s"):format(num, usage)
        end

        if symbol.definition then
          fragments[#fragments + 1] = symbol.definition .. " defs"
        end

        if symbol.implementation then
          fragments[#fragments + 1] = symbol.implementation .. " impls"
        end

        local stacked = symbol.stacked_count > 0 and (" | +%s"):format(symbol.stacked_count) or ""

        return table.concat(fragments, ", ") .. stacked
      end

      require("symbol-usage").setup {
        hl = { link = "Comment" },
        vt_position = "above",
        kinds = {
          SymbolKind.Function,
          SymbolKind.Method,
          SymbolKind.Class,
          SymbolKind.Interface,
          SymbolKind.Module,
        },
        references = { enabled = true, include_declaration = false },
        definition = { enabled = false },
        implementation = { enabled = true },
        text_format = text_format,
        request_pending_text = false,
      }
    end,
    keys = {
      {
        "<leader>cu",
        function()
          require("symbol-usage").toggle()
        end,
        desc = "toggle symbol usage",
      },
    },
  },

  -- Structured diagnostics, quickfix, and location list viewer.
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "diagnostics (trouble)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "buffer diagnostics (trouble)" },
      { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "symbols (trouble)" },
      {
        "<leader>xr",
        "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
        desc = "LSP definitions/references (trouble)",
      },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "quickfix (trouble)" },
      { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "loclist (trouble)" },
    },
  },

  -- Encrypt/decrypt with SOPS. Only useful if you handle secrets.
  {
    "lucidph3nx/nvim-sops",
    cmd = { "SopsEncrypt", "SopsDecrypt" },
  },

  -- sqlit is a standalone TUI (a uv/python app), not a Neovim plugin, so it is
  -- not declared here -- see the <leader>td mapping in lua/mappings.lua, which
  -- just spawns it in a floating terminal.
}
