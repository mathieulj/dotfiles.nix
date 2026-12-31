{ pkgs, ... }: {
  programs = {
    neovim = {
      defaultEditor = true;
      enable = true;
      extraConfig = "";
      # extraLuaPackages = [];
      extraPackages = [ ];
      initLua = ''
        -- Adapted from https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua
        vim.g.mapleader = ' '
        vim.g.maplocalleader = ' '
        vim.g.have_nerd_font = true
        vim.o.number = true
        vim.o.mouse = 'a'
        vim.o.showmode = false
        vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
        vim.o.breakindent = true
        vim.o.undofile = true
        vim.o.ignorecase = true
        vim.o.smartcase = true
        vim.o.signcolumn = 'yes'
        vim.o.updatetime = 250
        vim.o.timeoutlen = 300
        vim.o.splitright = true
        vim.o.splitbelow = true
        vim.o.list = true
        vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
        vim.o.inccommand = 'split'
        vim.o.cursorline = true
        vim.o.scrolloff = 10
        vim.o.confirm = true
        vim.opt.foldlevel = 99
        vim.opt.foldlevelstart = 99

        vim.diagnostic.config {
          update_in_insert = false,
          severity_sort = true,
          float = { border = 'rounded', source = 'if_many' },
          underline = { severity = { min = vim.diagnostic.severity.WARN } },
          virtual_text = false,
          virtual_lines = true,

          jump = {
            on_jump = function(_, bufnr)
              vim.diagnostic.open_float {
                bufnr = bufnr,
                scope = 'cursor',
                focus = false,
              }
            end,
          },
        }

        vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

        vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
        vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
        vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
        vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

        vim.api.nvim_create_autocmd('TextYankPost', {
          desc = 'Highlight when yanking (copying) text',
          group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
          callback = function() vim.hl.on_yank() end,
        })

        vim.api.nvim_create_autocmd('LspAttach', {
          group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
          callback = function(event)
            -- NOTE: Remember that Lua is a real programming language, and as such it is possible
            -- to define small helper and utility functions so you don't have to repeat yourself.
            --
            -- In this case, we create a function that lets us more easily define mappings specific
            -- for LSP related items. It sets the mode, buffer and description for us each time.
            local map = function(keys, func, desc, mode)
              mode = mode or 'n'
              vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
            end

            -- Rename the variable under your cursor.
            --  Most Language Servers support renaming across files, etc.
            map('grn', vim.lsp.buf.rename, '[R]e[n]ame')

            -- Execute a code action, usually your cursor needs to be on top of an error
            -- or a suggestion from your LSP for this to activate.
            map('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })

            -- WARN: This is not Goto Definition, this is Goto Declaration.
            --  For example, in C this would take you to the header.
            map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

            -- The following two autocommands are used to highlight references of the
            -- word under your cursor when your cursor rests there for a little while.
            --    See `:help CursorHold` for information about when this is executed
            --
            -- When you move your cursor, the highlights will be cleared (the second autocommand).
            local client = vim.lsp.get_client_by_id(event.data.client_id)
            if client and client:supports_method('textDocument/documentHighlight', event.buf) then
              local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
              vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
                buffer = event.buf,
                group = highlight_augroup,
                callback = vim.lsp.buf.document_highlight,
              })

              vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
                buffer = event.buf,
                group = highlight_augroup,
                callback = vim.lsp.buf.clear_references,
              })

              vim.api.nvim_create_autocmd('LspDetach', {
                group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
                callback = function(event2)
                  vim.lsp.buf.clear_references()
                  vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
                end,
              })
            end

            -- The following code creates a keymap to toggle inlay hints in your
            -- code, if the language server you are using supports them
            --
            -- This may be unwanted, since they displace some of your code
            if client and client:supports_method('textDocument/inlayHint', event.buf) then
              map('<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, '[T]oggle Inlay [H]ints')
            end
          end,
        })
      '';
      plugins = with pkgs.vimPlugins; [
        {
          plugin = guess-indent-nvim;
          config = "require('guess-indent').setup {}";
        }
        {
          plugin = gitsigns-nvim;
          config = ''
            require('gitsigns').setup {
              signs = {
                add = { text = '+' },
                change = { text = '~' },
                delete = { text = '_' },
                topdelete = { text = '‾' },
                changedelete = { text = '~' },
                untracked    = { text = '┆' },
              },
              -- gitsigns.nvim's recommended keymaps:
              on_attach = function(bufnr)
                local gitsigns = require 'gitsigns'
                -- Navigation
                vim.keymap.set('n', ']c', function()
                  if vim.wo.diff then
                    vim.cmd.normal { ']c', bang = true }
                  else
                    gitsigns.nav_hunk 'next'
                  end
                end, { desc = 'Jump to next git [c]hange', buf = bufnr })

                vim.keymap.set('n', '[c', function()
                  if vim.wo.diff then
                    vim.cmd.normal { '[c', bang = true }
                  else
                    gitsigns.nav_hunk 'prev'
                  end
                end, { desc = 'Jump to previous git [c]hange', buf = bufnr })

                -- Visual mode actions
                vim.keymap.set('v', '<leader>hs', function() gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = 'git [s]tage hunk', buf = bufnr })
                vim.keymap.set('v', '<leader>hr', function() gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = 'git [r]eset hunk', buf = bufnr })
                -- Normal mode actions
                vim.keymap.set('n', '<leader>hs', gitsigns.stage_hunk, { desc = 'git [s]tage hunk', buf = bufnr })
                vim.keymap.set('n', '<leader>hr', gitsigns.reset_hunk, { desc = 'git [r]eset hunk', buf = bufnr })
                vim.keymap.set('n', '<leader>hS', gitsigns.stage_buffer, { desc = 'git [S]tage buffer', buf = bufnr })
                vim.keymap.set('n', '<leader>hR', gitsigns.reset_buffer, { desc = 'git [R]eset buffer', buf = bufnr })
                vim.keymap.set('n', '<leader>hp', gitsigns.preview_hunk, { desc = 'git [p]review hunk', buf = bufnr })
                vim.keymap.set('n', '<leader>hi', gitsigns.preview_hunk_inline, { desc = 'git preview hunk [i]nline', buf = bufnr })
                vim.keymap.set('n', '<leader>hb', function() gitsigns.blame_line { full = true } end, { desc = 'git [b]lame line', buf = bufnr })
                vim.keymap.set('n', '<leader>hd', gitsigns.diffthis, { desc = 'git [d]iff against index', buf = bufnr })
                vim.keymap.set('n', '<leader>hD', function() gitsigns.diffthis '~' end, { desc = 'git [D]iff against last commit', buf = bufnr })
                vim.keymap.set('n', '<leader>hQ', function() gitsigns.setqflist 'all' end, { desc = 'git hunk [Q]uickfix list (all files in repo)', buf = bufnr })
                vim.keymap.set('n', '<leader>hq', gitsigns.setqflist, { desc = 'git hunk [q]uickfix list (all changes in this file)', buf = bufnr })
                -- Toggles
                vim.keymap.set('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = '[T]oggle git show [b]lame line', buf = bufnr })
                vim.keymap.set('n', '<leader>tw', gitsigns.toggle_word_diff, { desc = '[T]oggle git intra-line [w]ord diff', buf = bufnr })
                -- Text object
                vim.keymap.set({ 'o', 'x' }, 'ih', gitsigns.select_hunk, { desc = 'text object [i]nside [h]unk', buf = bufnr })
              end,
            }
          '';
        }
        {
          plugin = which-key-nvim;
          config = ''
            require('which-key').setup {
              delay = 0,
              icons = { mappings = vim.g.have_nerd_font },
              spec = {
                { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
                { '<leader>t', group = '[T]oggle' },
                { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
                { 'gr', group = 'LSP Actions', mode = { 'n' } },
              },
            }
          '';
        }
        {
          plugin = tokyonight-nvim;
          config = ''
            require('tokyonight').setup {
              styles = {
                comments = { italic = false },
              },
            }

            vim.cmd.colorscheme 'tokyonight-night'
          '';
        }
        {
          plugin = todo-comments-nvim;
          config = ''
            require('todo-comments').setup { signs = false }
          '';
        }
        {
          plugin = mini-nvim;
          config = ''
            require('mini.icons').setup()
            MiniIcons.mock_nvim_web_devicons()

            local statusline = require 'mini.statusline'
            statusline.setup { use_icons = true }
            statusline.section_location = function() return '%2l:%-2v' end
          '';
        }
        plenary-nvim
        {
          plugin = telescope-nvim;
          config = ''
            require('telescope').setup {
              extensions = {
                ['ui-select'] = { require('telescope.themes').get_dropdown() },
              },
            }

            pcall(require('telescope').load_extension, 'fzf')
            pcall(require('telescope').load_extension, 'ui-select')

            local builtin = require 'telescope.builtin'
            vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
            vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
            vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
            vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
            vim.keymap.set({ 'n', 'v' }, '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
            vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
            vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
            vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
            vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
            vim.keymap.set('n', '<leader>sc', builtin.commands, { desc = '[S]earch [C]ommands' })
            vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = '[ ] Find existing buffers' })

            vim.api.nvim_create_autocmd('LspAttach', {
              group = vim.api.nvim_create_augroup('telescope-lsp-attach', { clear = true }),
              callback = function(event)
                local buf = event.buf

                vim.keymap.set('n', 'grr', builtin.lsp_references, { buffer = buf, desc = '[G]oto [R]eferences' })
                vim.keymap.set('n', 'gri', builtin.lsp_implementations, { buffer = buf, desc = '[G]oto [I]mplementation' })
                vim.keymap.set('n', 'grd', builtin.lsp_definitions, { buffer = buf, desc = '[G]oto [D]efinition' })
                vim.keymap.set('n', 'gO', builtin.lsp_document_symbols, { buffer = buf, desc = 'Open Document Symbols' })
                vim.keymap.set('n', 'gW', builtin.lsp_dynamic_workspace_symbols, { buffer = buf, desc = 'Open Workspace Symbols' })
                vim.keymap.set('n', 'grt', builtin.lsp_type_definitions, { buffer = buf, desc = '[G]oto [T]ype Definition' })
              end,
            })

            vim.keymap.set('n', '<leader>/', function()
              builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
                winblend = 10,
                previewer = false,
              })
            end, { desc = '[/] Fuzzily search in current buffer' })

            vim.keymap.set(
              'n',
              '<leader>s/',
              function()
                builtin.live_grep {
                  grep_open_files = true,
                  prompt_title = 'Live Grep in Open Files',
                }
              end,
              { desc = '[S]earch [/] in Open Files' }
            )

            vim.keymap.set('n', '<leader>sn', function() builtin.find_files { cwd = vim.fn.stdpath 'config', follow = true } end, { desc = '[S]earch [N]eovim files' })
          '';
        }
        telescope-ui-select-nvim
        telescope-fzf-native-nvim
        {
          plugin = fidget-nvim;
          config = "require('fidget').setup {}";
        }
        nvim-lspconfig
        {
          plugin = mason-nvim;
          config = "require('mason').setup {}";
        }
        {
          plugin = mason-lspconfig-nvim;
          config = ''
            require('mason-lspconfig').setup {
              automatic_enable = false,
            }
          '';
        }
        {
          plugin = mason-tool-installer-nvim;
          config = ''
            local servers = {
              tsc = {},
              rust_analyzer = {},
              stylua = {},

              -- Special Lua Config, as recommended by neovim help docs
              lua_ls = {
                on_init = function(client)
                  client.server_capabilities.documentFormattingProvider = false

                  if client.workspace_folders then
                    local path = client.workspace_folders[1].name
                    if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
                  end

                  local current_settings = client.config.settings --[[@as lspconfig.settings.lua_ls]]
                  client.config.settings.Lua = vim.tbl_deep_extend('force', current_settings.Lua, {
                    runtime = {
                      version = 'LuaJIT',
                      path = { 'lua/?.lua', 'lua/?/init.lua' },
                    },
                    workspace = {
                      checkThirdParty = false,
                      -- NOTE: this is a lot slower and will cause issues when working on your own configuration.
                      --  See https://github.com/neovim/nvim-lspconfig/issues/3189
                      library = vim.api.nvim_get_runtime_file("", true),
                    },
                  })
                end,
                ---@type lspconfig.settings.lua_ls
                settings = {
                  Lua = {
                    format = { enable = false },
                  },
                },
              },
            }

            local ensure_installed = vim.tbl_keys(servers or {})
            vim.list_extend(ensure_installed, {
              -- You can add other tools here that you want Mason to install
            })

            require('mason-tool-installer').setup { ensure_installed = ensure_installed }
            for name, server in pairs(servers) do
              vim.lsp.config(name, server)
              vim.lsp.enable(name)
            end
          '';
        }
        {
          plugin = conform-nvim;
          config = ''
            require('conform').setup {
              notify_on_error = false,
              format_on_save = function(bufnr)
                local enabled_filetypes = {
                  rust = true,
                  javascript = true,
                }
                if enabled_filetypes[vim.bo[bufnr].filetype] then
                  return { timeout_ms = 500 }
                else
                  return nil
                end
              end,
              default_format_opts = {
                lsp_format = 'fallback',
              },
              formatters_by_ft = {
                rust = { 'rustfmt' },
                javascript = { "prettierd", "prettier", stop_after_first = true },
              },
            }

            vim.keymap.set({ 'n', 'v' }, '<leader>f', function() require('conform').format { async = true } end, { desc = '[F]ormat buffer' })
          '';
        }
        {
          plugin = luasnip;
          config = "require('luasnip').setup {}";
        }
        {
          plugin = blink-cmp;
          config = ''
            require('blink.cmp').setup {
              keymap = {
                -- 'default' (recommended) for mappings similar to built-in completions
                --   <c-y> to accept ([y]es) the completion.
                --    This will auto-import if your LSP supports it.
                --    This will expand snippets if the LSP sent a snippet.
                -- 'super-tab' for tab to accept
                -- 'enter' for enter to accept
                -- 'none' for no mappings
                --
                -- For an understanding of why the 'default' preset is recommended,
                -- you will need to read `:help ins-completion`
                --
                -- No, but seriously. Please read `:help ins-completion`, it is really good!
                --
                -- All presets have the following mappings:
                -- <tab>/<s-tab>: move to right/left of your snippet expansion
                -- <c-space>: Open menu or open docs if already open
                -- <c-n>/<c-p> or <up>/<down>: Select next/previous item
                -- <c-e>: Hide menu
                -- <c-k>: Toggle signature help
                --
                -- See `:help blink-cmp-config-keymap` for defining your own keymap
                preset = 'default',

                -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
                --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
              },

              appearance = {
                -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
                nerd_font_variant = 'normal',
              },

              completion = {
                -- By default, you may press `<c-space>` to show the documentation.
                -- Optionally, set `auto_show = true` to show the documentation after a delay.
                documentation = { auto_show = false, auto_show_delay_ms = 500 },
              },

              sources = {
                default = { 'lsp', 'path', 'snippets' },
              },

              snippets = { preset = 'luasnip' },

              -- Blink.cmp includes an optional, recommended rust fuzzy matcher,
              -- which automatically downloads a prebuilt binary when enabled.
              --
              -- By default, we use the Lua implementation instead, but you may enable
              -- the rust implementation via `'prefer_rust_with_warning'`
              --
              -- See `:help blink-cmp-config-fuzzy` for more information
              fuzzy = { implementation = 'lua' },

              -- Shows a signature help window while you type arguments for a function
              signature = { enabled = true },
            }
          '';
        }
        {
          plugin = nvim-treesitter.withAllGrammars;
          config = ''
            local treesitter = require("nvim-treesitter")
            treesitter.setup({
            	auto_install = false, -- Parsers are managed by Nix
            	indent = {
            		enable = true,
            		disable = { "python", "yaml" },
            	},
            	highlight = {
            		enable = true,
            		disable = { "yaml" },
            		additional_vim_regex_highlighting = false,
            	},
            })

            local function treesitter_try_attach(buf, language)
              if not vim.api.nvim_buf_is_valid(buf) then return end

              if not vim.treesitter.language.add(language) then return end

              vim.treesitter.start(buf, language)

              vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
              vim.wo.foldmethod = 'expr'

              local has_indent_query = vim.treesitter.query.get(language, 'indents') ~= nil

              if has_indent_query then vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
            end

            vim.api.nvim_create_autocmd('FileType', {
              callback = function(args)
                local buf, filetype = args.buf, args.match

                local language = vim.treesitter.language.get_lang(filetype)
                if not language then return end

                treesitter_try_attach(buf, language)
              end,
            })
          '';
        }
      ];
      viAlias = true;
      vimAlias = true;
      withNodeJs = true;
    };
  };
}
