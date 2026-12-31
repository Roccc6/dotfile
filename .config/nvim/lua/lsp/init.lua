vim.diagnostic.config({
  virtual_text = { severity = { min = vim.diagnostic.severity.WARN }, spacing = 2 },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = true,
  },
})

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show line diagnostics" })
vim.keymap.set("n", "[d", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Previous diagnostic" })
vim.keymap.set("n", "]d", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Next diagnostic" })

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp", { clear = true }),
  callback = function(event)
    local opts = { buffer = event.buf, silent = true }

    vim.bo[event.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

    -- blink.cmp handles autocompletion; native omnifunc remains a fallback.

    vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
    vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover documentation" }))
    vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "List references" }))
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename symbol" }))
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Code action" }))
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, vim.tbl_extend("force", opts, { desc = "Go to declaration" }))
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, vim.tbl_extend("force", opts, { desc = "Go to implementation" }))
    vim.keymap.set("n", "gy", vim.lsp.buf.type_definition, vim.tbl_extend("force", opts, { desc = "Go to type definition" }))
    vim.keymap.set("n", "<leader>ls", vim.lsp.buf.signature_help, vim.tbl_extend("force", opts, { desc = "Function signature" }))
    vim.keymap.set("n", "<leader>lc", vim.lsp.codelens.run, vim.tbl_extend("force", opts, { desc = "Run code lens" }))
  end,
})

local servers = {
  pyright = "pyright-langserver",
  gopls = "gopls",
  bashls = "bash-language-server",
  intelephense = "intelephense",
  lua_ls = "lua-language-server",
}

local capabilities = require("blink.cmp").get_lsp_capabilities()
local enabled = {}
for name, executable in pairs(servers) do
  local config = require("lsp." .. name)
  config.root_dir = function(bufnr, on_dir)
    local file = vim.api.nvim_buf_get_name(bufnr)
    if file == "" then return end
    -- Native root detection, with a directory workspace for standalone scripts.
    -- This also avoids Pyright's invalid "<default workspace root>" fallback.
    on_dir(vim.fs.root(bufnr, config.root_markers) or vim.fs.dirname(file))
  end
  vim.lsp.config(name, vim.tbl_deep_extend("force", { capabilities = capabilities }, config))
  if vim.fn.executable(executable) == 1 then
    table.insert(enabled, name)
  end
end

if #enabled > 0 then
  vim.lsp.enable(enabled)
end

vim.keymap.set("n", "<leader>ld", vim.diagnostic.setloclist, { desc = "Buffer diagnostics" })
vim.api.nvim_create_user_command("LspTools", function()
  local lines = {}
  for name, executable in pairs(servers) do
    local path = vim.fn.exepath(executable)
    lines[#lines + 1] = name .. ": " .. (path ~= "" and path or "MISSING: " .. executable)
  end
  table.sort(lines)
  vim.notify(table.concat(lines, "\n"))
end, { desc = "Show configured language-server paths" })
