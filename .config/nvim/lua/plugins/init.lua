-- Existing plugins retain their locked revisions; new ones use stable tags.
-- nvim-treesitter has no release tags: its tested main revision is in the lockfile.
-- No update/build/install hooks run on normal startup.
vim.pack.add({
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  { src = "https://github.com/nvim-lualine/lualine.nvim" },
  { src = "https://github.com/echasnovski/mini.pairs", name = "mini.pairs" },
  { src = "https://github.com/echasnovski/mini.pick", name = "mini.pick" },
  { src = "https://github.com/Saghen/blink.cmp", version = "v1.10.2" },
  { src = "https://github.com/stevearc/conform.nvim", version = "v9.1.0" },
  { src = "https://github.com/lewis6991/gitsigns.nvim", version = "v2.1.0" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
}, { confirm = false })

require("plugins.catppuccin")
require("plugins.lualine")
require("plugins.mini-pairs")
require("plugins.mini-pick")
require("plugins.which-key")
require("plugins.blink")
require("plugins.conform")
require("plugins.gitsigns")
require("plugins.treesitter")
