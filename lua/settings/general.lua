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

vim.opt.termguicolors = true
vim.cmd.colorscheme("industry")

local hl = vim.api.nvim_set_hl
local black       = "#000000"
local white       = "#FFFFFF"
local soft_white  = "#D8D8D8"
local yellow      = "#FFD700"
local soft_yellow = "#EBCB8B"

-- Pure black background & crisp white base text
hl(0, "Normal",       { bg = black, fg = white })
hl(0, "NormalFloat",  { bg = black, fg = white })
hl(0, "SignColumn",   { bg = black })
hl(0, "EndOfBuffer",  { bg = black, fg = black })

-- Soft white comments & line numbers (zero blue/grey)
hl(0, "Comment",      { fg = soft_white, italic = true })
hl(0, "LineNr",       { bg = black, fg = soft_white })
hl(0, "CursorLineNr", { bg = black, fg = yellow, bold = true })

-- Pure white & yellow syntax groups
hl(0, "Constant",     { fg = yellow })
hl(0, "String",       { fg = soft_yellow })
hl(0, "Number",       { fg = yellow })
hl(0, "Boolean",      { fg = yellow })
hl(0, "Identifier",   { fg = white })
hl(0, "Function",     { fg = white, bold = true })
hl(0, "Statement",    { fg = yellow, bold = true })
hl(0, "Keyword",      { fg = yellow, bold = true })
hl(0, "PreProc",      { fg = soft_white })
hl(0, "Type",         { fg = white, bold = true })
hl(0, "Special",      { fg = soft_yellow })
hl(0, "Operator",     { fg = white })

-- UI & diagnostics (only black, white, and yellow)
hl(0, "Visual",          { bg = "#333333" })
hl(0, "Search",          { bg = yellow, fg = black, bold = true })
hl(0, "IncSearch",       { bg = white, fg = black, bold = true })
hl(0, "Directory",       { fg = white, bold = true })
hl(0, "Error",           { bg = black, fg = yellow, bold = true })
hl(0, "ErrorMsg",        { bg = black, fg = yellow, bold = true })
hl(0, "DiagnosticError", { fg = yellow })
hl(0, "DiagnosticWarn",  { fg = soft_yellow })
hl(0, "DiagnosticInfo",  { fg = white })
hl(0, "DiagnosticHint",  { fg = soft_white })

