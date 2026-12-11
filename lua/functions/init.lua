local rust_tools = require("functions.rust")

-- Skapa kommandot :Clippy
vim.api.nvim_create_user_command("Clippy", function(opts)
  rust_tools.run_clippy(opts.args)
end, {
  nargs = "*",
  desc = "Run clippy and put the result in quickfix",
})

vim.api.nvim_create_user_command("Cargo", function(opts)
  rust_tools.run_clippy(opts.args)
end, {
  nargs = "*",
  desc = "Run Cargo and put the result in quickfix",
})

-- Nu kan du även återanvända funktionen direkt i ett kortkommando eller autocmd:
vim.keymap.set("n", "<leader>cc", function()
  rust_tools.run_clippy("--all-targets")
end, { desc = "Kör Cargo Clippy (alla targets)" })

local term = require("functions.terminal")

vim.keymap.set("n", "<leader>to", function()
  term.open()
end, { desc = "Öppna ny numrerad terminal" })

vim.keymap.set("n", "<leader>tr", function()
  term.open("cargo run")
end, { desc = "Kör cargo run i ny terminal" })

vim.keymap.set("n", "<leader>tc", function()
  term.close()
end, { desc = "Välj terminalnummer att stänga" })

vim.keymap.set("n", "<leader>t1", function()
  term.close(1)
end, { desc = "Stäng Terminal #1" })

vim.keymap.set("n", "<leader>tX", function()
  term.close_all()
end, { desc = "Stäng alla terminaler" })

