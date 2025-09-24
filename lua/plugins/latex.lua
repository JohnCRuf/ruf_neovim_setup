return {
  -- LaTeX support
  {
    "lervag/vimtex",
    ft = { "tex" },
    init = function()
      -- Use latexmk as compiler
      vim.g.vimtex_compiler_method = "latexmk"
      -- Viewer: zathura, skim, etc. (pick one installed on your system)
      vim.g.vimtex_view_method = "zathura"
    end,
  },
  -- Treesitter grammar
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "latex" })
    end,
  },
}
