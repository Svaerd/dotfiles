require "nvchad.autocmds"

-- Native debounced auto-save (5 minutes after the last edit).
local api = vim.api
local autosave_delay_ms = 5 * 60 * 1000
local autosave_timers = {}
local autosave_group = api.nvim_create_augroup("NativeAutoSave", { clear = true })

local function can_autosave(buf)
  if not api.nvim_buf_is_valid(buf) then
    return false
  end
  local bo = vim.bo[buf]
  return bo.buftype == "" and bo.modifiable and not bo.readonly and bo.modified and api.nvim_buf_get_name(buf) ~= ""
end

local function cancel_timer(buf)
  local timer = autosave_timers[buf]
  if timer then
    autosave_timers[buf] = nil
    if not timer:is_closing() then
      timer:stop()
      timer:close()
    end
  end
end

api.nvim_create_autocmd({ "InsertLeave", "TextChanged" }, {
  group = autosave_group,
  callback = function(args)
    local buf = args.buf
    cancel_timer(buf)
    if not can_autosave(buf) then
      return
    end

    local timer = vim.uv.new_timer()
    if not timer then
      return
    end
    autosave_timers[buf] = timer
    timer:start(autosave_delay_ms, 0, function()
      vim.schedule(function()
        cancel_timer(buf)
        if can_autosave(buf) then
          api.nvim_buf_call(buf, function()
            vim.cmd "silent! update"
          end)
        end
      end)
    end)
  end,
})

api.nvim_create_autocmd({ "BufWritePost", "BufDelete", "BufWipeout" }, {
  group = autosave_group,
  callback = function(args)
    cancel_timer(args.buf)
  end,
})
