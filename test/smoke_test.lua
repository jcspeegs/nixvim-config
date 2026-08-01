local failed = false

local function check(name, fn)
  local ok, err = pcall(fn)
  if not ok then
    failed = true
    io.stderr:write("FAIL: " .. name .. ": " .. tostring(err) .. "\n")
  else
    print("PASS: " .. name)
  end
end

check("colorscheme is gruvbox", function()
  assert(vim.g.colors_name == "gruvbox", "expected gruvbox, got " .. tostring(vim.g.colors_name))
end)

check("termguicolors enabled", function()
  assert(vim.o.termguicolors == true, "termguicolors is not enabled")
end)

check("leader key is space", function()
  assert(vim.g.mapleader == " ", "expected mapleader to be space, got " .. tostring(vim.g.mapleader))
end)

check("which-key loads", function()
  require("which-key")
end)

check("telescope loads", function()
  require("telescope")
end)

check("nvim-treesitter loads", function()
  require("nvim-treesitter")
end)

check("blink.cmp loads", function()
  require("blink.cmp")
end)

check("lualine loads", function()
  require("lualine")
end)

if failed then
  vim.cmd("cquit 1")
else
  vim.cmd("qa")
end
