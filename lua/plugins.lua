-- ~/.config/nvim/lua/plugins.lua
require("lazy").setup({
  rocks = {
    enabled = false,
  },
  spec = {
    -- [Git integration]
    { "tpope/vim-fugitive" },

    -- [Local + Remote SSH Directory Editor]
    {
      "stevearc/oil.nvim",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      opts = {
        view_options = { show_hidden = true },
      },
      keys = {
        { "-", "<cmd>Oil<cr>", desc = "Open parent directory (Oil)" },
      },
    },

    -- [File Tree / Explorer]
    {
      "nvim-tree/nvim-tree.lua",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      opts = {
        sync_root_with_cwd = true,
        respect_buf_cwd = true,
        filters = { git_ignored = false },
      },
      keys = {
        { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Toggle NvimTree" },
      },
    },

    -- [AI Assistant]
    {
      "olimorris/codecompanion.nvim",
      dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
      },
      config = function()
        local ok, _ = pcall(require, "config.codecompanion")
        if not ok then
          -- Fallback default pointing to your Ollama workstation
          require("codecompanion").setup({
            adapters = {
              ollama = function()
                return require("codecompanion.adapters").extend("ollama", {
                  env = { url = "http://jhcit-ai-work:11434" },
                  schema = { model = { default = "qwen2.5-coder:14b" } },
                })
              end,
            },
            strategies = {
              chat = { adapter = "ollama" },
              inline = { adapter = "ollama" },
            },
          })
        end
      end,
    },

    -- [Debugging]
    { "mfussenegger/nvim-dap" },
    {
      "rcarriga/nvim-dap-ui",
      dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
      config = function()
        local dap, dapui = require("dap"), require("dapui")
        dapui.setup()
        dap.listeners.before.attach.dapui_config = function() dapui.open() end
        dap.listeners.before.launch.dapui_config = function() dapui.open() end
        dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
        dap.listeners.before.event_exited.dapui_config = function() dapui.close() end
      end,
    },

    -- [Lua API Help]
    {
      "folke/lazydev.nvim",
      ft = "lua",
      opts = {
        library = {
          { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        },
      },
    },

    -- [LSP Management]
    {
      "neovim/nvim-lspconfig",
      dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
      },
      config = function()
        require("mason").setup()
        require("mason-lspconfig").setup({
          ensure_installed = {
            "rust_analyzer",
            "pyright",
            "clangd",
            "lua_ls",
            "yamlls",   -- Great for docker-compose.yml
            "dockerls", -- Great for Dockerfiles
          },
          automatic_enable = true,
        })

        vim.api.nvim_create_autocmd("LspAttach", {
          callback = function(event)
            local opts = { buffer = event.buf, remap = false }
            vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
            vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
            vim.keymap.set("n", "<leader>vws", vim.lsp.buf.workspace_symbol, opts)
            vim.keymap.set("n", "<leader>vd", vim.diagnostic.open_float, opts)
            vim.keymap.set("n", "[d", vim.diagnostic.goto_next, opts)
            vim.keymap.set("n", "]d", vim.diagnostic.goto_prev, opts)
            vim.keymap.set("n", "<leader>vca", vim.lsp.buf.code_action, opts)
            vim.keymap.set("n", "<leader>vrr", vim.lsp.buf.references, opts)
            vim.keymap.set("n", "<leader>vrn", vim.lsp.buf.rename, opts)
          end,
        })

        vim.lsp.config("clangd", {
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=never",
          },
          capabilities = {
            offsetEncoding = { "utf-16" },
          },
        })
      end,
    },

    -- [Autocompletion]
    {
      "hrsh7th/nvim-cmp",
      dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
      },
      config = function()
        local cmp = require("cmp")
        cmp.setup({
          mapping = cmp.mapping.preset.insert({
            ["<C-Space>"] = cmp.mapping.complete(),
            ["<CR>"] = cmp.mapping.confirm({ select = true }),
            ["<Tab>"] = cmp.mapping.select_next_item(),
            ["<S-Tab>"] = cmp.mapping.select_prev_item(),
          }),
          sources = cmp.config.sources({
            { name = "nvim_lsp" },
            { name = "buffer" },
            { name = "path" },
          }),
        })
      end,
    },

    -- [Fuzzy Finder]
    {
      "nvim-telescope/telescope.nvim",
      tag = "0.1.8",
      dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope-live-grep-args.nvim",
      },
      config = function()
        local telescope = require("telescope")
        local builtin = require("telescope.builtin")
        telescope.load_extension("live_grep_args")

        vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
        vim.keymap.set("n", "<leader>fg", function()
          telescope.extensions.live_grep_args.live_grep_args()
        end, { desc = "Live grep with args" })
        vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })
      end,
    },
  },
})

