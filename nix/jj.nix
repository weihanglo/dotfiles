{
  lib,
  ...
}:
{
  programs.jjui = {
    enable = true;
    settings = {
      preview.width_percentage = 75.0;
    };
  };

  programs.jujutsu = {
    enable = true;
    settings = {
      "--scope" = [
        {
          "--when".environments = [ "JJUI" ];
          ui.diff-formatter = "delta";
        }
      ];
      aliases = {
        ci = [
          "commit"
          "--interactive"
        ];
        difft = [
          "diff"
          "--tool"
          "difft"
        ];
        ll = [
          "log"
          "-r"
          "trunk() | stack()::"
        ];
        pl = [
          "git"
          "fetch"
          "--all-remotes"
        ];
        push = [
          "git"
          "push"
        ];
        restack = [
          "rebase"
          "-b"
          "bookmarks() & mutable()"
          "-o"
        ];
        si = [
          "squash"
          "--interactive"
        ];
        tidy = [
          "util"
          "exec"
          "--"
          "bash"
          "-c"
          ''
            {
              jj bookmark list -r 'merged()' -T 'if(remote, "", name ++ "\n")'
              jj bookmark list -T 'if(remote, "", if(present, "", name ++ "\n"))'
            } | sort -u | xargs jj bookmark forget --include-remotes
            jj abandon -r 'stale()'
          ''
          ""
        ];
      };
      git = {
        private-commits = "denylist()";
        push = "weihanglo";
      };
      merge-tools = {
        delta = {
          diff-expected-exit-codes = [
            0
            1
          ];
        };
        difft = {
          diff-args = [
            "--color=always"
            "$left"
            "$right"
          ];
        };
      };
      signing = {
        behavior = "drop";
        backend = lib.mkDefault "gpg";
        key = "CE332572CAB157E9";
      };
      revsets = {
        bookmark-advance-to = "closest_pushable(@)";
        git-sign-on-push = "~signed() & mine()";
      };
      revset-aliases = {
        "closest_pushable(to)" = "heads(::to & ready())";
        "wip()" = "description(glob-i:'wip:*')";
        "private()" = "description(glob-i:'private:*')";
        "denylist()" = "wip() | private()";
        "stack()" = "trunk()..@";
        "merged()" = "::trunk() ~ trunk()";
        "undescribed()" = "description(exact:'')";
        "stale()" = "heads(mutable()) & empty() & undescribed() ~ merges() ~ bookmarks() ~ working_copies()";
        "ready()" = "mutable() ~ denylist() ~ empty() ~ undescribed()";
      };
      ui = {
        pager = "delta";
        diff-formatter = ":git";
      };
      user = {
        name = "Weihang Lo";
        email = "me@weihanglo.tw";
      };
    };
  };
}
