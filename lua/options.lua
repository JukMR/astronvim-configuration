return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      options = {
        opt = {
          number = true,
          relativenumber = true,
          signcolumn = "yes:1", -- fixed width: no left-edge jitter when diagnostics/gitsigns appear
          scrolloff = 8, -- keep context around the cursor (was 0, the big VSCode comfort gap)
          sidescrolloff = 8,
          clipboard = "",
          colorcolumn = "120",
          textwidth = 120,
          expandtab = true,
          tabstop = 4,
          softtabstop = 4,
          shiftwidth = 4,
          showbreak = "↪\\",
          listchars = "tab:→ ,eol:↲,nbsp:␣,trail:•,extends:⟩,precedes:⟨",
        },
        g = {},
      },
      autocmds = {
        trim_whitespace = {
          {
            event = "BufWritePre",
            pattern = "*",
            callback = function(args)
              local buf = args.buf
              -- Markdown uses trailing double-spaces as meaningful line breaks.
              if vim.bo[buf].filetype == "markdown" then return end
              if not vim.bo[buf].modifiable or vim.bo[buf].readonly then return end
              -- Skip huge buffers/logs (bigfile.nvim also handles these, be safe anyway).
              if vim.api.nvim_buf_line_count(buf) > 10000 then return end
              local save = vim.fn.winsaveview()
              -- keeppatterns: trimming must not clobber the search register.
              vim.cmd [[keeppatterns %s/\s\+$//e]]
              vim.fn.winrestview(save)
            end,
          },
        },
      },
    },
  },
}
