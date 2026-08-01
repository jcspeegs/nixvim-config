{pkgs, ...}: {
  extraPackages = with pkgs; [
    shfmt
    ruff
    yamlfmt
    prettier
    fish
  ];

  plugins.conform-nvim = {
    enable = true;
    settings = {
      formatters_by_ft = {
        python = ["ruff_format"];
        sh = ["shfmt"];
        fish = ["fish_indent"];
        yaml = ["yamlfmt"];
        markdown = ["prettier"];
      };
      format_on_save = {
        lsp_fallback = true;
        timeout_ms = 500;
      };
    };
  };
}
