return {
  "mg979/vim-visual-multi",
  -- Lazy-load on first use of its default keys instead of at startup.
  keys = {
    { "<C-n>", mode = { "n", "x" } },
    { "<C-Down>", mode = { "n", "x" } },
    { "<C-Up>", mode = { "n", "x" } },
  },
}
