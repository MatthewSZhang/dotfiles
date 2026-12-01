return {
  {
    "nvim-mini/mini.hipatterns",
    opts = {
      highlighters = {
        jupytext_cell = {
          pattern = "^# %%%%.*",
          group = "CursorLine",
          extmark_opts = {
            line_hl_group = "CursorLine",
          },
        },
      },
    },
  },
}
