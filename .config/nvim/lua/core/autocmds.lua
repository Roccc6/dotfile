local augroup = vim.api.nvim_create_augroup("user_core", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.hl.on_yank({ timeout = 120 })
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  callback = function(event)
    local path = vim.uv.fs_realpath(event.match) or event.match
    local dir = vim.fs.dirname(path)
    if dir then
      vim.fn.mkdir(dir, "p")
    end
  end,
})

vim.api.nvim_create_autocmd("TermOpen", {
  group = augroup,
  callback = function(event)
    vim.bo[event.buf].buflisted = false
  end,
})

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
  group = augroup,
  callback = function()
    if vim.o.buftype == "" then
      vim.cmd.checktime()
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "c", "go", "gomod", "gowork", "lua", "python", "sh", "bash", "php", "json", "yaml", "toml", "vim", "markdown" },
  callback = function(event)
    -- Avoid expensive parsing/index-like UI work on very large source files.
    local path = vim.api.nvim_buf_get_name(event.buf)
    local stat = vim.uv.fs_stat(path)
    if stat and stat.size > 1024 * 1024 then return end
    pcall(vim.treesitter.start, event.buf)
  end,
})

