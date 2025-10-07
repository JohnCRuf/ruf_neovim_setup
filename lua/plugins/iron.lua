-- ~/.config/nvim/lua/plugins/iron.lua
return {
  {
    "Vigemus/iron.nvim",
    ft = { "r", "rmd", "qmd", "quarto" },
    config = function()
      local iron = require("iron.core")
      local view = require("iron.view")

      iron.setup({
        config = {
          repl_definition = {
            r = { command = { "R", "--quiet", "--no-save" } }, -- or { "radian" }
          },
          repl_filetype = function(_, ft) return ft end,          -- keep ft = "r"
          repl_open_cmd = view.split.vertical.botright(78),
        },
        ignore_blank_lines = true,
      })

      -- Command: open REPL in *this file's* directory
      vim.api.nvim_create_user_command("IronReplHere", function()
        -- Map rmd/quarto to R
        local ft = vim.bo.filetype
        local repl_ft = (ft == "r" or ft == "rmd" or ft == "qmd" or ft == "quarto") and "r" or ft

        local bufdir = vim.fn.expand("%:p:h")
        if bufdir == "" then return end

        -- Save/temporarily set local cwd to the file's folder
        local prev = vim.fn.getcwd()
        vim.cmd("lcd " .. vim.fn.fnameescape(bufdir))

        -- Start the REPL in that cwd, then restore and return focus
        vim.schedule(function()
          vim.cmd("IronRepl " .. repl_ft)
          vim.cmd("wincmd p")                        -- go back to your code window
          vim.cmd("lcd " .. vim.fn.fnameescape(prev)) -- restore your previous cwd
        end)
      end, {})

      -- Shortcut: <leader>rr opens REPL in the file's dir
      vim.keymap.set("n", "<leader>rr", "<cmd>IronReplHere<CR>", { desc = "Iron: REPL here (file dir)" })

      -- (Optional) quick run line/selection
      vim.keymap.set("n", "<leader>rl", iron.send_line, { desc = "Iron: send line" })
      vim.keymap.set("v", "<leader>rs", iron.visual_send, { desc = "Iron: send selection" })
    end,
  },
}