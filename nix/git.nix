{
  pkgs,
  lib,
  ...
}:
{
  programs.delta.enable = true;

  programs.difftastic = {
    enable = true;
    git = {
      enable = true;
      mode = "difftool";
    };
  };

  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = false;
  };

  programs.git = {
    enable = true;
    ignores = [
      "*.sw[op]"
      "*~"
      ".DS_Store"
      ".idea"
      ".vscode"
      "/.claude/"
      "/.kiro/"
      "/.design-docs/"
      "__debug_bin"
      "__pycache__"
    ];
    includes = [
      {
        path =
          let
            catppuccin-delta = pkgs.fetchFromGitHub {
              owner = "catppuccin";
              repo = "delta";
              rev = "e9e21cffd98787f1b59e6f6e42db599f9b8ab399";
              sha256 = "sha256-04po0A7bVMsmYdJcKL6oL39RlMLij1lRKvWl5AUXJ7Q=";
            };
          in
          "${catppuccin-delta}/catppuccin.gitconfig";
      }
    ];
    lfs.enable = true;
    settings = {
      alias = {
        br = "branch -vv";
        ci = "commit -v";
        co = "checkout";
        cp = "cherry-pick";
        lg = "log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(bold yellow)%d%C(reset)'";
        pl = "pull";
        rb = "rebase";
        sm = "submodule";
        ss = "stash";
        st = "status -sb";
        sw = "switch";
        wt = "worktree";
      };
      color = {
        diff = true;
        interactive = true;
        status = true;
        ui = true;
      };
      column.ui = "auto";
      commit = {
        cleanup = "scissors";
        gpgsign = lib.mkDefault true;
      };
      core = {
        compression = 0;
        editor = "nvim";
        pager = "delta";
        preloadIndex = true;
      };
      diff = {
        colorMoved = "default";
        renames = "copies";
      };
      difftool.prompt = false;
      fetch = {
        prune = true;
        pruneTags = true;
      };
      gpg.format = "openpgp";
      init.defaultBranch = "main";
      log = {
        follow = true;
        date = "iso8601-strict";
      };
      merge = {
        tool = "nvim";
        conflictstyle = "zdiff3";
      };
      mergetool = {
        keepBackup = false;
        prompt = true;
        nvim.cmd = "nvim -d $LOCAL $REMOTE $MERGED -c '$wincmd w' -c 'wincmd J'";
        nvimdiff.cmd = "nvim -d $LOCAL $BASE $REMOTE $MERGED -c '$wincmd w' -c 'wincmd J'";
      };
      pager.difftool = true;
      pull = {
        ff = "only";
        rebase = true;
      };
      rerere.enabled = true;
      rebase = {
        autoSquash = true;
        updateRefs = true;
      };
      user = {
        name = "Weihang Lo";
        email = lib.mkDefault "me@weihanglo.tw";
        signingkey = "CE332572CAB157E9";
      };
    };
    settings.delta = {
      features = "catppuccin-latte";
      # There might not be any application to open hyperlinks on Linux.
      hyperlinks = pkgs.stdenv.hostPlatform.isDarwin;
      line-numbers = true;
    };
  };

  programs.gitui =
    let
      extrawurst-gitui = pkgs.fetchFromGitHub {
        owner = "extrawurst";
        repo = "gitui";
        rev = "99f69671445a8b9f069e07cd4c6c3fee7e07a77b"; # 0.27.0
        sha256 = "sha256-jKJ1XnF6S7clyFGN2o3bHnYpC4ckl/lNXscmf6GRLbI=";
      };
      catppuccin-gitui = pkgs.fetchFromGitHub {
        owner = "catppuccin";
        repo = "gitui";
        rev = "c7661f043cb6773a1fc96c336738c6399de3e617";
        sha256 = "sha256-CRxpEDShQcCEYtSXwLV5zFB8u0HVcudNcMruPyrnSEk=";
      };
    in
    {
      enable = true;
      keyConfig = builtins.readFile "${extrawurst-gitui}/vim_style_key_config.ron";
      theme = builtins.readFile "${catppuccin-gitui}/themes/catppuccin-latte.ron";
    };
}
