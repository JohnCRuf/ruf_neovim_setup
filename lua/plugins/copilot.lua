return {
  -- Core Copilot (inline ghost text)
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      suggestion = { enabled = true, auto_trigger = true, keymap = { accept = "<M-l>" } },
      panel = { enabled = false },
      filetypes = { markdown = true, gitcommit = true, ["*"] = true },
    },
  },
  -- Make Copilot a completion source for nvim-cmp (what LazyVim uses)
  {
    "zbirenbaum/copilot-cmp",
    dependencies = { "zbirenbaum/copilot.lua" },
    config = function()
      require("copilot_cmp").setup()
    end,
  },
}
