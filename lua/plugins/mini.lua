return {
  {
    "nvim-mini/mini.nvim",
    lazy = false,
    keys = {
      { "<leader>ee", function() MiniFiles.open(vim.uv.cwd(), true) end, desc = "Open mini-files" },
      { "<leader>ef", function() MiniFiles.open(vim.api.nvim_buf_get_name(0), true) end, desc = "Open mini-files at current file" },
      { "<leader>mmm", function() MiniMap.open() end, desc = "MiniMap open" },
      { "<leader>mmc", function() MiniMap.close() end, desc = "MiniMap close" },
      -- Pickers
      { "<leader>ff", "<cmd>Pick files<CR>", desc = "Find files" },
      { "<leader>fg", function() MiniPick.builtin.grep_live() end, desc = "Find grep" },
      { "<leader>fv", "<cmd>Pick visit_paths<CR>", desc = "Find visit_paths" },
      { "<leader>fd", function() MiniExtra.pickers.diagnostic() end, desc = "Find diagnostic" },
      { "<leader>fl", function() MiniExtra.pickers.lsp() end, desc = "Find location" },
      { "<leader>fh", "<cmd>Pick help<CR>", desc = "Find help" },
      { "<leader>fk", "<cmd>Pick keymaps<CR>", desc = "Find keymaps" },
      { "<leader>fb", "<cmd>Pick buffers<CR>", desc = "Find buffers" },
      -- Sessions
      { "<leader>ws", function() MiniSessions.select() end, desc = "Select session" },
      { "<leader>wr", function() MiniSessions.get_latest() end, desc = "Load session" },
    },
    config = function()
      -- basics
      require("mini.basics").setup({
        options = { basic = true },
        mappings = { basic = true, move_with_alt = true },
        autocommands = { basic = true },
      })

      -- icons
      require("mini.icons").setup()

      -- navigation/UI
      require("mini.files").setup({ mappings = { synchronize = "<C-s>" }, options = { use_as_default_explorer = false } })
      require("mini.tabline").setup()
      require("mini.bracketed").setup()
      require("mini.fuzzy").setup()
      require("mini.pick").setup()

      -- editor
      require("mini.extra").setup()
      local gen_ai_spec = require("mini.extra").gen_ai_spec
      local ai = require("mini.ai")
      require("mini.ai").setup({
        n_lines = 500,
        custom_textobjects = {
          B = gen_ai_spec.buffer(),
          D = gen_ai_spec.diagnostic(),
          I = gen_ai_spec.indent(),
          L = gen_ai_spec.line(),
          N = gen_ai_spec.number(),
          o = ai.gen_spec.treesitter({
            a = { "@block.outer", "@conditional.outer", "@loop.outer" },
            i = { "@block.inner", "@conditional.inner", "@loop.inner" },
          }),
          f = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),
          c = ai.gen_spec.treesitter({ a = "@class.outer", i = "@class.inner" }),
        },
      })
      require("mini.indentscope").setup()
      require("mini.surround").setup({
        mappings = {
          add = "gsa",
          delete = "gsd",
          find = "gsf",
          find_left = "gsF",
          highlight = "gsh",
          replace = "gsr",
          update_n_lines = "gsn",
        },
      })
      require("mini.statusline").setup({
        use_icons = vim.g.have_nerd_font,
        content = {
          active = function()
            local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 120 })
            local git = MiniStatusline.section_git({ trunc_width = 40 })
            local diff = MiniStatusline.section_diff({ trunc_width = 75 })
            local diagnostics = MiniStatusline.section_diagnostics({ trunc_width = 75 })
            local lsp = MiniStatusline.section_lsp({ trunc_width = 75 })
            local filename = MiniStatusline.section_filename({ trunc_width = 140 })
            local fileinfo = MiniStatusline.section_fileinfo({ trunc_width = 120 })
            local location = MiniStatusline.section_location({ trunc_width = 200 })
            local search = MiniStatusline.section_searchcount({ trunc_width = 75 })
            local macro = vim.g.macro_recording
            return MiniStatusline.combine_groups({
              { hl = mode_hl, strings = { mode } },
              { hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics } },
              "%<",
              { hl = "MiniStatuslineFilename", strings = { filename } },
              "%=",
              { hl = "MiniStatuslineFilename", strings = { macro } },
              { hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
              { hl = mode_hl, strings = { search, location } },
            })
          end,
        },
      })
      require("mini.comment").setup()
      require("mini.pairs").setup({
        mappings = {
          ["("] = { action = "open", pair = "()", neigh_pattern = ".[^%w]" },
          ["["] = { action = "open", pair = "[]", neigh_pattern = ".[^%w]" },
          ["{"] = { action = "open", pair = "{}", neigh_pattern = ".[^%w]" },
          [")"] = { action = "close", pair = "()", neigh_pattern = "[^\\]." },
          ["]"] = { action = "close", pair = "[]", neigh_pattern = "[^\\]." },
          ["}"] = { action = "close", pair = "{}", neigh_pattern = "[^\\]." },
          ['"'] = { action = "closeopen", pair = '""', neigh_pattern = ".[^%w]", register = { cr = false } },
          ["'"] = { action = "closeopen", pair = "''", neigh_pattern = ".[^%w]", register = { cr = false } },
          ["`"] = { action = "closeopen", pair = "``", neigh_pattern = ".[^%w]", register = { cr = false } },
        },
      })
      local notify = require("mini.notify")
      notify.setup()
      vim.notify = notify.make_notify({
        ERROR = { duration = 5000 },
        WARN = { duration = 4000 },
        INFO = { duration = 3000 },
      })
      require("mini.cursorword").setup()
      require("mini.starter").setup()
      require("mini.git").setup()
      require("mini.sessions").setup({ file = ".session.vim" })
      require("mini.visits").setup()
      require("mini.map").setup()

      -- animate (with mouse scroll guard)
      local mouse_scrolled = false
      for _, scroll in ipairs({ "Up", "Down" }) do
        local key = "<ScrollWheel" .. scroll .. ">"
        vim.keymap.set({ "", "i" }, key, function()
          mouse_scrolled = true
          return key
        end, { expr = true })
      end
      local animate = require("mini.animate")
      animate.setup({
        cursor = { enable = false, timing = animate.gen_timing.linear({ duration = 50, unit = "total" }) },
        scroll = {
          timing = animate.gen_timing.linear({ duration = 50, unit = "total" }),
          subscroll = animate.gen_subscroll.equal({
            predicate = function(total_scroll)
              if mouse_scrolled then
                mouse_scrolled = false
                return false
              end
              return total_scroll > 1
            end,
          }),
        },
      })

      -- miniclue
      local miniclue = require("mini.clue")
      miniclue.setup({
        triggers = {
          { mode = "n", keys = "<Leader>" },
          { mode = "x", keys = "<Leader>" },
          { mode = "i", keys = "<C-x>" },
          { mode = "n", keys = "g" },
          { mode = "x", keys = "g" },
          { mode = "n", keys = "'" },
          { mode = "n", keys = "`" },
          { mode = "x", keys = "'" },
          { mode = "x", keys = "`" },
          { mode = "n", keys = '"' },
          { mode = "x", keys = '"' },
          { mode = "i", keys = "<C-r>" },
          { mode = "c", keys = "<C-r>" },
          { mode = "n", keys = "<C-w>" },
          { mode = "n", keys = "z" },
          { mode = "x", keys = "z" },
        },
        clues = {
          miniclue.gen_clues.builtin_completion(),
          miniclue.gen_clues.g(),
          miniclue.gen_clues.marks(),
          miniclue.gen_clues.registers(),
          miniclue.gen_clues.windows(),
          miniclue.gen_clues.z(),
        },
      })
    end,
  },
}
