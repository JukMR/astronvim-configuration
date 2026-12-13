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
        },
      },
    },
  },
}
