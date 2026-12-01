return {
  "SUSTech-data/neopyter",
  dependencies = {
    "AbaoFromCUG/websocket.nvim", -- for mode='direct'
  },

  opts = {
    mode = "direct",
    remote_address = "127.0.0.1:9001",
    file_pattern = { "*.ju.*" },
    highlight = {
      enable = false,
    },
    on_attach = function(buf)
      local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { desc = desc, buffer = buf })
      end

      -- same, recommend the former, but the latter is silent
      map("n", "<localleader>ir", "<cmd>Neopyter execute kernelmenu:restart<cr>", "restart kernel")
      -- map("n", "<space>nt", "<cmd>Neopyter kernel restart<cr>", "restart kernel")
      map("n", "<localleader>ia", "<cmd>Neopyter run all<cr>", "run all cells")
      map("n", "<localleader>is", "<cmd>Neopyter sync current<cr>", "sync current file")
      map("n", "<localleader>r", "<cmd>Neopyter execute notebook:run-cell<cr>", "run selected")
      map(
        "n",
        "<localleader><cr>",
        "<cmd>Neopyter execute notebook:run-cell-and-select-next<cr>",
        "run selected and select next"
      )
      -- cell editing
      map("n", "<localleader>a", function()
        local row = vim.api.nvim_win_get_cursor(0)[1]
        vim.api.nvim_buf_set_lines(buf, row - 1, row - 1, false, { "# %%", "" })
        vim.api.nvim_win_set_cursor(0, { row + 1, 0 })
      end, "add cell")

      map("n", "<localleader>d", function()
        local start_line = vim.fn.search("^# %%", "bcnW")
        start_line = start_line == 0 and 1 or start_line

        local next_line = vim.fn.search("^# %%", "nW")
        local end_line = next_line == 0 and vim.fn.line("$") or (next_line - 1)

        vim.api.nvim_buf_set_lines(buf, start_line - 1, end_line, false, {})
      end, "delete cell")
    end,
  },
}
