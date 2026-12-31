local function listed_buffer_count()
  local count = 0
  for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[bufnr].buflisted then
      count = count + 1
    end
  end
  return "buf " .. count
end

require("lualine").setup({
  options = {
    theme = "catppuccin-mocha",
    icons_enabled = false,
    globalstatus = true,
    section_separators = "",
    component_separators = "",
    disabled_filetypes = {
      statusline = { "netrw" },
    },
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff" },
    lualine_c = {
      {
        "filename",
        path = 1,
      },
    },
    lualine_x = {
      {
        "diagnostics",
        sources = { "nvim_diagnostic" },
      },
      "filetype",
    },
    lualine_y = { listed_buffer_count, "progress" },
    lualine_z = { "location" },
  },
})
