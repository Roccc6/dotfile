local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Write file" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit window" })

map("n", "<leader>bn", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<leader>bp", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete buffer" })

map("n", "<leader>e", "<cmd>Explore<CR>", { desc = "Open file explorer" })
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

map("n", "<leader>tt", "<cmd>belowright split | terminal<CR>", { desc = "Open terminal" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Leave terminal mode" })

map("n", "<leader>x", function()
  vim.cmd.write()
  vim.fn.system({ "chmod", "+x", vim.fn.expand("%:p") })
  vim.notify("Made executable: " .. vim.fn.expand("%:t"))
end, { desc = "Make current file executable" })

-- <leader>rr avoids the old <leader>r / <leader>rn prefix conflict.
map("n", "<leader>rr", function()
  vim.cmd.write()

  local file = vim.fn.shellescape(vim.fn.expand("%:p"))
  local ft = vim.bo.filetype
  local commands = {
    go = "go run " .. file,
    javascript = "node " .. file,
    lua = "lua " .. file,
    python = "python3 " .. file,
    sh = "bash " .. file,
    typescript = "npx tsx " .. file,
  }

  local command = commands[ft]
  if not command then
    vim.notify("No run command configured for filetype: " .. ft, vim.log.levels.WARN)
    return
  end

  vim.cmd("belowright split | terminal " .. command)
end, { desc = "Run current file" })

-- blink.cmp owns insert-mode completion mappings (including Tab and Enter).
-- Replace native gr* aliases, so the requested `gr` has no prefix delay.
for _, lhs in ipairs({ "grn", "gra", "grr", "gri", "grt", "grx" }) do
  pcall(vim.keymap.del, "n", lhs)
end
