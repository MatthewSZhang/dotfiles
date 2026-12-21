return {
  -- Disable mini.pairs (LazyVim's default)
  { "nvim-mini/mini.pairs", enabled = false },

  -- Enable nvim-autopairs
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
    -- Optional: add treesitter integration for smarter pairing
    opts = {
      check_ts = true,
    },
  },
}
