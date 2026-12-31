-- ~/.config/nvim/lua/plugins.lua

require("lazy").setup({
  -- Fixar hererocks/luarocks-fel
  rocks = {
    enabled = false,
  },

  -- ALLA dina plugins ligger här inuti "spec"-blocket
  spec = {
--    -- [Färgtema]
--    {
--      "rebelot/kanagawa.nvim",
--      lazy = false,
--      priority = 1000,
--      config = function()
--        require("kanagawa").setup({
--          theme = "dragon",
--          background = {
--            dark = "dragon",
--            light = "lotus",
--          },
--        })
--        vim.cmd([[colorscheme kanagawa-dragon]])
--      end,
--    },

    -- [Git integration]
    { "tpope/vim-fugitive" },

    -- [Filträd / Explorer]
    {
      "nvim-tree/nvim-tree.lua",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      opts = {
        sync_root_with_cwd = true,
        respect_buf_cwd = true,
        filters = {
            git_ignored = false,
        },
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
        require("config.codecompanion")
      end,
    },

    -- [Debugging - Grunden]
    { "mfussenegger/nvim-dap" },

    -- [Lua API-hjälp för Neovim-config]
    {
      "folke/lazydev.nvim",
      ft = "lua",
      opts = {
        library = {
          { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        },
      },
    },

    -- [LSP-hantering]
    {
      "neovim/nvim-lspconfig",
      dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
      },
      config = function()
        require("mason").setup()
        require("mason-lspconfig").setup({
          ensure_installed = { "rust_analyzer", "pyright", "clangd", "lua_ls"}
        })
        -- Define global/buffer keymaps using autocmd instead of legacy on_attach
        vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(event)
          local opts = { buffer = event.buf, remap = false }
          vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
          vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
          vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end, opts)
          vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, opts)
          vim.keymap.set("n", "[d", function() vim.diagnostic.goto_next() end, opts)
          vim.keymap.set("n", "]d", function() vim.diagnostic.goto_prev() end, opts)
          vim.keymap.set("n", "<leader>vca", function() vim.lsp.buf.code_action() end, opts)
          vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end, opts)
          vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end, opts)
        end,
        })

        -- Configure and enable clangd using the new native API
        -- vim.lsp.config will find 'clangd' provided by the nvim-lspconfig plugin automatically.
        vim.lsp.config("clangd", {
            cmd = {
                "clangd",
                "--background-index",
                "--clang-tidy",
                "--header-insertion=never",
            },
                capabilities = {
                offsetEncoding = { "utf-16" }, -- Slipper "offsetEncoding" warnings
            },
        })

        -- 4. Enable the language server
        vim.lsp.enable("clangd")
      end
    },

    -- [Autokomplettering]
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
            ['<C-Space>'] = cmp.mapping.complete(),
            ['<CR>'] = cmp.mapping.confirm({ select = true }),
            ['<Tab>'] = cmp.mapping.select_next_item(),
            ['<S-Tab>'] = cmp.mapping.select_prev_item(),
          }),
          sources = cmp.config.sources({
            { name = 'nvim_lsp' },
            { name = 'buffer' },
            { name = 'path' },
          })
        })
      end
    },
    -- [Debugging - UI]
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
      end
    },

    -- [Fuzzy Finder / Sökverktyg]
    {
      "nvim-telescope/telescope.nvim",
      tag = "0.1.8",
      dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope-live-grep-args.nvim" -- 1. Lade till tillägget här
      },
      config = function()
        local telescope = require('telescope')
        local builtin = require('telescope.builtin')

        -- 2. Ladda in live_grep_args i Telescope
        telescope.load_extension("live_grep_args")

        vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = "Sök filer (Filnamn)" })

        -- 3. Ändrade denna raden för att använda live_grep_args istället för builtin.live_grep
        vim.keymap.set('n', '<leader>fg', function()
          telescope.extensions.live_grep_args.live_grep_args()
        end, { desc = "Sök text inuti filer (med Regex)" })

        vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = "Sök bland öppna buffertar" })
      end
    },

    ---------------------------------------------------------------------
    -- AVANTE (Slutgiltig städad version utan syntaxfel)
    ---------------------------------------------------------------------
    {
      "yetone/avante.nvim",
      enabled = false,
      lazy = false,
      version = false,
      --build = "CARGO_TARGET_DIR='' make",

      build = "make",
      opts = {
        provider = "ollama",
        mode = "legacy",
        behaviour = {
            auto_apply_diff_after_generation = false,
        },
        providers = {
          ollama = {
            endpoint = "http://jhcit-ai-work:11434",
            model = "qwen2.5-coder:14b",
            disable_tools = true,
            extra_request_body = {
              options = {
                  num_ctx = 12288,
                  temperature = 0.2,
              },
            },
          },
        },
        mappings = {
          sidebar = {
            submit = "<CR>", -- Gör att Enter skickar meddelandet direkt
            retry = "<leader>ar",
          }
        },
      },
      config = function(_, opts)
        require("avante").setup(opts)

        -- Sätt upp dina kortkommandon globalt så de alltid fungerar:
        vim.keymap.set({ "n", "v" }, "<leader>aa", function ()
           local sidebar = require("avante").get() 
           if sidebar and sidebar:is_open() then
               sidebar:close()
            else 
                require("avante.api").ask()
           end
        end, { desc = "AI toggle chat" })
        vim.keymap.set("v", "<leader>ae", "<cmd>AvanteEdit<cr>", { desc = "AI Edit" })
      end,
      dependencies = {
        "stevearc/dressing.nvim",
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "hrsh7th/nvim-cmp",
        "nvim-tree/nvim-web-devicons",
        "ColinKennedy/mega.logging",
        "ColinKennedy/mega.cmdparse",
        {
          "HakonHarnes/img-clip.nvim",
          event = "VeryLazy",
          opts = {
            default = { embed_image_as_markdown = true, real_path = true },
          },
        },
        {
          "MeanderingProgrammer/render-markdown.nvim",
          opts = {
            file_types = { "markdown", "Avante" },
          },
          ft = { "markdown", "Avante" },
        },
      },
    }, -- Slut på Avante
  }, -- Här stängs spec-blocket
}) -- Här stängs hela lazy-inställningen

