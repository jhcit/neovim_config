require("codecompanion").setup({
  adapters = {
    http = {
      ollama = function()
        return require("codecompanion.adapters").extend("ollama", {
          env = {
            url = "http://jhcit-ai-work:11434",
          },
          schema = {
            model = {
              default = "qwen2.5-coder:14b",
            },
            num_ctx = {
              default = 8192, -- Keeps KV cache small so it stays inside 12GB VRAM
            },
          },
        })
      end,
    },
  },
  interactions = {
    chat = { adapter = "ollama" },
    inline = { adapter = "ollama" },
    cmd = { adapter = "ollama" },
  },
})

-- Keymaps for editing and chat
vim.keymap.set({ "n", "v" }, "<leader>ai", "<cmd>CodeCompanion<cr>", { desc = "AI Inline Edit" })
vim.keymap.set({ "n", "v" }, "<leader>ac", "<cmd>CodeCompanionChat Toggle<cr>", { desc = "AI Chat Toggle" })
vim.keymap.set("v", "<leader>aa", "<cmd>CodeCompanionChat Add<cr>", { desc = "Add selection to AI Chat" })
