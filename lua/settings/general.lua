-- Enable the system clipboard
if vim.env.SSH_TTY then
  local function paste()
    return {
      vim.fn.split(vim.fn.getreg(""), "\n"),
      vim.fn.getregtype(""),
    }
  end

  vim.g.clipboard = {
    name = "OSC 52",
    copy = {
      ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
      ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
    },
    paste = {
      ["+"] = paste,
      ["*"] = paste,
    },
  }
end

-- Add any other clean settings you want here
vim.g.mapleader = " "          -- Använd Space (Mellanslag) som din Leader-tangent
vim.opt.number = true          -- Show line numbers
-- vim.opt.relativenumber = true  -- Relative line numbers
vim.opt.shiftwidth = 4         -- Size of an indent
vim.opt.expandtab = true       -- Use spaces instead of tabs
vim.opt.tabstop = 4            -- Tabulator-bredd
vim.opt.termguicolors = true   -- Aktivera 24-bitars färger
vim.cmd([[colorscheme industry]])
