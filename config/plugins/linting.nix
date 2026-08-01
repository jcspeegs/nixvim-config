{pkgs, ...}: {
  extraPackages = with pkgs; [
    shellcheck
    yamllint
    markdownlint-cli
  ];

  plugins.lint = {
    enable = true;
    lintersByFt = {
      sh = ["shellcheck"];
      yaml = ["yamllint"];
      markdown = ["markdownlint"];
    };
  };
}
