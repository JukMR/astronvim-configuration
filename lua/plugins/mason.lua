-- Customize Mason

---@type LazySpec
return {
  -- use mason-tool-installer for automatically installing Mason packages
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    -- overrides `require("mason-tool-installer").setup(...)`
    opts = {
      -- Make sure to use the names found in `:Mason`
      ensure_installed = {
        -- install language servers
        -- NOTE: `ty` (python.ty pack) and `debugpy` (python.base pack) are
        -- ensured by the astrocommunity python packs in lua/community.lua
        "lua-language-server",

        -- install formatters
        "stylua",

        -- install any other package
        "tree-sitter-cli",
      },
    },
  },
}
