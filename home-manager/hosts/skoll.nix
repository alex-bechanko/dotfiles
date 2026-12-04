{
  pkgs,
  ...
}:
{
  imports = [
    ../programs
  ];

  nixpkgs.config = {
    allowUnfree = true;
    allowUnfreePredicate = _: true;
    permittedInsecurePackages = [
      "electron-39.8.10"
    ];
  };

  fonts.fontconfig.enable = true;

  home = {
    username = "alexbechanko";
    homeDirectory = "/home/alexbechanko";

    packages = with pkgs; [
      agenix
      bc
      bitwarden-cli
      bitwarden-desktop
      just
      nerd-fonts.inconsolata
      nerd-fonts.iosevka
      nerd-fonts.iosevka-term
      picocom
      prometheus
      slack
      tio
      tree
      unzip
      xclip
      yq
      zip
    ];

    sessionPath = [
      "/home/alexbechanko/.local/bin"
      "/usr/bin"
      "/usr/sbin"
    ];

    sessionVariables = {
      EDITOR = "nvim";
      DOTFILES = "/home/alexbechanko/Projects/github.com/alex-bechanko/dotfiles/";
    };

    stateVersion = "22.11";
  };

  nvim.enable = true;

  programs = {
    alacritty.enable = true;
    awscli.enable = true;
    bash.enable = true;
    bat.enable = true;
    claude-code.enable = true;
    direnv.enable = true;
    firefox.enable = true;
    fd.enable = true;
    fzf.enable = true;
    gcalcli.enable = true;
    gh.enable = true;
    home-manager.enable = true;
    jq.enable = true;
    htop.enable = true;
    obsidian.enable = true;
    onepassword.enable = true;
    ripgrep.enable = true;
    starship.enable = true;
    towncrier.enable = true;
    visidata.enable = true;
    zellij.enable = true;
    zk.enable = true;

    project-session = {
      enable = true;
      defaultCommand = "direnv exec . claude";
    };

    git = {
      enable = true;

      includes = [
        {
          condition = "gitdir:~/Projects/github.com/alex-bechanko/";
          contents.user.email = "alexbechanko@gmail.com";
          contents.core.sshCommand = "ssh -i ~/.ssh/personal_github_id_ed25519";
        }
      ];

      settings.user.email = "abechanko@utilidata.com";
    };

    jujutsu = {
      enable = true;
      settings.user.email = "abechanko@utilidata.com";
    };

  };

  services.flameshot.enable = true;

  systemd.user.startServices = "sd-switch";

  targets.genericLinux = {
    enable = true;
    gpu.enable = true;
  };

  xdg = {
    enable = true;
    mimeApps = {
      enable = true;
      defaultApplications = {
        "text/html" = "org.mozilla.firefox.desktop";
        "x-scheme-handler/http" = "org.mozilla.firefox.desktop";
        "x-scheme-handler/https" = "org.mozilla.firefox.desktop";
        "x-scheme-handler/about" = "org.mozilla.firefox.desktop";
        "x-scheme-handler/unknown" = "org.mozilla.firefox.desktop";
      };
    };
  };
}
