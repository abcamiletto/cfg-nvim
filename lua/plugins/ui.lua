return {
  {
    "folke/noice.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    config = function()
      require("noice").setup({
        lsp = { override = { ["vim.lsp.util.convert_input_to_markdown_lines"] = true, ["vim.lsp.util.stylize_markdown"] = true } },
        presets = { command_palette = true, long_message_to_split = true, inc_rename = false, lsp_doc_border = false },
      })
    end,
  },
  { "folke/trouble.nvim", config = function() require("trouble").setup() end },
  { "OXY2DEV/helpview.nvim" },
  { "sphamba/smear-cursor.nvim", config = function() require("smear_cursor").setup({ stiffness = 0.8, trailing_stiffness = 0.5, distance_stop_animating = 0.5, hide_target_hack = true }) end },
}
