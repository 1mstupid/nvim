{
  description = "Neovim with LSP dev shell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    wrappers = {
      url = "github:BirdeeHub/nix-wrapper-modules";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    wrappers,
    ...
  } @ inputs: let
    supportedSystems = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];

    forAllSystems = f:
      nixpkgs.lib.genAttrs supportedSystems (
        system: f (import nixpkgs {inherit system;})
      );
  in {
    packages = forAllSystems (
      pkgs: let
        patchedPkgs = pkgs.extend (final: prev: {
          neovim-unwrapped = prev.neovim-unwrapped.overrideAttrs (old: {
            postInstall =
              ''                mkdir -p $out/share/applications

                         ln -sf \
                           $out/share/applications/nvim.desktop \
                           $out/share/applications/org.neovim.nvim.desktop
              ''
              + (old.postInstall or "");
          });
        });

        pkgList = with pkgs; [
          # LSPs
          lua-language-server
          vscode-langservers-extracted
          emmet-language-server
          rust-analyzer
          ast-grep
          prettier
          black
          alejandra
          rustfmt
          python313Packages.python-lsp-server
          stylua
          nixd

          # Other tools
          lua5_1
          tree-sitter
          ripgrep
          gcc
          cargo
          fzf
          gnumake
          imagemagick
          luarocks
        ];

        neovim = inputs.wrappers.wrappers.neovim.wrap {
          pkgs = patchedPkgs;

          env = {
            CONFIG_ROOT = "/home/waltz/Projects/nvim";
            NVIM_APPNAME = "nvim-waltz-remote";
          };

          runtimePkgs = pkgList;
          settings.config_directory = "/home/waltz/Projects/nvim";
        };
      in {
        default = neovim;
        neovim = neovim;
      }
    );
  };
}
