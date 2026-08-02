{
  opts = {
    number = true;
    relativenumber = true;
    scrolloff = 0;

    tabstop = 4;
    shiftwidth = 4;
    expandtab = true;
    smartindent = true;

    mouse = "a";
    clipboard = "unnamedplus";

    splitbelow = true;
    splitright = true;

    showmatch = true;
    linebreak = true;

    ignorecase = true;
    smartcase = true;

    colorcolumn = ["88"];

    termguicolors = true;
    undofile = true;
  };

  highlight.ColorColumn.bg = "lightgrey";

  autoCmd = [
    {
      event = ["FileType"];
      pattern = ["yaml"];
      command = "setlocal tabstop=2 shiftwidth=2 softtabstop=2";
    }
  ];
}
