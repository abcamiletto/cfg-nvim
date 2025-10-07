return {
  -- Flash
  {
    "folke/flash.nvim",
    keys = {
      { "s", function() require("flash").jump() end, mode = { "n", "x", "o" }, desc = "Flash" },
      { "S", function() require("flash").treesitter() end, mode = { "n", "x", "o" }, desc = "Flash TS" },
      { "r", function() require("flash").remote() end, mode = "o", desc = "Remote Flash" },
      { "R", function() require("flash").treesitter_search() end, mode = { "o", "x" }, desc = "TS Search" },
      { "<c-s>", function() require("flash").toggle() end, mode = "c", desc = "Toggle Flash Search" },
    },
    config = function()
      require("flash").setup()
    end,
  },

  -- Multicursor
  {
    "jake-stewart/multicursor.nvim",
    keys = {
      { "<leader><up>", function() require("multicursor-nvim").lineAddCursor(-1) end, mode = {"n","v"}, desc = "MC add up" },
      { "<leader><down>", function() require("multicursor-nvim").lineAddCursor(1) end, mode = {"n","v"}, desc = "MC add down" },
      { "<localleader><up>", function() require("multicursor-nvim").lineSkipCursor(-1) end, mode = {"n","v"}, desc = "MC skip up" },
      { "<localleader><down>", function() require("multicursor-nvim").lineSkipCursor(1) end, mode = {"n","v"}, desc = "MC skip down" },
      { "<leader>n", function() require("multicursor-nvim").matchAddCursor(1) end, mode = {"n","v"}, desc = "MC add next" },
      { "<leader>v", function() require("multicursor-nvim").matchSkipCursor(1) end, mode = {"n","v"}, desc = "MC skip next" },
      { "<leader>N", function() require("multicursor-nvim").matchAddCursor(-1) end, mode = {"n","v"}, desc = "MC add prev" },
      { "<leader>V", function() require("multicursor-nvim").matchSkipCursor(-1) end, mode = {"n","v"}, desc = "MC skip prev" },
      { "<leader>A", function() require("multicursor-nvim").matchAllAddCursors() end, mode = {"n","v"}, desc = "MC add all" },
      { "<leader><left>", function() require("multicursor-nvim").nextCursor() end, mode = {"n","v"}, desc = "MC next" },
      { "<leader>x", function() require("multicursor-nvim").deleteCursor() end, mode = {"n","v"}, desc = "MC delete" },
      { "<c-leftmouse>", function() require("multicursor-nvim").handleMouse() end, mode = "n", desc = "MC mouse" },
      { "<c-q>", function() require("multicursor-nvim").toggleCursor() end, mode = {"n","v"}, desc = "MC toggle" },
      { "<leader><c-q>", function() require("multicursor-nvim").duplicateCursors() end, mode = {"n","v"}, desc = "MC duplicate" },
      { "<esc>", function()
          local mc = require("multicursor-nvim")
          if not mc.cursorsEnabled() then mc.enableCursors()
          elseif mc.hasCursors() then mc.clearCursors() end
        end, mode = "n", desc = "MC clear/enable" },
      { "<leader>rc", function() require("multicursor-nvim").restoreCursors() end, mode = "n", desc = "MC restore" },
      { "I", function() require("multicursor-nvim").insertVisual() end, mode = "v", desc = "MC insert visual" },
      { "A", function() require("multicursor-nvim").appendVisual() end, mode = "v", desc = "MC append visual" },
      { "<c-i>", function() require("multicursor-nvim").jumpForward() end, mode = {"n","v"}, desc = "MC jump fwd" },
      { "<c-o>", function() require("multicursor-nvim").jumpBackward() end, mode = {"n","v"}, desc = "MC jump back" },
    },
    config = function()
      require("multicursor-nvim").setup()
    end,
  },

  -- precognition
  { "tris203/precognition.nvim", keys = { {"<leader>ll", function() require("precognition").toggle() end, desc = "Precognition" } } },

  -- tmux navigator
  {
    "christoomey/vim-tmux-navigator",
    cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight", "TmuxNavigatePrevious" },
    keys = {
      { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>", desc = "Navigate left" },
      { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>", desc = "Navigate down" },
      { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>", desc = "Navigate up" },
      { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>", desc = "Navigate right" },
      { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>", desc = "Navigate previous" },
    },
  },
}
