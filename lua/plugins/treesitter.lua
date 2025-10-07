return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    dependencies = { "windwp/nvim-ts-autotag", "nvim-treesitter/nvim-treesitter-textobjects" },
    config = function()
      local treesitter = require("nvim-treesitter.configs")
      treesitter.setup({
        highlight = { enable = true },
        indent = { enable = true, disable = { "yaml", "python" } },
        autotag = { enable = true },
        ensure_installed = {
          "bash", "c", "diff", "html", "javascript", "jsdoc", "json", "jsonc", "lua", "luadoc",
          "luap", "markdown", "markdown_inline", "printf", "python", "query", "regex", "toml", "tsx",
          "typescript", "vim", "vimdoc", "xml", "yaml", "ninja", "rst",
        },
        incremental_selection = {
          enable = true,
          keymaps = { init_selection = "<C-space>", node_incremental = "<C-space>", scope_incremental = false, node_decremental = "<bs>" },
        },
      })
    end,
  },
}
