return {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = {
    "pyproject.toml",
    "setup.py",
    "setup.cfg",
    "requirements.txt",
    ".git",
  },
  before_init = function(_, config)
    -- Prefer the project's venv, then an activated venv, then system Python.
    local root = config.root_dir or vim.fn.getcwd()
    local candidates = { root .. "/.venv/bin/python", root .. "/venv/bin/python" }
    if vim.env.VIRTUAL_ENV then candidates[#candidates + 1] = vim.env.VIRTUAL_ENV .. "/bin/python" end
    candidates[#candidates + 1] = vim.fn.exepath("python3")
    for _, python in ipairs(candidates) do
      if vim.fn.executable(python) == 1 then
        config.settings.python.pythonPath = python
        break
      end
    end
  end,
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        diagnosticMode = "openFilesOnly",
        typeCheckingMode = "basic",
        useLibraryCodeForTypes = true,
      },
    },
  },
}
