return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  ft = "markdown",
  opts = {
    legacy_commands = false,
    workspaces = {
      {
        name = "personal",
        path = "~/Documents/obsidian/obsidian_personal",
      },
    },
    picker = {
      name = "snacks.picker",
    },
    daily_notes = {
      folder = "Daily", -- Relative to vault root
      date_format = "%Y-%m-%d",
      template = "Templates/Daily template.md",
    },
  },
}
