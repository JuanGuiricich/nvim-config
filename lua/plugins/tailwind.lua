return {
  {
    "luckasRanarison/tailwind-tools.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      document_color = {
        enabled = true,
        kind = "inline", -- or "background"
        inline_symbol = "󰝤 ",
        debounce = 200,
      },
      conceal = {
        enabled = false, -- Set to true if you want classes replaced with symbols
      },
      server = {
        override = true,
        settings = {
          tailwindCSS = {
            experimental = {
              classRegex = {
                -- Support for ERB class attributes
                [=[class:\s*["']([^"']*)["']]=],
                [=[class=["']([^"']*)["']]=],
              },
            },
          },
        },
        filetypes = {
          "html",
          "css",
          "scss",
          "javascript",
          "typescript",
          "javascriptreact",
          "typescriptreact",
          "vue",
          "svelte",
          "erb",
          "eruby",
        },
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- Ensure tailwindcss server is configured for ERB files
      opts.servers = opts.servers or {}
      opts.servers.tailwindcss = {
        filetypes = {
          "html",
          "css",
          "scss",
          "javascript",
          "typescript",
          "javascriptreact",
          "typescriptreact",
          "vue",
          "svelte",
          "erb",
          "eruby",
        },
        init_options = {
          userLanguages = {
            eruby = "html",
            erb = "html",
          },
        },
      }
      return opts
    end,
  },
}
