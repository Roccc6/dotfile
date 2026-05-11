vim.g.mapleader = " "
vim.g.maplocalleader = " "



-- Tab 确认当前补全项；没有补全菜单时正常缩进
vim.keymap.set("i", "<Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-y>"
  else
    return "<Tab>"
  end
end, {
  expr = true,
  desc = "Confirm completion or insert tab",
})

vim.keymap.set("i", "<C-l>", "<C-x><C-o>", {desc = "Trigger LSP completion",})

vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })
vim.keymap.set("v", "jk", "<Esc>", { desc = "Exit visual mode" })
