-- This file simply bootstraps the installation of Lazy.nvim and then calls other files for execution
-- This file doesn't necessarily need to be touched, BE CAUTIOUS editing this file and proceed at your own risk.

-- NOTE: VSCode-Nvim does not use this file. VSCode's settings point
-- vscode-neovim at ~/.config/nvim-vscode/init.lua (a minimal config: shared
-- mappings + a few VSCode actions), so the old vscode stub / theme-changer /
-- early-return that lived here was dead code and has been removed. Terminal
-- Nvim and VSCode-Nvim therefore stay fully separate, with lua/shared/
-- mappings.lua as the one shared piece. See README.md.

local lazypath = vim.env.LAZY or vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not (vim.env.LAZY or (vim.uv or vim.loop).fs_stat(lazypath)) then
  -- stylua: ignore
  local result = vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
  if vim.v.shell_error ~= 0 then
    -- stylua: ignore
    vim.api.nvim_echo({ { ("Error cloning lazy.nvim:\n%s\n"):format(result), "ErrorMsg" }, { "Press any key to exit...", "MoreMsg" } }, true, {})
    vim.fn.getchar()
    vim.cmd.quit()
  end
end

vim.opt.rtp:prepend(lazypath)

-- validate that lazy is available
if not pcall(require, "lazy") then
  -- stylua: ignore
  vim.api.nvim_echo({ { ("Unable to load lazy from: %s\n"):format(lazypath), "ErrorMsg" }, { "Press any key to exit...", "MoreMsg" } }, true, {})
  vim.fn.getchar()
  vim.cmd.quit()
end

require "lazy_setup"
-- No polish.lua anymore: it was an inactive template (`return` on line 1).
-- Anything that needs to run last can go in a new lua/polish.lua + require here,
-- or better in the astrocore `autocmds`/`options` specs (see lua/options.lua).
