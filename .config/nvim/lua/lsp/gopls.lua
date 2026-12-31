return {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gowork" },
  root_markers = {
    "go.work",
    "go.mod",
    ".git",
  },
  settings = {
    gopls = {
      -- Keep background analysis modest; use standard gofmt via Conform.
      staticcheck = false,
    },
  },
}
