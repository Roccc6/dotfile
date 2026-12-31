require("catppuccin").setup({
  flavour = "mocha",
  no_italic = true,
  -- Native HTML/Markdown syntax may be loaded later by documentation windows.
  -- Define these now so its `highlight default` cannot reintroduce italics.
  custom_highlights = function(colors)
    return {
      htmlItalic = { fg = colors.text },
      htmlBoldItalic = { fg = colors.text, bold = true },
      htmlUnderlineItalic = { fg = colors.text, underline = true },
      htmlBoldUnderlineItalic = { fg = colors.text, bold = true, underline = true },
    }
  end,
  integrations = {
    native_lsp = {
      enabled = true,
    },
  },
})

vim.cmd.colorscheme("catppuccin")
