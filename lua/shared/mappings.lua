local M = {}

function M.setup()
  -- Run `cmd` (list form) over lines first..last, replacing them only on success.
  -- On failure the buffer is left untouched (previously a failed jq/sort
  -- replaced the selected/whole buffer with the command's error output).
  local function filter_lines(first, last, cmd, label)
    local lines = vim.api.nvim_buf_get_lines(0, first - 1, last, false)
    if #lines == 0 then return end
    local output = vim.fn.system(cmd, table.concat(lines, "\n") .. "\n")
    if vim.v.shell_error ~= 0 then
      vim.notify(("%s failed (exit %d), buffer unchanged"):format(label, vim.v.shell_error), vim.log.levels.WARN)
      return
    end
    local out = vim.split(output, "\n", { plain = true })
    if out[#out] == "" then table.remove(out) end -- trailing newline of the output
    local view = vim.fn.winsaveview()
    vim.api.nvim_buf_set_lines(0, first - 1, last, false, out)
    vim.fn.winrestview(view)
  end

  local function visual_range()
    local from = vim.fn.getpos("v")[2]
    local to = vim.fn.getpos(".")[2]
    return math.min(from, to), math.max(from, to)
  end

  -- Move the current line. Previous `ddkP`/`ddp` clobbered the unnamed register
  -- (breaking clipboard yanks), ignored counts, and errored at the boundaries.
  local function move_line(delta)
    local target = vim.fn.line "." + delta
    if target < 1 or target > vim.fn.line "$" then return end
    vim.cmd(delta < 0 and "m .-2" or "m .+1")
    vim.cmd "normal! =="
  end

  local function jq_range(first, last) filter_lines(first, last, { "jq", "." }, "jq") end
  local function jq_visual()
    local first, last = visual_range()
    jq_range(first, last)
  end
  local function sort_range(args)
    return function(first, last) filter_lines(first, last, vim.list_extend({ "sort" }, args), "sort") end
  end
  local function sort_visual(args)
    return function()
      local first, last = visual_range()
      sort_range(args)(first, last)
    end
  end

  -- Visual Mode
  vim.keymap.set("v", "<M-up>", ":m '<-2<CR>gv=gv", { desc = "Move selection one line up" })
  vim.keymap.set("v", "<M-down>", ":m '>+1<CR>gv=gv", { desc = "Move selection one line down" })
  vim.keymap.set("v", "<M-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection one line up" })
  vim.keymap.set("v", "<M-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection one line down" })
  vim.keymap.set("v", "<Leader>y", '"+y', { desc = "Copy to system clipboard (+)" })
  vim.keymap.set("v", "<Leader>c", '"+y', { desc = "Copy to system clipboard (+)" })
  vim.keymap.set("v", "<Leader>x", '"+ygv"_d', { desc = "Cut to system clipboard (+)" })
  vim.keymap.set("v", "<Leader>j", jq_visual, { desc = "Format selected JSON with jq" })

  -- Normal Mode
  vim.keymap.set("n", "<Leader>w", "<Cmd>w<CR>", { desc = "Save file" })
  -- NOTE: trailing-whitespace trimming on save is handled by the BufWritePre
  -- autocmd in lua/options.lua; the old manual <Leader>s mapping was removed.
  vim.keymap.set("n", "<Leader>W", ":noa w<CR>", { desc = "Save file without applying formatting" })
  vim.keymap.set("n", "<Leader>a", "ggVG", { desc = "Select all" })
  vim.keymap.set("n", "<M-up>", function() move_line(-1) end, { desc = "Move line one line up" })
  vim.keymap.set("n", "<M-down>", function() move_line(1) end, { desc = "Move line one line down" })
  vim.keymap.set("n", "<M-k>", function() move_line(-1) end, { desc = "Move line one line up" })
  vim.keymap.set("n", "<M-j>", function() move_line(1) end, { desc = "Move line one line down" })
  vim.keymap.set("n", "<Leader>z", ":set wrap!<CR>", { desc = "toggle wrap" })
  vim.keymap.set("n", "<M-z>", ":set wrap!<CR>", { desc = "toggle wrap" })
  vim.keymap.set("n", "<Leader>y", '"+y', { desc = "Copy to system clipboard (+)" })
  -- Copy to system clipboard in normal mode too (operator+motion). In terminal
  -- Nvim this replaces Astro's <Leader>c close-buffer mapping (see lua/mapping.lua);
  -- in VSCode-Nvim AstroCore is not loaded, so this shared mapping is the one used.
  vim.keymap.set("n", "<Leader>c", '"+y', { desc = "Copy to system clipboard (+)" })
  vim.keymap.set("n", "<Leader>x", '"+ygv"_d', { desc = "Cut to system clipboard (+)" })
  vim.keymap.set("n", "<Leader>j", function() jq_range(1, vim.fn.line "$") end, { desc = "Format full json with jq" })
  -- Center on search matches. The old `:set hlsearch<CR>` suffix ran on every
  -- single n/N press; hlsearch is already on by default.
  vim.keymap.set("n", "n", "nzzzv", { desc = "When searching for next term center screen" })
  vim.keymap.set("n", "N", "Nzzzv", { desc = "When searching for prev term center screen" })
  vim.keymap.set("n", "<Leader>\\", ":set list!<CR>", { desc = "Toggle list" })
  -- NOTE: the old <Leader>` (gggqG whole-buffer gq reflow) was removed: it
  -- silently reflows code/comments with no guard. Formatting on save covers it.

  -- Insert Mode
  vim.keymap.set("i", "<M-d>", "<C-o>dw", { desc = "Delete forward word" })
  vim.keymap.set("i", "<C-Del>", "<C-o>dw", { desc = "Delete forward word" })
  vim.keymap.set("i", "<C-a>", "<C-o>0", { desc = "Go to beginning of the line" })
  vim.keymap.set("i", "<C-e>", "<C-o>$", { desc = "Go to end of line" })
  vim.keymap.set("i", "<C-BS>", "<C-w>", { desc = "Delete previous word" })
  vim.keymap.set("i", "<C-Backspace>", "<C-w>", { desc = "Delete previous word" })

  -- Visual-only mode (no select mode)
  vim.keymap.set("x", "<Leader>p", '"_dP', { desc = "Paste without overwriting register" })

  -- Sort / dedup lines (guarded: buffer unchanged if the command fails)
  vim.keymap.set("v", "<Leader>sa", sort_visual {}, { desc = "Sort selected lines ascending" })
  vim.keymap.set("v", "<Leader>sd", sort_visual { "-r" }, { desc = "Sort selected lines descending" })
  vim.keymap.set("v", "<Leader>su", sort_visual { "-u" }, { desc = "Sort selected lines & remove duplicates" })
  vim.keymap.set(
    "n",
    "<Leader>sa",
    function() sort_range {}(1, vim.fn.line "$") end,
    { desc = "Sort entire file ascending" }
  )
  vim.keymap.set(
    "n",
    "<Leader>sd",
    function() sort_range { "-r" }(1, vim.fn.line "$") end,
    { desc = "Sort entire file descending" }
  )
  vim.keymap.set(
    "n",
    "<Leader>su",
    function() sort_range { "-u" }(1, vim.fn.line "$") end,
    { desc = "Sort entire file & remove duplicates" }
  )
end

return M
