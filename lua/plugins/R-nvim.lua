return {
  {
    "R-nvim/R.nvim",
    lazy = false,
    config = function()
      require("r").setup({
        -- use Neovim’s built-in terminal (internal console)
        external_term = "internal",

        -- make the console appear in a RIGHT vertical split when there’s room

        -- (optional) auto-start R as soon as you open an R buffer

        -- (optional) lightweight keymaps so you can just press <CR> to send
        -- hook = {
        --   on_filetype = function()
        --     -- Normal mode: send current line with <Enter>
        --     vim.keymap.set("n", "<CR>", "<Plug>RDSendLine", { buffer = true, silent = true })
        --     -- Visual mode: send selection with <Enter>
        --     vim.keymap.set("v", "<CR>", "<Plug>RSendSelection", { buffer = true, silent = true })
        --   end,
        -- },
        -- R_args = { "--quiet", "--no-save" },
      })
      -- Prefer vertical splits on the RIGHT (so console opens right side)
      vim.opt.splitright = true
    end,
  },
}
