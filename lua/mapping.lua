require("shared.mappings").setup()

return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      mappings = {
        n = {
          -- Replaces Astro's default <Leader>c (close buffer): copying to the
          -- system clipboard is the preferred meaning of <Leader>c.
          -- (Visual-mode <Leader>c is set in lua/shared/mappings.lua, which also
          -- covers VSCode-Nvim where AstroCore is not loaded.)
          ["<Leader>c"] = { '"+y', desc = "Copy to system clipboard (+)" },
          ["<Leader>e"] = { "<Cmd>Neotree toggle<CR>", desc = "Toggle Explorer Tree to the right" },
          ["<Leader><Left>"] = { "<Cmd>tabprevious<CR>", desc = "Previous tab" },
          ["<Leader><Right>"] = { "<Cmd>tabnext<CR>", desc = "Next tab" },
          ["<Leader>bn"] = { "<Cmd>enew<CR>", desc = "New buffer" },
          -- Ctrl+Q quits everything but confirms on unsaved buffers (like <Leader>Q);
          -- Ctrl+Shift+Q is the nuclear option. Replaces Astro's default <C-Q> = q!,
          -- which force-quit the current window and discarded changes with no prompt.
          -- NOTE: needs a terminal that sends Ctrl+Shift+Q distinctly (kitty protocol);
          -- in a legacy terminal both chords may arrive as plain Ctrl+Q.
          ["<C-q>"] = { "<Cmd>confirm qall<CR>", desc = "Quit all (confirm unsaved)" },
          ["<C-S-q>"] = { "<Cmd>qall!<CR>", desc = "Force quit all (discard changes)" },
        },
      },
    },
  },
}
