-- Always open Neo-tree on the right, whichever way it is opened.
-- AstroNvim/neo-tree default to the left; the custom <Leader>e mapping used
-- `Neotree toggle right`, but Astro's <Leader>o (focus) and startup behaviour
-- used the default left position. Setting the global window position here
-- makes every entry point (<Leader>e, <Leader>o, :Neotree, startup) agree.
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    window = {
      position = "right",
    },
  },
}
