require "nvchad.mappings"

local map = vim.keymap.set
local nomap = vim.keymap.del

-- Unmap NvChad defaults that collide with or are replaced by organized groups.
for _, lhs in ipairs {
  "<leader>ds",
  "<leader>h",
  "<leader>v",
  "<leader>n",
  "<leader>rn",
  "<leader>th",
  "<leader>fm",
  "<leader>b",
  "<leader>cm",
  "<leader>gt",
  "<leader>fo",
  "<leader>fz",
  "<leader>ch",
  "<leader>x",
  "<leader>fb",
  "<leader>ma",
  "<leader>pt",
  "<leader>wK",
  "<leader>wk",
} do
  pcall(nomap, "n", lhs)
end

-- Built-in Neovim 0.12 undotree.
vim.cmd.packadd "nvim.undotree"
map("n", "U", "<cmd>Undotree<CR>", { desc = "Toggle undotree" })

-------------------------------------------------------------------------------
-- GENERAL
-------------------------------------------------------------------------------

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>", { desc = "Escape insert mode" })

local mc_ns = vim.api.nvim_create_namespace "nvim.multicursor"
map("n", "<Esc>", function()
  vim.cmd "noh"
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { desc = "Clear highlights and multicursors" })

-------------------------------------------------------------------------------
-- EDITING & YANK/PASTE BEHAVIOR
-------------------------------------------------------------------------------

map({ "n", "v" }, "c", '"_c', { desc = "change without yanking" })
map({ "n", "v" }, "d", '"_d', { desc = "delete without yanking" })
map("n", "<C-BS>", "d", { desc = "cut (delete and yank)", noremap = true })
map("n", "<leader>d", "d", { desc = "cut (delete and yank)", noremap = true })
map("i", "<C-BS>", "<C-W>", { desc = "delete word backward" })
map("v", "<", "<gv", { desc = "Indent left and keep selection" })
map("v", ">", ">gv", { desc = "Indent right and keep selection" })
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-------------------------------------------------------------------------------
-- WINDOW MANAGEMENT
-------------------------------------------------------------------------------

