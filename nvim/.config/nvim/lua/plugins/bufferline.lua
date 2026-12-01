-- Close the current buffer but keep every window (pane) open.
-- Plain `:bd` closes all windows that show the buffer. Users want the layout to stay.
--
-- Input:  none (acts on the current buffer).
-- Output: none. Side effects: each window that shows the buffer switches to the
--         alternate buffer, else the previous listed buffer, else a new empty buffer.
-- Errors: if the buffer has unsaved changes, `:bdelete` fails with E89 and the
--         buffer stays open. Windows are already switched at that point, so the
--         switch is undone by restoring the buffer in those windows.
local function close_buffer_keep_window()
  local buf = vim.api.nvim_get_current_buf()
  local wins = vim.fn.win_findbuf(buf)

  -- Pick a replacement buffer: alternate buffer first, then any other listed buffer.
  local target = vim.fn.bufnr('#')
  if target == buf or target < 0 or not vim.bo[target].buflisted then
    target = nil
    for _, b in ipairs(vim.api.nvim_list_bufs()) do
      if b ~= buf and vim.bo[b].buflisted then
        target = b
        break
      end
    end
  end
  -- No other buffer exists: create an empty one so the window survives.
  if not target then
    target = vim.api.nvim_create_buf(true, false)
  end

  for _, win in ipairs(wins) do
    vim.api.nvim_win_set_buf(win, target)
  end

  local ok, err = pcall(vim.cmd, 'bdelete ' .. buf)
  if not ok then
    -- Restore the original buffer (for example, unsaved changes).
    for _, win in ipairs(wins) do
      if vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_set_buf(win, buf)
      end
    end
    vim.notify(err, vim.log.levels.ERROR)
  end
end

return {
  'akinsho/bufferline.nvim',
  dependencies = 'nvim-tree/nvim-web-devicons',
  lazy = false,
  keys = {
      { "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev Buffer" },
      { "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer" },
      { "<leader>bd", close_buffer_keep_window, desc = "Close Buffer" },
  },
  opts = {
      options = {
          always_show_bufferline = false,
          offsets = {
              {
                  filetype = "neo-tree",
                  text = "Neo-tree",
                  highlight = "Directory",
                  text_align = "left",
              },
          },
      },
  },
  config = function(_, opts)
      require("bufferline").setup(opts)
  end,
}
