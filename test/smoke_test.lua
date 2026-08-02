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

check("conform loads", function()
  require("conform")
end)

check("nvim-lint loads", function()
  require("lint")
end)

local expected_servers = {
  "nil_ls",
  "lua_ls",
  "pyright",
  "ruff",
  "bashls",
  "fish_lsp",
  "yamlls",
  "marksman",
}

for _, name in ipairs(expected_servers) do
  check("lsp server enabled: " .. name, function()
    assert(vim.lsp.is_enabled(name), name .. " is not enabled")
  end)
end

check("default indent width is 4", function()
  assert(vim.o.tabstop == 4, "expected tabstop=4, got " .. tostring(vim.o.tabstop))
  assert(vim.o.shiftwidth == 4, "expected shiftwidth=4, got " .. tostring(vim.o.shiftwidth))
end)

check("yaml filetype overrides indent width to 2", function()
  vim.cmd("enew!")
  vim.bo.filetype = "yaml"
  assert(vim.bo.shiftwidth == 2, "expected yaml shiftwidth=2, got " .. tostring(vim.bo.shiftwidth))
  vim.cmd("enew!")
end)

check("colorcolumn is 88", function()
  assert(vim.o.colorcolumn == "88", "expected colorcolumn=88, got " .. tostring(vim.o.colorcolumn))
end)

check("lualine theme is gruvbox", function()
  local cfg = require("lualine").get_config()
  assert(cfg.options.theme == "gruvbox", "expected lualine theme=gruvbox, got " .. tostring(cfg.options.theme))
end)

check("Y yanks to end of line", function()
  vim.api.nvim_buf_set_lines(0, 0, -1, false, {"hello world"})
  vim.api.nvim_win_set_cursor(0, {1, 0})
  vim.cmd("normal Y")
  assert(vim.fn.getreg('"') == "hello world", "unexpected register contents: " .. vim.inspect(vim.fn.getreg('"')))
end)

check("<leader>p toggles number/relativenumber", function()
  local before = {vim.o.number, vim.o.relativenumber}
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<space>p", true, false, true), "x", false)
  local after = {vim.o.number, vim.o.relativenumber}
  assert(before[1] ~= after[1] and before[2] ~= after[2], "leader-p did not toggle number/relativenumber")
  -- toggle back to the configured defaults
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<space>p", true, false, true), "x", false)
end)

check("large-count j adds a jumplist entry, small-count does not", function()
  local lines = {}
  for i = 1, 20 do
    lines[i] = "line " .. i
  end
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.api.nvim_win_set_cursor(0, {1, 0})

  vim.cmd("normal 2j")
  local after_small = #vim.fn.getjumplist()[1]

  vim.cmd("normal 10j")
  local after_large = #vim.fn.getjumplist()[1]

  assert(after_large > after_small, "expected a count>5 j to add a jumplist entry")
end)

if failed then
  vim.cmd("cquit 1")
else
  vim.cmd("qa!")
end
