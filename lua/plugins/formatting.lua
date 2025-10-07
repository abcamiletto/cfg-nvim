return {
  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local conform = require("conform")
      conform.setup({
        formatters_by_ft = {
          javascript = { "prettier" },
          typescript = { "prettier" },
          javascriptreact = { "prettier" },
          typescriptreact = { "prettier" },
          css = { "prettier" },
          html = { "prettier" },
          json = { "prettier" },
          yaml = { "prettier" },
          markdown = { "prettier" },
          lua = { "stylua" },
          python = { "ruff_organize_imports", "ruff_fix", "ruff_format" },
        },
        format_on_save = function(bufnr)
          if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then return end
          return { timeout_ms = 500, lsp_fallback = true }
        end,
        formatters = { taplo = { args = { "format", "--option", "column_width=180", "-" } } },
      })
      local function show_notification(message, level)
        vim.notify(message, level, { title = "conform.nvim" })
      end
      vim.api.nvim_create_user_command("FormatToggle", function(args)
        local is_global = not args.bang
        if is_global then
          vim.g.disable_autoformat = not vim.g.disable_autoformat
          if vim.g.disable_autoformat then
            show_notification("Autoformat-on-save disabled globally", "info")
          else
            show_notification("Autoformat-on-save enabled globally", "info")
          end
        else
          vim.b.disable_autoformat = not vim.b.disable_autoformat
          if vim.b.disable_autoformat then
            show_notification("Autoformat-on-save disabled for this buffer", "info")
          else
            show_notification("Autoformat-on-save enabled for this buffer", "info")
          end
        end
      end, { desc = "Toggle autoformat-on-save", bang = true })
    end,
  },
}
