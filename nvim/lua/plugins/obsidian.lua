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
  },
}
