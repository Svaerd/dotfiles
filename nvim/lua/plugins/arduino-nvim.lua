return {
  "yuukiflow/Arduino-Nvim",
  ft = "arduino",
  opts = {
    board = "esp32:esp32:esp32",
    port = "/dev/ttyUSB0",
    baudrate = 115200,
    use_default_keymaps = false,
  },

  config = function(_, opts)
    local buf = vim.api.nvim_buf_get_name(0)
    if buf:match "%.ino$" then
      vim.fn.chdir(vim.fn.fnamemodify(buf, ":p:h"))
    end
    require("Arduino-Nvim").setup(opts)

    -- Arduino-Nvim's remap.lua overwrites global <Esc>; restore NvChad's :noh
    -- and multicursor clear while keeping floating window dismissal.
    vim.keymap.set("n", "<Esc>", function()
      for _, win in ipairs(vim.api.nvim_list_wins()) do
        if vim.api.nvim_win_get_config(win).relative == "editor" then
          vim.api.nvim_win_close(win, false)
        end
      end
      vim.cmd "noh"
      vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace "nvim.multicursor", 0, -1)
    end, { desc = "Close floats, clear highlights and multicursors" })

    local arduino_maps = {
      { "<leader>ab", "<cmd>InoSelectBoard<CR>", "Select Arduino board" },
      { "<leader>ac", "<cmd>InoCheck<CR>", "Compile/verify sketch" },
      { "<leader>ag", "<cmd>InoGUI<CR>", "Open Arduino GUI" },
      { "<leader>al", "<cmd>InoLib<CR>", "Open library manager" },
      { "<leader>am", "<cmd>InoMonitor<CR>", "Open serial monitor" },
      { "<leader>ap", "<cmd>InoSelectPort<CR>", "Select Arduino port" },
      { "<leader>ar", "<cmd>InoUploadReset<CR>", "Upload with manual reset" },
      { "<leader>as", "<cmd>InoStatus<CR>", "Show board/port status" },
      { "<leader>au", "<cmd>InoUpload<CR>", "Upload sketch to board" },
    }

    local function set_arduino_maps(bufnr)
      for _, item in ipairs(arduino_maps) do
        vim.keymap.set("n", item[1], item[2], { buffer = bufnr, silent = true, desc = item[3] })
      end
    end

    set_arduino_maps(vim.api.nvim_get_current_buf())
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "arduino",
      callback = function(args)
        set_arduino_maps(args.buf)
      end,
    })
  end,

  dependencies = {
    "nvim-telescope/telescope.nvim",
    "neovim/nvim-lspconfig",
  },
}
