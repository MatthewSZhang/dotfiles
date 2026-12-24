return {
  "linux-cultist/venv-selector.nvim",
  opts = {
    search = {
      miniforge = {
        command = "fd '/bin/python$' ~/miniforge3/envs --full-path --color never",
        type = "anaconda",
      },
    },
    options = {
      log_level = "debug",
    },
  },
}
