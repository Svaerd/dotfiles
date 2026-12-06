-- Installed and auto-started by mason-lspconfig.
-- `copilot` is excluded in mason-lspconfig so it never auto-starts as a plain LSP.
local servers = {
  "bashls",
  "biome",
  "clangd",
  "cssls",
  "dockerls",
  "eslint",
  "html",
  "jsonls",
  "lua_ls",
  "marksman",
  "oxlint",
  "pyright",
  "ruff",
  "sqlls",
  "tailwindcss",
  "terraformls",
  "tflint",
  "ts_ls",
  "yamlls",
}

local M = { servers = servers }

function M.setup()
  require("nvchad.configs.lspconfig").defaults()

  -- Neovim 0.12 native color swatches for CSS/Tailwind LSP servers.
  vim.lsp.document_color.enable(true, nil, { style = "virtual" })

  -- Registered after nvchad.configs.lspconfig.defaults() so our LspAttach
  -- callback runs after NvChad's and can reliably unmap its default binds.
  vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
      local bufnr = args.buf
      local map = vim.keymap.set
      local function opts(desc)
        return { buffer = bufnr, desc = "LSP " .. desc }
      end

      for _, lhs in ipairs { "<leader>wa", "<leader>wr", "<leader>wl", "<leader>D", "<leader>ra" } do
        pcall(vim.keymap.del, "n", lhs, { buffer = bufnr })
      end

      map("n", "<leader>la", vim.lsp.buf.code_action, opts "Code Action")
      map("n", "<leader>ld", vim.lsp.buf.definition, opts "Definition")
      map("n", "<leader>lD", vim.lsp.buf.declaration, opts "Declaration")
      map("n", "<leader>lh", vim.lsp.buf.hover, opts "Hover")
      map("n", "<leader>li", vim.lsp.buf.implementation, opts "Implementation")
      map("n", "<leader>lr", require "nvchad.lsp.renamer", opts "Rename")
      map("n", "<leader>lR", vim.lsp.buf.references, opts "References")
      map("n", "<leader>ls", vim.lsp.buf.signature_help, opts "Signature Help")
      map("n", "<leader>lt", vim.lsp.buf.type_definition, opts "Type Definition")

      map("n", "<leader>lwa", vim.lsp.buf.add_workspace_folder, opts "Add Workspace Folder")
      map("n", "<leader>lwr", vim.lsp.buf.remove_workspace_folder, opts "Remove Workspace Folder")
      map("n", "<leader>lwl", function()
        print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
      end, opts "List Workspace Folders")

      map("n", "<leader>le", vim.diagnostic.open_float, opts "Show Diagnostics Float")
    end,
  })

  -- blink advertises strictly more capabilities than NvChad's static table.
  vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

  vim.lsp.config("cssls", {
    settings = {
      css = { validate = true, lint = { unknownAtRules = "ignore" } },
      scss = { validate = true, lint = { unknownAtRules = "ignore" } },
      less = { validate = true, lint = { unknownAtRules = "ignore" } },
    },
  })

  vim.lsp.config("html", {
    settings = {
      html = { validate = true },
      css = { validate = false },
    },
  })

  vim.lsp.config("ruff", {
    on_attach = function(client)
      client.server_capabilities.hoverProvider = false
    end,
  })

  -- lua_ls: let stylua own formatting, and let lazydev manage the workspace library.
  vim.lsp.config("lua_ls", {
    settings = {
      Lua = {
        runtime = { version = "LuaJIT" },
        diagnostics = { globals = { "vim" } },
        workspace = { checkThirdParty = false },
        telemetry = { enable = false },
        format = { enable = false },
        completion = { callSnippet = "Replace" },
      },
    },
  })
end

return M
