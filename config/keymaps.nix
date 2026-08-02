{
  globals.mapleader = " ";

  keymaps = [
    {
      mode = "n";
      key = "<leader>w";
      action = "<cmd>write<cr>";
      options.desc = "Save file";
    }
    {
      mode = "n";
      key = "<leader>q";
      action = "<cmd>quit<cr>";
      options.desc = "Quit";
    }
    {
      mode = "n";
      key = "<leader>/";
      action = "<cmd>nohlsearch<cr>";
      options.desc = "Clear search highlight";
    }
    {
      mode = "n";
      key = "<leader>p";
      action = "<cmd>set nu!<bar>set rnu!<cr>";
      options.desc = "Toggle line numbers";
    }
    {
      mode = "n";
      key = "<C-h>";
      action = "<C-w>h";
      options.desc = "Go to left window";
    }
    {
      mode = "n";
      key = "<C-j>";
      action = "<C-w>j";
      options.desc = "Go to lower window";
    }
    {
      mode = "n";
      key = "<C-k>";
      action = "<C-w>k";
      options.desc = "Go to upper window";
    }
    {
      mode = "n";
      key = "<C-l>";
      action = "<C-w>l";
      options.desc = "Go to right window";
    }
    {
      mode = "n";
      key = "<leader>h";
      action = "<C-w>h";
      options.desc = "Go to left window";
    }
    {
      mode = "n";
      key = "<leader>j";
      action = "<C-w>j";
      options.desc = "Go to lower window";
    }
    {
      mode = "n";
      key = "<leader>k";
      action = "<C-w>k";
      options.desc = "Go to upper window";
    }
    {
      mode = "n";
      key = "<leader>l";
      action = "<C-w>l";
      options.desc = "Go to right window";
    }
    {
      mode = "n";
      key = "<leader>J";
      action = "<cmd>m .+1<cr>==";
      options.desc = "Move line down";
    }
    {
      mode = "n";
      key = "<leader>K";
      action = "<cmd>m .-2<cr>==";
      options.desc = "Move line up";
    }
    {
      mode = "v";
      key = "J";
      action = ":m '>+1<cr>gv=gv";
      options.desc = "Move selection down";
    }
    {
      mode = "v";
      key = "K";
      action = ":m '<-2<cr>gv=gv";
      options.desc = "Move selection up";
    }
    {
      mode = "i";
      key = "<C-j>";
      action = "<esc>:m .+1<cr>==gi";
      options.desc = "Move line down";
    }
    {
      mode = "i";
      key = "<C-k>";
      action = "<esc>:m .-2<cr>==gi";
      options.desc = "Move line up";
    }
    {
      mode = "n";
      key = "n";
      action = "nzzzv";
      options.desc = "Next search result (centered)";
    }
    {
      mode = "n";
      key = "N";
      action = "Nzzzv";
      options.desc = "Previous search result (centered)";
    }
    {
      mode = "n";
      key = "Y";
      action = "y$";
      options.desc = "Yank to end of line";
    }
    {
      mode = "i";
      key = ",";
      action = ",<C-g>u";
      options.desc = "Undo breakpoint";
    }
    {
      mode = "i";
      key = ".";
      action = ".<C-g>u";
      options.desc = "Undo breakpoint";
    }
    {
      mode = "i";
      key = "!";
      action = "!<C-g>u";
      options.desc = "Undo breakpoint";
    }
    {
      mode = "i";
      key = "?";
      action = "?<C-g>u";
      options.desc = "Undo breakpoint";
    }
    {
      mode = "i";
      key = "(";
      action = "(<C-g>u";
      options.desc = "Undo breakpoint";
    }
    {
      mode = "n";
      key = "j";
      action.__raw = ''
        function()
          return (vim.v.count > 5 and ("m'" .. vim.v.count) or "") .. "j"
        end
      '';
      options.expr = true;
      options.desc = "Move down, adding a jumplist entry for large counts";
    }
    {
      mode = "n";
      key = "k";
      action.__raw = ''
        function()
          return (vim.v.count > 5 and ("m'" .. vim.v.count) or "") .. "k"
        end
      '';
      options.expr = true;
      options.desc = "Move up, adding a jumplist entry for large counts";
    }
  ];
}
