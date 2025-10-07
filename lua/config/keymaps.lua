-- basics
vim.keymap.set("n", "<leader>qq", "<cmd>qall<CR>", { desc = "Quit all" })
vim.keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })
vim.keymap.set("n", "<leader>cc", ":nohl<CR>", { desc = "Clear search highlights" })

-- remove s/S
vim.api.nvim_set_keymap("n", "s", "<Nop>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("v", "s", "<Nop>", { noremap = true, silent = true })

-- buffer navigation
local function GoToNthBuffer(n)
  local buffers = vim.tbl_filter(function(b)
    return vim.fn.buflisted(b) == 1
  end, vim.api.nvim_list_bufs())
  if buffers[n] then
    vim.api.nvim_set_current_buf(buffers[n])
  end
end
vim.keymap.set("n", "<leader>bn", "<cmd>bn<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bv", "<cmd>bp<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>bd", "<cmd>bd<CR>", { desc = "Close buffer" })
for i = 1, 9 do
  vim.keymap.set("n", "<leader>b" .. i, function() GoToNthBuffer(i) end, { desc = "Go to buffer " .. i })
end

-- Select all
vim.keymap.set("n", "<leader>sa", "ggVG", { desc = "Select all" })

-- Keep visual selection after indent/outdent
vim.keymap.set("v", ">", ">gv", { desc = "Indent and reselect" })
vim.keymap.set("v", "<", "<gv", { desc = "Outdent and reselect" })

-- yazi
vim.keymap.set("n", "<leader>yy", "<cmd>Yazi<CR>", { desc = "Open yazi" })

-- codecompanion (optional)
vim.keymap.set("n", "<leader>ax", "<cmd>CodeCompanionChat Toggle<CR>", { desc = "CodeCompanion Toggle Chat" })
vim.keymap.set("v", "<leader>ax", "<cmd>CodeCompanionChat Add<CR>", { desc = "CodeCompanion Add Chat" })
