vim.g.mapleader = " "

local keymap = vim.keymap -- for conciseness

keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })
-- keymap.set("i", "kj", "<ESC>", { desc = "Exit insert mode with jk" })

keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

-- increment/decrement numbers
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" }) -- increment
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" }) -- decrement

-- window management
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
keymap.set("n", "<leader>s=", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window

keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab

-- auto-spell correction
keymap.set("i", "<C-l>", "<ESC>mki<C-x><C-s><ESC>`k", { desc = "Correct spelling on the fly" })

-- scroll-lock
local function check_scrolloff()
  if vim.o.scrolloff == 0 then
    vim.cmd("setlocal scrolloff=999")
    print("SCRLK ON")
  else
    vim.cmd("setlocal scrolloff=0")
    print("SCRLK OFF")
  end
end

keymap.set("n", "<leader>sk", check_scrolloff, { desc = "Toggles scroll lock" })

-- Compile and execute code
keymap.set("n", "<leader>cr", function()
  local ft = vim.bo.filetype
  local file = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":t")
  -- local name = vim.fn.expand("%:t:r")

  if ft == "c" then
    vim.cmd("vsplit | terminal gcc " .. file .. " && ./a.out")
    vim.cmd("startinsert")
  elseif ft == "cpp" then
    -- you should always open the nvim instance from the root of the project
    local project = vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
    vim.cmd("vsplit | terminal cd build/ && cmake .. && cmake --build . && ./" .. project)
    vim.cmd("startinsert")
  elseif ft == "python" then
    vim.cmd("vsplit | terminal python3 " .. file)
    vim.cmd("startinsert")
  end
end)