map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })
map({ "n", "v" }, "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "nvimtree toggle window" })
map("n", "<leader>|", "<cmd>vsplit<CR>", { desc = "Split vertical" })
map("n", "<leader>-", "<cmd>split<CR>", { desc = "Split horizontal" })

-------------------------------------------------------------------------------
-- LEADER GROUPS
-------------------------------------------------------------------------------

-- [ <leader>b ] Buffers
map("n", "<leader>bn", "<cmd>enew<CR>", { desc = "New buffer" })
map("n", "<leader>bc", function()
  require("nvchad.tabufline").close_buffer()
end, { desc = "Close buffer" })
map("n", "<leader>bf", "<cmd>Telescope buffers<CR>", { desc = "Find buffers" })

-- [ <leader>f ] Find / Telescope
map("n", "<leader>fc", "<cmd>Telescope current_buffer_fuzzy_find<CR>", { desc = "Find in current buffer" })
map("n", "<leader>fd", "<cmd>Telescope diagnostics<CR>", { desc = "Find diagnostics" })
map("n", "<leader>fk", "<cmd>Telescope keymaps<CR>", { desc = "Find keymaps" })
map("n", "<leader>fm", "<cmd>Telescope marks<CR>", { desc = "Find marks" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>", { desc = "Find recent (oldfiles)" })
map("n", "<leader>fR", "<cmd>Telescope resume<CR>", { desc = "Resume last search" })
map("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "Find document symbols" })
map("n", "<leader>fS", "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>", { desc = "Find workspace symbols" })

-- [ <leader>g ] Git
map("n", "<leader>gc", "<cmd>Telescope git_commits<CR>", { desc = "Git commits" })
map("n", "<leader>gs", "<cmd>Telescope git_status<CR>", { desc = "Git status" })
map("n", "<leader>gb", "<cmd>Telescope git_branches<CR>", { desc = "Git branches" })

-- [ <leader>t ] Terminal
map("n", "<leader>th", function()
  require("nvchad.term").new { pos = "sp" }
end, { desc = "Terminal horizontal" })
map("n", "<leader>tv", function()
  require("nvchad.term").new { pos = "vsp" }
end, { desc = "Terminal vertical" })
map("n", "<leader>tf", function()
  require("nvchad.term").new { pos = "float" }
end, { desc = "Terminal float" })
map("n", "<leader>tl", "<cmd>Telescope terms<CR>", { desc = "List hidden terminals" })
map("n", "<leader>td", function()
  require("nvchad.term").toggle { pos = "float", id = "sqlit", cmd = "sqlit --theme textual-ansi" }
end, { desc = "Terminal sqlit" })

-- [ <leader>c ] Code / LSP
map({ "n", "x" }, "<leader>cf", function()
  require("conform").format { lsp_format = "fallback" }
end, { desc = "Format file" })
map("n", "<leader>cp", "<cmd>Huefy<CR>", { desc = "Color picker (Huefy)" })

-------------------------------------------------------------------------------
-- [ <leader>u ] UI TOGGLES
-------------------------------------------------------------------------------

map("n", "<leader>ua", function()
  local ok, np = pcall(require, "nvim-autopairs")
  if not ok then
    vim.notify("nvim-autopairs not available", vim.log.levels.WARN)
    return
  end
  np.toggle()
  vim.notify("Autopairs " .. (np.state.disabled and "OFF" or "ON"))
end, { desc = "Toggle autopairs" })

map("n", "<leader>uA", function()
  vim.g.minianimate_disable = not vim.g.minianimate_disable
  vim.notify("Mini Animate " .. (vim.g.minianimate_disable and "OFF" or "ON"))
end, { desc = "Toggle mini animate" })

map("n", "<leader>ub", function()
  local current = vim.o.background
  vim.o.background = (current == "dark") and "light" or "dark"
  vim.notify("Background set to " .. vim.o.background)
end, { desc = "Toggle background" })

map("n", "<leader>uc", function()
  vim.g.blink_enabled = vim.g.blink_enabled == false
  vim.notify("Completion " .. (vim.g.blink_enabled and "enabled" or "disabled"))
end, { desc = "Toggle autocompletion" })

map("n", "<leader>uC", function()
  local on = not vim.lsp.document_color.is_enabled()
  vim.lsp.document_color.enable(on)
  vim.notify("Document color " .. (on and "enabled" or "disabled"))
end, { desc = "Toggle document colors" })

map("n", "<leader>ud", function()
  local d = vim.diagnostic.config()
  local enabled = d.virtual_text ~= false
  vim.diagnostic.config { virtual_text = not enabled, signs = not enabled }
  vim.notify("Diagnostics " .. (enabled and "disabled" or "enabled"))
end, { desc = "Toggle diagnostics" })

map("n", "<leader>uf", "<cmd>TailwindFoldToggle<CR>", { desc = "Toggle tailwind fold" })

map("n", "<leader>ug", function()
  local sc = vim.wo.signcolumn
  vim.wo.signcolumn = (sc == "yes") and "no" or "yes"
  vim.notify("Signcolumn " .. vim.wo.signcolumn)
end, { desc = "Toggle signcolumn" })

map("n", "<leader>uh", function()
  vim.wo.foldcolumn = (vim.wo.foldcolumn == "0") and "1" or "0"
  vim.notify("Foldcolumn " .. vim.wo.foldcolumn)
end, { desc = "Toggle foldcolumn" })

map("n", "<leader>ui", function()
  local indent = vim.fn.input "Set indent width: "
  local num = tonumber(indent)
  if num then
    vim.opt.shiftwidth = num
    vim.opt.tabstop = num
    vim.notify("Indent set to " .. num)
  else
    vim.notify("Invalid number", vim.log.levels.ERROR)
  end
end, { desc = "Change indent setting" })

map("n", "<leader>uK", "<cmd>NvCheatsheet<CR>", { desc = "Toggle NvCheatsheet" })

map("n", "<leader>ul", function()
  vim.o.laststatus = (vim.o.laststatus == 3) and 0 or 3
  vim.notify("Statusline " .. ((vim.o.laststatus == 3) and "visible" or "hidden"))
end, { desc = "Toggle statusline" })

map("n", "<leader>uL", function()
  local on = not vim.lsp.codelens.is_enabled { bufnr = 0 }
  vim.lsp.codelens.enable(on, { bufnr = 0 })
  vim.notify("CodeLens " .. (on and "enabled" or "disabled"))
end, { desc = "Toggle CodeLens" })

map("n", "<leader>um", "<cmd>RenderMarkdown toggle<CR>", { desc = "Toggle render markdown" })

map("n", "<leader>un", function()
  local mode = vim.wo.number
  if not mode then
    vim.wo.number = true
    vim.wo.relativenumber = false
  elseif vim.wo.relativenumber then
    vim.wo.number = false
    vim.wo.relativenumber = false
  else
    vim.wo.relativenumber = true
  end
  vim.notify("Numbering: " .. (vim.wo.number and (vim.wo.relativenumber and "relative" or "absolute") or "none"))
end, { desc = "Cycle line numbering" })

map("n", "<leader>up", function()
  vim.o.paste = not vim.o.paste
  vim.notify("Paste mode " .. (vim.o.paste and "ON" or "OFF"))
end, { desc = "Toggle paste mode" })

map("n", "<leader>us", function()
  vim.o.spell = not vim.o.spell
  vim.notify("Spellcheck " .. (vim.o.spell and "ON" or "OFF"))
end, { desc = "Toggle spellcheck" })

map("n", "<leader>uS", function()
  vim.wo.conceallevel = (vim.wo.conceallevel == 0) and 2 or 0
  vim.notify("Conceal level " .. vim.wo.conceallevel)
end, { desc = "Toggle conceal" })

map("n", "<leader>ut", function()
  vim.o.showtabline = (vim.o.showtabline == 2) and 0 or 2
  vim.notify("Tabline " .. ((vim.o.showtabline == 2) and "visible" or "hidden"))
end, { desc = "Toggle tabline" })

map("n", "<leader>uT", function()
  require("nvchad.themes").open()
end, { desc = "Toggle theme (Telescope)" })

map("n", "<leader>uv", "<cmd>CsvViewToggle<CR>", { desc = "Toggle CSV view" })

map("n", "<leader>uw", function()
  vim.o.wrap = not vim.o.wrap
  vim.notify("Wrap " .. (vim.o.wrap and "ON" or "OFF"))
end, { desc = "Toggle wrap" })

map("n", "<leader>uy", function()
  vim.bo.syntax = (vim.bo.syntax == "") and "on" or ""
  vim.notify("Syntax highlighting " .. (vim.bo.syntax == "" and "OFF" or "ON"))
end, { desc = "Toggle syntax (buffer)" })
