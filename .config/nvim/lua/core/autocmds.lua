vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "lua", "vim", "markdown" },
  callback = function(event)
    pcall(vim.treesitter.start, event.buf)
  end,
})
