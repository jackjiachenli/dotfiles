-- search
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>")

-- save
vim.keymap.set({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save file" })

-- buffers
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })

-- splits
vim.keymap.set("n", "<leader>-", "<C-w>s", { desc = "Split below" })
vim.keymap.set("n", "<leader>|", "<C-w>v", { desc = "Split right" })

-- comments
vim.keymap.set("n", "gco", "o<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add comment below" })
vim.keymap.set("n", "gcO", "O<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add comment above" })

-- diagnostics
vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
vim.keymap.set("n", "]e", function()
  vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR, float = true })
end, { desc = "Next error" })
vim.keymap.set("n", "[e", function()
  vim.diagnostic.jump({ count = -1, severity = vim.diagnostic.severity.ERROR, float = true })
end, { desc = "Previous error" })
vim.keymap.set("n", "]w", function()
  vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.WARN, float = true })
end, { desc = "Next warning" })
vim.keymap.set("n", "[w", function()
  vim.diagnostic.jump({ count = -1, severity = vim.diagnostic.severity.WARN, float = true })
end, { desc = "Previous warning" })

-- lazy
vim.keymap.set("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Lazy" })

-- quit
vim.keymap.set("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })

-- window navigation
vim.keymap.set("t", "<C-h>", "<cmd>TmuxNavigateLeft<cr>")
vim.keymap.set("t", "<C-j>", "<cmd>TmuxNavigateDown<cr>")
vim.keymap.set("t", "<C-k>", "<cmd>TmuxNavigateUp<cr>")
vim.keymap.set("t", "<C-l>", "<cmd>TmuxNavigateRight<cr>")

-- run file
vim.keymap.set("n", "<leader>r", function()
  vim.cmd("w")

  local file = vim.fn.expand("%:p")
  local ft = vim.bo.filetype
  local out = vim.fn.stdpath("cache") .. "/a.out"
  local f = vim.fn.shellescape(file)
  local o = vim.fn.shellescape(out)
  local cmd = ""

  if ft == "cpp" then
    cmd = "clang++ -std=c++20 -Wall " .. f .. " -o " .. o .. " && " .. o
  elseif ft == "c" then
    cmd = "clang -std=c17 -Wall " .. f .. " -o " .. o .. " && " .. o
  elseif ft == "rust" then
    local cargo = vim.fs.find("Cargo.toml", { upward = true, path = vim.fs.dirname(file) })[1]
    if cargo then
      cmd = "cd " .. vim.fn.shellescape(vim.fs.dirname(cargo)) .. " && cargo run"
    else
      cmd = "rustc " .. f .. " -o " .. o .. " && " .. o
    end
  elseif ft == "python" then
    cmd = "python3 " .. f
  elseif ft == "javascript" or ft == "typescript" then
    cmd = "node " .. f
  elseif ft == "java" then
    cmd = "java " .. f
  elseif ft == "sh" or ft == "bash" then
    cmd = "bash " .. f
  elseif ft == "lua" then
    cmd = "nvim -l " .. f
  else
    vim.notify("No runner for " .. ft)
    return
  end

  vim.cmd("belowright split")
  vim.cmd("resize 15")
  vim.cmd("terminal " .. cmd)
  vim.cmd("startinsert")
  vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { buffer = true })
end, { desc = "Run file" })
