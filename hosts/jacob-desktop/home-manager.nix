{
  home-manager,
  nixvim,
  nixpkgs-unfree,
  zen-browser,
  ...
}:
{
  home-manager = {

    backupFileExtension = "backup";

    extraSpecialArgs = {
      inherit home-manager nixvim nixpkgs-unfree;
    };

    users.jacob = { pkgs, nixvim, ... }: {

      nixpkgs.config.allowUnfree = true;
      nixpkgs.config.permittedInsecurePackages = [
        "rider-2026.2.4"
      ];

      imports = [
        nixvim.homeModules.nixvim
        zen-browser.homeModules.twilight

        # shell
        ../../programs/home-manager/fish.nix
        ../../programs/home-manager/eza.nix

        # utilities
        ../../programs/home-manager/direnv.nix
        ../../programs/home-manager/tmux.nix
        ../../programs/home-manager/btop.nix
        ../../programs/home-manager/nh.nix

        # notes
        ../../programs/home-manager/obsidian.nix

        # terminals
        ../../programs/home-manager/ghostty.nix

        # code
        ../../programs/home-manager/nixvim.nix
        ../../programs/home-manager/ripgrep.nix
        ../../programs/home-manager/fd.nix
        ../../programs/home-manager/vim.nix
        ../../programs/home-manager/gh.nix
        ../../programs/home-manager/git.nix
        ../../programs/home-manager/lazygit.nix
        ../../programs/home-manager/lazydocker.nix
        ../../programs/home-manager/antigravity-cli.nix
        ../../programs/home-manager/opencode.nix

        # games
        ../../programs/home-manager/mangohud.nix
        ../../programs/home-manager/retroarch.nix

        # internet
        ../../programs/home-manager/zen.nix
        ../../programs/home-manager/discord.nix
        ../../programs/home-manager/chrome.nix
      ];

      home.packages = [
        # utilities
        pkgs.wget
        pkgs.lsof
        pkgs.pciutils
        pkgs.inxi
        pkgs.unzip
        pkgs.lm_sensors
        pkgs.openssl
        pkgs.microfetch
        pkgs.bubblewrap
        pkgs.umu-launcher
        pkgs.kdePackages.kcalc
        pkgs.qbittorrent

        # passwords
        pkgs.nordvpn
        pkgs.nordpass

        # programming
        pkgs.lua
        pkgs.ansible
        pkgs.tree-sitter
        pkgs.nixfmt
        pkgs.nixfmt-tree
        pkgs.glib
        pkgs.gvfs
        pkgs.ilspycmd
        pkgs.roslyn-ls

        # games
        pkgs.prismlauncher

        # art
        pkgs.inkscape
        pkgs.gimp3
        pkgs.blender
        pkgs.imagemagick

        # video
        pkgs.kdePackages.kdenlive
      ];

      programs.home-manager.enable = true;

      home.stateVersion = "24.05";
    };
  };
}
