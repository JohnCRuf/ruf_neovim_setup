return {
  -- Core Mason
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  -- Bridge between Mason and lspconfig
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
        "r_language_server", -- R
        "julials", -- Julia
        "fortls", -- Fortran
        "pyright", -- Python (example)
      },
      automatic_installation = true,
    },
  },
  -- Optional: auto-install formatters/linters/other CLIs
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        -- add non-LSP tools here if you like
        -- e.g. "stylua", "isort", "black", "cpplint"
      },
      run_on_start = true,
    },
  },
}
