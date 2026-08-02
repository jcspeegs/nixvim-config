# 💤 nixvim-config

> A personal [Neovim](https://neovim.io/) setup, fully declared in [Nix](https://nixos.org/), powered by [nixvim](https://github.com/nix-community/nixvim). No plugin managers, no `:PackerSync`, no lockfile drift — the whole editor is a flake output. 🎛️

[![CI](https://github.com/jcspeegs/nixvim-config/actions/workflows/ci.yml/badge.svg)](https://github.com/jcspeegs/nixvim-config/actions/workflows/ci.yml)
![Nix](https://img.shields.io/badge/Nix-flake-5277C3?logo=nixos&logoColor=white)
![Neovim](https://img.shields.io/badge/Neovim-0.12-57A143?logo=neovim&logoColor=white)

---

## ✨ What's in the box

| Category | Plugin / Option | Why |
|---|---|---|
| 🎨 Colorscheme | [`gruvbox.nvim`](https://github.com/ellisonleao/gruvbox.nvim) | Warm, retro, easy on the eyes |
| 🧠 LSP | see language table below | Diagnostics + inlay hints out of the box |
| ⚡ Completion | [`blink.cmp`](https://github.com/Saghen/blink.cmp) | Fast, modern, batteries-included |
| 🌳 Syntax | [`nvim-treesitter`](https://github.com/nvim-treesitter/nvim-treesitter) | Highlighting + indent, grammars installed via Nix (no `:TSInstall` needed) |
| 🔭 Fuzzy finding | [`telescope.nvim`](https://github.com/nvim-telescope/telescope.nvim) | Files, grep, buffers |
| 📊 Statusline | [`lualine.nvim`](https://github.com/nvim-lualine/lualine.nvim) | Clean, informative bottom bar |
| 🗝️ Discoverability | [`which-key.nvim`](https://github.com/folke/which-key.nvim) | Press `<leader>` and pause — it tells you what's next |
| 🎯 Formatting | [`conform.nvim`](https://github.com/stevearc/conform.nvim) | Format-on-save, per filetype |
| 🚨 Linting | [`nvim-lint`](https://github.com/mfussenegger/nvim-lint) | Async linters, per filetype |

Every one of these is ~5 lines of Nix. See [`config/`](./config) — one file per concern, no giant `init.lua` to spelunk through.

### 🌐 Language IDE support

| Language | LSP | Format on save | Lint |
|---|---|---|---|
| ❄️ Nix | `nil_ls` | — | — |
| 🌙 Lua | `lua_ls` | — | — |
| 🐍 Python | `pyright` + `ruff` | `ruff_format` | (covered by `ruff` LSP) |
| 🐚 Bash | `bashls` | `shfmt` | `shellcheck` |
| 🐠 Fish | `fish_lsp` | `fish_indent` | — |
| 📄 YAML | `yamlls` | `yamlfmt` | `yamllint` |
| 📝 Markdown | `marksman` | `prettier` | `markdownlint` |

All the formatter/linter CLI binaries (`shfmt`, `shellcheck`, `ruff`, `yamlfmt`, `yamllint`, `prettier`, `markdownlint-cli`, `fish`) are pulled in via `extraPackages` in [`config/plugins/formatting.nix`](./config/plugins/formatting.nix) and [`config/plugins/linting.nix`](./config/plugins/linting.nix) — nothing to install on your system, Nix provides them.

---

## 🚀 Quick start

Try it without installing anything, right from this repo:

```bash
nix run github:jcspeegs/nixvim-config#nvim
```

Or clone and run locally:

```bash
git clone git@github.com:jcspeegs/nixvim-config.git
cd nixvim-config
nix run .#nvim
```

That's it. 🎉 A fully configured Neovim, reproducibly built, no mutation of your `~/.config/nvim`.

---

## 🏠 Using it in your own NixOS / home-manager config

This flake exposes a `homeModules.default` output — drop it into your home-manager config and flip one switch.

**1. Add it as a flake input:**

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager.url = "github:nix-community/home-manager";
    nixvim-config.url = "github:jcspeegs/nixvim-config";
  };
}
```

**2. Import the module in your home-manager config:**

```nix
# home.nix
{ inputs, ... }: {
  imports = [ inputs.nixvim-config.homeModules.default ];
}
```

**3. Rebuild:**

```bash
home-manager switch
```

`programs.nixvim.enable` is already flipped on inside the module — `nvim` just appears on your `$PATH`. 🪄

---

## 🖥️ Using it in a NixOS system config

Prefer wiring it up entirely through your NixOS flake (home-manager as a NixOS module) instead of running `home-manager switch` standalone? Same module, just one more layer of plumbing.

**1. Add both inputs to your NixOS flake:**

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim-config.url = "github:jcspeegs/nixvim-config";
  };

  outputs = { self, nixpkgs, home-manager, nixvim-config, ... }: {
    nixosConfigurations.my-host = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.jcspeegs.imports = [
            nixvim-config.homeModules.default
          ];
        }
      ];
    };
  };
}
```

**2. Rebuild the system:**

```bash
sudo nixos-rebuild switch --flake .#my-host
```

`nvim` shows up on `jcspeegs`'s `$PATH` after the switch — no separate `home-manager switch` step needed, it's part of the system activation. 🧩

---

## 🧩 Making it yours

The whole config lives in [`config/`](./config), split by concern:

```
config/
├── default.nix       # wires everything together
├── options.nix       # vim.opt.*
├── keymaps.nix       # globals + keymaps
└── plugins/
    ├── default.nix      # imports every plugin module
    ├── lsp.nix          # 🧠 language servers
    ├── cmp.nix          # ⚡ completion
    ├── treesitter.nix   # 🌳 syntax
    ├── telescope.nix    # 🔭 fuzzy finder
    ├── statusline.nix   # 📊 lualine
    └── which-key.nix    # 🗝️ keymap popup
```

### Example: swap the colorscheme

```diff
 # config/default.nix
-  colorschemes.gruvbox.enable = true;
+  colorschemes.catppuccin.enable = true;
```

### Example: add a language server

```diff
 # config/plugins/lsp.nix
 {
   lsp.servers = {
     nil_ls.enable = true;
     lua_ls.enable = true;
     pyright.enable = true;
     ruff.enable = true;
     bashls.enable = true;
     fish_lsp.enable = true;
     yamlls.enable = true;
     marksman.enable = true;
+    rust_analyzer.enable = true;   # 🦀 add Rust support
   };
 }
```

### Example: add a new keymap

```nix
# config/keymaps.nix
{
  keymaps = [
    # ...existing keymaps...
    {
      mode = "n";
      key = "<leader>e";
      action = "<cmd>Ex<cr>";
      options.desc = "Open file explorer";
    }
  ];
}
```

### Example: bring in a whole new plugin

```nix
# config/plugins/gitsigns.nix
{
  plugins.gitsigns.enable = true;
}
```

```diff
 # config/plugins/default.nix
   imports = [
     ./lsp.nix
     ./cmp.nix
     ./treesitter.nix
     ./telescope.nix
     ./statusline.nix
     ./which-key.nix
+    ./gitsigns.nix
   ];
```

Every option here is backed by [nixvim's option search](https://nix-community.github.io/nixvim/) — if a plugin exists in the Neovim ecosystem, there's a decent chance it's a one-liner away.

---

## ⌨️ Default keymaps

Leader is `<space>`. Hit it and wait a beat — `which-key` will pop up a cheat sheet. 🗝️

| Keys | Action |
|---|---|
| `<leader>w` | 💾 Save file |
| `<leader>q` | 🚪 Quit |
| `<leader>/` | 🔇 Clear search highlight |
| `<leader>p` | 🔢 Toggle line numbers |
| `<leader>ff` | 🔭 Find files |
| `<leader>fg` | 🔍 Live grep |
| `<leader>fb` | 📑 List buffers |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | 🧭 Move between windows |
| `<leader>h` / `<leader>j` / `<leader>k` / `<leader>l` | 🧭 Move between windows (alternate) |
| `<leader>J` / `<leader>K` (normal) | 📦 Move current line down/up |
| `J` / `K` (visual) | 📦 Move selection down/up |
| `<C-j>` / `<C-k>` (insert) | 📦 Move current line down/up |
| `n` / `N` | 🎯 Next/prev search result, kept centered |
| `Y` | 📋 Yank to end of line |

Also ported from the old vimrc: insert-mode undo breakpoints on `,` `.` `!` `?` `(` (so `u` undoes roughly one clause at a time instead of an entire typing burst), and `j`/`k` add a jumplist entry when moving with a count greater than 5 (so `<C-o>` jumps back to where you were before a big `10j`/`10k` hop).

---

## ✅ CI

Every push and PR runs `nix flake check`, which fans out into:

| Check | Tool | Catches |
|---|---|---|
| 🧹 Lint | [`statix`](https://github.com/oppiliappan/statix) + [`deadnix`](https://github.com/astro/deadnix) | Nix anti-patterns, dead code |
| 🎯 Format | [`alejandra`](https://github.com/kamadorueda/alejandra) | Style drift |
| 🏗️ Build | `nix build .#nvim` | The package actually compiles |
| 🧪 Functionality | [`test/smoke_test.lua`](./test/smoke_test.lua) | The editor boots headlessly and every plugin loads without error |

Run the exact same suite locally before you push:

```bash
nix flake check -L
```

Format your changes:

```bash
nix run nixpkgs#alejandra -- .
```

---

## 📦 Requirements

- [Nix](https://nixos.org/download) with flakes enabled (`experimental-features = nix-command flakes`)
- That's genuinely it. No system Neovim, no Node for LSP servers, no npm global installs. Nix handles the whole dependency tree. 🌲
