{ pkgs, ... }: {
  programs.zed-editor = {
    enable = true;
    # TODO: Read
    extensions = [ ];
    extraPackages = with pkgs; [
      nixd
      rust-analyzer
    ];
    # https://mynixos.com/home-manager/option/programs.zed-editor.userKeymaps
    userKeymaps = [
      {
        context = "Editor && VimControl && !VimWaiting && !menu";
        bindings = {
          "space b" = "git::Blame";
          "shift-k" = "editor::Hover";
          "space l f" = "editor::Format";
          "space d" = "diagnostics::Deploy";
          "space f f" = "file_finder::Toggle";
          "space o" = "tab_switcher::Toggle";
          "space e" = "workspace::ToggleLeftDock";
          "space /" = "workspace::NewSearch";
          n = "search::SelectNextMatch";
          "shift-n" = "search::SelectPreviousMatch";
          "space t" = "workspace::NewCenterTerminal";
          "g b" = "editor::ToggleComments";
          "g r" = "editor::FindAllReferences";
          "+ +" = "workspace::Save";
          "space c" = "pane::CloseActiveItem";
        };
      }
      {
        context = "Editor && vim_mode == visual && !VimWaiting && !VimObject";
        bindings = {
          "shift-j" = "editor::MoveLineDown";
          "shift-k" = "editor::MoveLineUp";
        };
      }
      # {
      #   context = "Workspace";
      #   bindings."shift shift" = "file_finder::Toggle";
      # }
      # {
      #   context = "Editor";
      #   bindings."j k" = ["workspace::SendKeystrokes" "escape"];
      # }
      {
        context = "vim_mode == normal || vim_mode == visual";
        bindings = {
          s = "vim::PushSneak";
          "shift-s" = "vim::PushSneakBackward";
        };
      }
      {
        context = "!Editor && TabSwitcher";
        bindings = {
          "ctrl-j" = "menu::SelectNext";
          "ctrl-k" = "menu::SelectPrevious";
          j = "menu::SelectNext";
          k = "menu::SelectPrevious";
        };
      }
      {
        context = "Editor && ( showing_completions || showing_code_actions || edit_prediction )";
        bindings = {
          "ctrl-j" = "menu::SelectNext";
          "ctrl-k" = "menu::SelectPrevious";
          "ctrl-n" = "menu::SelectNext";
          "ctrl-p" = "menu::SelectPrevious";
        };
      }
      {
        context = "(Dock || Terminal || Editor) && !( showing_completions || showing_code_actions || edit_prediction )";
        bindings = {
          "ctrl-h" = "workspace::ActivatePaneLeft";
          "ctrl-l" = "workspace::ActivatePaneRight";
          "ctrl-k" = "workspace::ActivatePaneUp";
          "ctrl-j" = "workspace::ActivatePaneDown";
        };
      }
      {
        bindings."cmd-shift-f4" = "debugger::Start";
      }
      {
        unbind.f4 = "debugger::Start";
      }
      {
        context = "vim_mode == normal";
        unbind."g w" = "vim::PushRewrap";
      }
      {
        context = "vim_operator == gq";
        unbind."g w" = "vim::CurrentLine";
      }
      {
        context = "vim_operator == visual";
        unbind."g w" = "vim::Rewrap";
      }
      {
        context = "(vim_mode == helix_normal || vim_mode == helix_select || vim_mode == normal) && !menu";
        bindings."g w" = "vim::HelixJumpToWord";
      }
      # {
      #   bindings = {
      #     f1 = "debugger::Start";
      #     "cmd-f4" = "debugger::Start";
      #     "cmd-f4 cmd-f4" = "debugger::Start";
      #   };
      # }
    ];
    # https://mynixos.com/home-manager/option/programs.zed-editor.userSettings
    userSettings = {
      vim_mode = true;
      agent.dock = "right";
      git_panel.dock = "left";
      project_panel.dock = "left";
      outline_panel.dock = "left";
      show_edit_predictions = false;
      edit_predications.allow_data_collection = "no";

      telemetry = {
        diagnostics = false;
        metrics = false;
      };
      inlay_hints = {
        enabled = true;
        show_background = false;
        show_other_hints = false;
        show_type_hints = false;
        show_parameter_hints = true;
        show_value_hints = true;
      };
      ui_font_family = "FiraCode Nerd Font";
      theme = {
        mode = "system";
        light = "Catppuccin Latte";
        dark = "Catppuccin Frappé";
      };
      cursor_blink = false;
      wrap_guides = [ 100 ];
      scrollbar.show = "always";
      indent_guides = {
        coloring = "indent_aware";
        background_coloring = "disabled";
      };
      collaboration_panel = {
        dock = "left";
        button = false;
      };
      chat_pannel.button = "never";
      tabs = {
        git_status = true;
        file_icons = true;
      };
      vim.use_smartcase_find = true;

      lsp = {
        cspell = {
          enabled = true;
          language.en.dictionary = [ "openai" ];
        };
        rust-analyzer.initialization_options = {
          # When inserting a type (e.g. in "fill match arms" assist), prefer to use Self over the type name where possible.
          assist.preferSelf = true;
          cargo = {
            allTargets = true;
            buildScripts.enabled = true;
            features = "all";
            #noDefaultFeatures = true;
            #target = "aarch64-linux-android";
            targetDir = true;
          };

          cfg.setTest = true;
          check.command = "clippy";

          # See defaults at https://rust-analyzer.github.io/book/configuration.html
          completion.snippets.custom = {
          };

          diagnostics.disabled = [ "inactive-code" ];
          procMacro.ignored.leptos = [
            "component"
            "server"
          ];
          rust.analyzerTargetDir = true;
        };
      };
      languages.Nix.language_servers = [
        "nixd"
        "!nil"
      ];
    };
    # https://mynixos.com/home-manager/option/programs.zed-editor.userDebug
    userDebug = [ ];
    # https://mynixos.com/home-manager/option/programs.zed-editor.userTasks
    userTasks = [ ];
  };
}
