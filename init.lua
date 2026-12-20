-- ============================================================================
-- OPTIONS
-- ============================================================================

vim.opt.termguicolors = true

vim.opt.relativenumber = true -- relative line numbers
vim.opt.wrap = false -- do not wrap lines by default
vim.opt.scrolloff = 10 -- keep 10 lines above/below cursor
vim.opt.sidescrolloff = 10 -- keep 10 lines to left/right of cursor

vim.opt.tabstop = 2 -- tabwidth
vim.opt.shiftwidth = 2 -- indent width
vim.opt.numberwidth = 1
vim.opt.textwidth = 80 -- text width until wrapped with `gw` motion
vim.opt.softtabstop = 2 -- soft tab stop not tabs on tab/backspace
vim.opt.expandtab = true -- use spaces instead of tabs
vim.opt.smartindent = true -- smart auto-indent
vim.opt.autoindent = true -- copy indent from current line
vim.opt.breakindent = true -- enable break indent
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

vim.opt.ignorecase = true -- case insensitive search
vim.opt.smartcase = true -- case sensitive if uppercase in string
vim.opt.hlsearch = true -- highlight search matches
vim.opt.incsearch = true -- show matches as you type

vim.opt.signcolumn = "yes" -- always show a sign column
vim.opt.colorcolumn = "100" -- show a column at 100 position chars
vim.opt.showmatch = true -- highlights matching brackets
vim.opt.cursorline = true -- highlight the line the cursor is on
vim.opt.cmdheight = 1 -- embedded command line
vim.opt.completeopt = "menuone,noinsert,noselect" -- completion options
vim.opt.showmode = false -- do not show the mode, instead have it in statusline
vim.opt.pumheight = 10 -- popup menu height
vim.opt.pumblend = 10 -- popup menu transparency
vim.opt.winblend = 0 -- floating window transparency
vim.opt.conceallevel = 0 -- do not hide markup
vim.opt.concealcursor = "" -- do not hide cursorline in markup
vim.opt.synmaxcol = 300 -- syntax highlighting limit
vim.opt.fillchars = {
  eob = " ", -- hide "~" on empty lines
  -- fold things, thanks to https://www.reddit.com/r/neovim/comments/1t3aftx/comment/ojvnyqj
  fold = " ",
  foldopen = "▾",
  foldclose = "▸",
  foldinner = " ",
  foldsep = " ",
}

local undodir = vim.fn.expand "~/.vim/undodir"
if
  vim.fn.isdirectory(undodir) == 0 -- create undodir if nonexistent
then
  vim.fn.mkdir(undodir, "p")
end

vim.opt.backup = false -- do not create a backup file
vim.opt.writebackup = false -- do not write to a backup file
vim.opt.swapfile = false -- do not create a swapfile
vim.opt.undofile = true -- do create an undo file
vim.opt.undodir = undodir -- set the undo directory
vim.opt.updatetime = 300 -- faster completion
vim.opt.timeoutlen = 500 -- timeout duration

-- Disabled due to: (Explained from Gemini)
-- 1. The Query: When Neovim starts, it sends invisible queries to your terminal to
-- ask for its capabilities (like cursor shape, background color, and terminal
-- type).
--
-- 2. The Response: Windows Terminal responds back via standard input using ANSI
-- escape sequences, which usually look something like ESC [ ? 62 ; c or ESC [ 0 q.
--
-- 3. The ttimeoutlen Trap: ttimeoutlen controls how many milliseconds Neovim waits
-- after receiving an ESC key to see if it is part of a larger escape sequence.
-- By setting it to 0, Neovim immediately processes the ESC key, terminating the
-- sequence early.
--
-- 4. The "0" Insertion: Because the sequence was broken, Neovim treats the remaining
-- characters from the terminal's response (e.g., [, 0, q, c) as literal
-- keystrokes typed by you. One of these characters triggers a Normal mode
-- command (like c for change) which throws you into Insert mode, and the
-- subsequent 0 gets typed directly into your buffer.
-- vim.opt.ttimeoutlen = 0 -- key code timeout

vim.opt.autoread = true -- auto-reload changes if outside of neovim
vim.opt.autowrite = false -- do not auto-save
vim.opt.confirm = true -- raise a dialog asking if you wish to save the current file

vim.opt.hidden = true -- allow hidden buffers
vim.opt.errorbells = false -- no error sounds
vim.opt.backspace = "indent,eol,start" -- better backspace behaviour
vim.opt.autochdir = false -- do not autochange directories
vim.opt.iskeyword:append "-" -- include - in words
vim.opt.path:append "**" -- include subdirs in search
vim.opt.selection = "inclusive" -- include last char in selection
vim.opt.mouse = "a" -- enable mouse support
vim.opt.modifiable = true -- allow buffer modifications
vim.opt.encoding = "utf-8" -- set encoding

-- Folding: requires treesitter available at runtime; safe fallback if not
vim.opt.foldenable = true -- enable fold yk
vim.opt.foldmethod = "expr" -- use expression for folding
vim.opt.foldexpr = function() return vim.treesitter.foldexpr() end -- use treesitter for folding
vim.opt.foldlevel = 99 -- start with all folds open

vim.opt.splitbelow = true -- horizontal splits go below
vim.opt.splitright = true -- vertical splits go right

vim.opt.wildmenu = true -- tab completion
vim.opt.wildmode = "longest:full,full" -- complete longest common match, full completion list, cycle through with Tab
vim.opt.diffopt:append "linematch:60" -- improve diff display
vim.opt.redrawtime = 10000 -- increase neovim redraw tolerance
vim.opt.maxmempattern = 20000 -- increase max memory

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true
vim.g.rustaceanvim = {
  server = {
    default_settings = {
      -- see https://github.com/rust-lang/rust-analyzer/discussions/17881#discussioncomment-10351763
      ["rust-analyzer"] = {
        cargo = {
          allFeatures = false,
          extraArgs = { "--release" },
          allTargets = false,
        },
      },
    },
  },
}

-- see https://github.com/nvim-tree/nvim-tree.lua/wiki/Open-At-Startup#netrw-hijacking
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- -- Disable entire built-in ftplugin mappings to avoid conflicts.
-- -- See https://github.com/neovim/neovim/tree/master/runtime/ftplugin for built-in ftplugins.
-- vim.g.no_plugin_maps = true
-- see https://github.com/neovim/neovim/issues/14433#issuecomment-1183682651
vim.g.omni_sql_default_compl_type = "syntax"

vim.filetype.add { extension = { zul = "html" } }
vim.filetype.add {
  pattern = {
    [".*/*.cf.yaml"] = "cloudformation",
  },
}

-- see https://www.reddit.com/r/neovim/comments/1byy8lu/copying_to_the_windows_clipboard_from_wsl2
-- idk why but in order to work it need both copy and paste
if vim.fn.has "wsl" == 1 then
  vim.g.clipboard = {
    name = "WslClipboard",
    copy = {
      ["+"] = "clip.exe",
    },
    paste = {
      ["+"] = 'powershell.exe -NoLogo -NoProfile -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
    },
    cache_enabled = 0,
  }
  vim.keymap.set({ "v" }, "y", '"+y', { noremap = true, silent = true, desc = "clipboard: yank selection to the Windows system clipboard (WSL, clip.exe)" })
end

-- ============================================================================
-- KEYMAPS
-- ============================================================================

-- Exit terminal mode in the builtin terminal.
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "terminal: exit terminal insert mode back to normal mode" })
-- Keybinds to make split navigation easier.
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "window: move focus to the split on the left" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "window: move focus to the split on the right" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "window: move focus to the split below" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "window: move focus to the split above" })
-- Resize the current window using hjkl motions.
vim.keymap.set("n", "<A-k>", "<Cmd>resize -2<CR>", { desc = "window: shrink current split height by 2 rows" })
vim.keymap.set("n", "<A-j>", "<Cmd>resize +2<CR>", { desc = "window: grow current split height by 2 rows" })
vim.keymap.set("n", "<A-l>", "<Cmd>vertical resize -2<CR>", { desc = "window: shrink current split width by 2 columns" })
vim.keymap.set("n", "<A-h>", "<Cmd>vertical resize +2<CR>", { desc = "window: grow current split width by 2 columns" })
vim.keymap.set("n", "<A-0>", "<C-w>=", { desc = "window: equalize the size of every split" })
-- see https://www.reddit.com/r/neovim/comments/1fq0y8u/comment/lp2ez92
vim.keymap.set({ "x" }, "y", '"+y', { noremap = true, silent = true, desc = "clipboard: yank selection to the system clipboard register" })
vim.keymap.set("n", "<Esc>", function() vim.cmd "nohlsearch" end, { silent = true, desc = "search: clear the search match highlight (nohlsearch)" })
-- thanks to https://github.com/saghen/blink.cmp/discussions/2218#discussioncomment-14803834
-- clear snippet placeholder highlight on exit to normal mode
vim.keymap.set({ "i", "s" }, "<ESC>", function()
  if vim.snippet then vim.snippet.stop() end
  return "<ESC>"
end, { expr = true, desc = "blink.cmp: stop the active snippet session and leave insert mode" })
-- thanks to https://github.com/pawelgrzybek/dotfiles/blob/master/nvim/lua/keymaps.lua#L92-L107
-- incremental outter selection treesitter/lsp
vim.keymap.set({ "n", "x", "o" }, "<A-o>", function()
  if vim.treesitter.get_parser(nil, nil, { error = false }) then
    require("vim.treesitter._select").select_parent(vim.v.count1)
  else
    vim.lsp.buf.selection_range(vim.v.count1)
  end
end, { desc = "nvim-treesitter: expand selection to the parent node, falling back to lsp selection range" })
-- incremental outter selection treesitter/lsp
vim.keymap.set({ "n", "x", "o" }, "<A-i>", function()
  if vim.treesitter.get_parser(nil, nil, { error = false }) then
    require("vim.treesitter._select").select_child(vim.v.count1)
  else
    vim.lsp.buf.selection_range(-vim.v.count1)
  end
end, { desc = "nvim-treesitter: shrink selection to the child node, falling back to lsp selection range" })
vim.keymap.set("n", "<C-t>", function()
  for _, win in ipairs(vim.fn.getwininfo()) do
    if win.quickfix == 1 then
      vim.cmd "cclose"
      return
    end
  end
  vim.diagnostic.setqflist()
end, { desc = "diagnostic: toggle the quickfix list of all workspace diagnostics" })
vim.keymap.set("n", "<leader>tn", function()
  local rnu = vim.wo.relativenumber
  vim.wo.relativenumber = not rnu
  vim.wo.number = rnu
end, { desc = "number: toggle between relative and absolute line numbers" })

-- ============================================================================
-- AUTOCMDS
-- ============================================================================

local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  desc = "Highlight when yanking (copying) text",
  callback = function() vim.highlight.on_yank() end,
})

-- Return to last cursor position
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  desc = "Restore last cursor position",
  callback = function()
    if vim.o.diff then -- except in diff mode
      return
    end

    local last_pos = vim.api.nvim_buf_get_mark(0, '"') -- {line, col}
    local last_line = vim.api.nvim_buf_line_count(0)

    local row = last_pos[1]
    if row < 1 or row > last_line then return end

    pcall(vim.api.nvim_win_set_cursor, 0, last_pos)
  end,
})

-- No auto continue comments on new line
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("no_auto_comment", {}),
  callback = function() vim.opt_local.formatoptions:remove { "c", "r", "o" } end,
})

-- ============================================================================
-- PLUGINS
-- ============================================================================

-- True when running under WSL. Use in a plugin spec as
-- `enabled = not_wsl` to skip loading that plugin under WSL.
local function is_wsl()
  if vim.env.WSL_DISTRO_NAME or vim.env.WSL_INTEROP then return true end
  local ok, osrelease = pcall(vim.fn.readfile, "/proc/sys/kernel/osrelease")
  return ok and osrelease[1] and osrelease[1]:lower():find "microsoft" ~= nil
end

local function not_wsl() return not is_wsl() end

local lze = require "lze"
lze.load {
  { "nvim-web-devicons", lazy = true, dep_of = { "fzf-lua", "trouble.nvim" } },
  { "nvim-nio", lazy = true, dep_of = { "nvim-dap" } },
  { "plenary.nvim", lazy = true, dep_of = { "todo-comments.nvim" } },
  { "nui.nvim", lazy = true, dep_of = { "noice.nvim" } },
  { "friendly-snippets", lazy = true, dep_of = { "blink.cmp" } },
}

-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- LSP, Completions, Snippets
-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
local servers = {
  basedpyright = {},
  phpactor = {},
  arduino_language_server = {},
  lemminx = {},
  protols = {},
  terraformls = {},
  ruff = {},
  gopls = {},
  biome = {},
  elp = {},
  tailwindcss = {},
  qmlls = { cmd = { "qmlls", "-E" } },
  nixd = (function()
    local nixfiles_flake = vim.env.HOME .. "/nixfilesv2"
    return {
      settings = {
        nixd = {
          nixpkgs = {
            expr = string.format(
              [[
                let
                  flake = builtins.getFlake "%s";
                in import flake.inputs.nixpkgs {
                  overlays = builtins.attrValues flake.outputs.overlays;
                }
              ]],
              nixfiles_flake
            ),
          },
          options = {
            nixos = {
              expr = string.format('(builtins.getFlake "%s").nixosConfigurations."t4nix".options', nixfiles_flake),
            },
            home_manager = {
              expr = string.format('(builtins.getFlake "%s").homeConfigurations."mirza@t4nix".options', nixfiles_flake),
            },
          },
        },
      },
    }
  end)(),
  lua_ls = {
    settings = {
      Lua = {
        completion = { callSnippet = "Replace" },
        diagnostics = {
          globals = { "nixCats", "vim" },
          disable = { "missing-fields" },
        },
      },
    },
  },
  yamlls = {
    settings = {
      yaml = {
        validate = false,
        hover = true,
        completion = true,
        format = { enable = true, bracketSpacing = true },
        schemaStore = { enable = true },
      },
    },
  },
  tsc = {
    on_attach = function(client, _) client.server_capabilities.codeActionProvider = false end,
    settings = {
      typescript = {
        format = { enable = false },
        preferences = {
          quoteStyle = "double",
          -- Thanks to https://github.com/LazyVim/LazyVim/discussions/1124#discussioncomment-10237303
          includeCompletionsForModuleExports = true,
          includeCompletionsForImportStatements = true,
          importModuleSpecifier = "non-relative",
        },
      },
    },
  },
  -- complementary lsp with tsc solely for better code action, remove later
  -- when tsc code action become better
  vtsls = {
    -- diagnostics have no server_capabilities switch to turn off, and neovim keeps a
    -- separate namespace per client, so tsc and vtsls would each report every error
    handlers = {
      ["textDocument/publishDiagnostics"] = function() end,
    },
    on_attach = function(client, _)
      -- taken from https://github.com/sergiornelas/nvim/blob/261d3b8bb633e0c9a7253d9b5243d9e985a56f5f/lua/plugins/lsp/capabilities/tsgo.lua
      -- based on https://www.reddit.com/r/neovim/comments/1rxc29w/comment/ob8varr

      local caps = client.server_capabilities

      -- UX / interaction
      caps.hoverProvider = false
      caps.completionProvider = false
      caps.definitionProvider = false
      caps.declarationProvider = false
      caps.implementationProvider = false
      caps.referencesProvider = false
      caps.renameProvider = false
      caps.signatureHelpProvider = false
      caps.documentHighlightProvider = false

      -- symbols / navegation
      caps.documentSymbolProvider = false
      caps.workspaceSymbolProvider = false

      -- format / tokens
      caps.documentFormattingProvider = false
      caps.documentRangeFormattingProvider = false
      caps.semanticTokensProvider = nil

      -- other
      caps.typeDefinitionProvider = false
      caps.callHierarchyProvider = false
      caps.selectionRangeProvider = false
      caps.inlayHintProvider = false
    end,
  },
}

lze.load {
  {
    "nvim-lspconfig",
    -- see https://www.reddit.com/r/neovim/comments/1nb0w5k/comment/nczrv70
    lazy = false,
    after = function()
      for server_name, config in pairs(servers) do
        vim.lsp.config(server_name, config)
        vim.lsp.enable(server_name)
      end

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(event)
          vim.keymap.set(
            "n",
            "<leader>th",
            function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end,
            { desc = "nvim-lspconfig: toggle lsp inlay hints in this buffer" }
          )

          vim.diagnostic.config {
            severity_sort = true,
            float = { border = "rounded", source = "if_many" },
            underline = { severity = vim.diagnostic.severity.ERROR },
            signs = {
              text = {
                [vim.diagnostic.severity.ERROR] = "󰅚 ",
                [vim.diagnostic.severity.WARN] = "󰀪 ",
                [vim.diagnostic.severity.INFO] = "󰋽 ",
                [vim.diagnostic.severity.HINT] = "󰌶 ",
              },
            },
            virtual_text = {
              source = "if_many",
              spacing = 2,
              current_line = true,
              format = function(diagnostic)
                local diagnostic_message = {
                  [vim.diagnostic.severity.ERROR] = diagnostic.message,
                  [vim.diagnostic.severity.WARN] = diagnostic.message,
                  [vim.diagnostic.severity.INFO] = diagnostic.message,
                  [vim.diagnostic.severity.HINT] = diagnostic.message,
                }
                return diagnostic_message[diagnostic.severity]
              end,
            },
          }
        end,
      })
    end,
  },
  {
    "blink.cmp",
    lazy = true,
    event = { "InsertEnter", "CmdlineEnter" },
    after = function()
      require("blink.cmp").setup {
        sources = {
          default = { "lsp", "path", "buffer", "snippets", "omni" },
          providers = { snippets = { opts = { extended_filetypes = { typescriptreact = { "html" } } } } },
        },
        fuzzy = { implementation = "prefer_rust" },
        appearance = { nerd_font_variant = "mono" },
        completion = {
          list = { selection = { auto_insert = false } },
          documentation = {
            auto_show = true,
            auto_show_delay_ms = 500,
            window = { border = "single" },
          },
        },
      }
    end,
  },
  {
    "nvim-jdtls",
    lazy = true,
    ft = "java",
    after = function()
      local config = {
        cmd = {
          vim.env.JDTLS_BIN_PATH,
          string.format("--jvm-arg=-javaagent:%s", vim.env.LOMBOK_JAR_PATH),
          "--jvm-arg=-Xmx4g",
        },

        settings = {
          java = {
            settings = { url = vim.fn.stdpath "config" .. "/org.eclipse.jdt.core.formatter.prefs" },
            completion = {
              favoriteStaticMembers = {
                "org.mockito.Mockito.*",
                "org.mockito.ArgumentMatchers.*",
                "org.assertj.core.api.Assertions.*",
                "org.springframework.test.web.client.match.MockRestRequestMatchers.*",
                "org.springframework.test.web.client.response.MockRestResponseCreators.*",
              },
              importOrder = {
                "java",
                "javax",
                "jakarta",
                "com",
                "org",
                "id",
              },
              maxResults = 50,
            },
            saveActions = { organizeImports = true },
            sources = {
              organizeImports = {
                starThreshold = 9999,
                staticStarThreshold = 9999,
              },
            },
            codeGeneration = {
              useBlocks = true,
              addFinalForNewDeclaration = "all",
            },
            contentProvider = { preferred = "fernflower" },
          },
        },

        init_options = { bundles = {} },

        handlers = {
          ["language/status"] = function() end,
        },
      }

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "java",
        callback = function() require("jdtls").start_or_attach(config) end,
      })

      require("jdtls").start_or_attach(config)
    end,
  },
  {
    "roslyn.nvim",
    lazy = true,
    ft = { "cs", "razor", "cshtml" },
    after = function() require("roslyn").setup {} end,
  },
  {
    "rustaceanvim",
    -- already lazy, as the docs said
    lazy = false,
    after = function()
      vim.api.nvim_create_autocmd("BufWritePost", {
        pattern = "*.rs",
        callback = function()
          local cwd = vim.lsp.buf.list_workspace_folders()
          if not (cwd == nil) then
            if vim.fn.filereadable(cwd[1] .. "/Dioxus.toml") == 1 then
              local command = "dx fmt --file %"
              vim.cmd("silent ! " .. command)
            end
          end
        end,
      })
    end,
  },
  {
    "go.nvim",
    lazy = true,
    ft = { "go", "gomod" },
    after = function()
      require("go").setup {
        lsp_keymaps = false,
        lsp_cfg = false,
        icons = false,
        dap_debug = false,
      }

      -- see https://github.com/ray-x/go.nvim?tab=readme-ov-file#run-gofmt--goimports-on-save
      local format_sync_grp = vim.api.nvim_create_augroup("goimports", {})
      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*.go",
        callback = function() require("go.format").goimports() end,
        group = format_sync_grp,
      })

      vim.lsp.inlay_hint.enable(false)
    end,
  },
}

-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- Highlighting, Formatting, Lint
-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
lze.load {
  {
    "nvim-treesitter",
    lazy = false,
    after = function()
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local buf, filetype = args.buf, args.match

          local language = vim.treesitter.language.get_lang(filetype)
          if not language then return end

          -- check if parser exists and load it
          if not vim.treesitter.language.add(language) then return end
          -- enables syntax highlighting (skip filetypes with dedicated syntax plugins)
          local ts_highlight_disabled = { "tex" }
          if not vim.tbl_contains(ts_highlight_disabled, filetype) then vim.treesitter.start(buf, language) end

          -- enables treesitter based folds
          -- for more info on folds see `:help folds`
          -- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
          -- vim.wo.foldmethod = 'expr'

          -- enables treesitter based indentation
          vim.bo.indentexpr = function() return require("nvim-treesitter").indentexpr() end
        end,
      })
    end,
  },
  {
    "conform.nvim",
    lazy = true,
    event = "BufWritePre",
    cmd = "ConformInfo",
    -- desc is duplicated on the real keymap below: this one labels the lze lazy
    -- load stub so the mapping is still searchable before conform.nvim loads
    keys = { { "<leader>f", desc = "conform.nvim: format the current buffer asynchronously" } },
    after = function()
      local conform = require "conform"

      local js_formatter_cache = {}
      local function detect_js_formatter(bufnr)
        local name = vim.api.nvim_buf_get_name(bufnr)
        local dir = name ~= "" and vim.fs.dirname(name) or vim.fn.getcwd()
        if js_formatter_cache[dir] then return js_formatter_cache[dir] end

        local biome = vim.fs.find({ "biome.json", "biome.jsonc" }, { upward = true, path = dir })[1]
        if biome then
          js_formatter_cache[dir] = { "biome" }
          return js_formatter_cache[dir]
        end

        local prettier = vim.fs.find({
          ".prettierrc",
          ".prettierrc.json",
          ".prettierrc.yaml",
          ".prettierrc.yml",
          ".prettierrc.js",
          ".prettierrc.cjs",
          ".prettierrc.mjs",
          ".prettierrc.toml",
          "prettier.config.js",
          "prettier.config.cjs",
          "prettier.config.mjs",
        }, { upward = true, path = dir })[1]
        if prettier then
          js_formatter_cache[dir] = { "prettier" }
          return js_formatter_cache[dir]
        end

        js_formatter_cache[dir] = {}
        return js_formatter_cache[dir]
      end

      conform.setup {
        notify_on_error = false,
        format_after_save = function(bufnr)
          local disabled_filetypes = {
            c = true,
            cpp = true,
            java = true,
          }
          local lsp_format_opt
          if disabled_filetypes[vim.bo[bufnr].filetype] then
            lsp_format_opt = "never"
          else
            lsp_format_opt = "fallback"
          end
          return {
            timeout_ms = 500,
            lsp_format = lsp_format_opt,
          }
        end,
        formatters_by_ft = {
          lua = { "stylua" },
          nix = { "alejandra" },
          html = { "biome" },
          javascript = detect_js_formatter,
          javascriptreact = detect_js_formatter,
          typescript = detect_js_formatter,
          typescriptreact = detect_js_formatter,
          vue = detect_js_formatter,
          svelte = detect_js_formatter,
          css = detect_js_formatter,
          scss = detect_js_formatter,
          json = detect_js_formatter,
          jsonc = detect_js_formatter,
        },
      }
      vim.keymap.set("n", "<leader>f", function() conform.format { async = true } end, { desc = "conform.nvim: format the current buffer asynchronously" })
    end,
  },
  {
    "nvim-lint",
    lazy = true,
    event = { "BufReadPost" },
    after = function()
      local lint = require "lint"
      lint.linters_by_ft = {
        cloudformation = { "cfn_lint" },
        dockerfile = { "hadolint" },
      }

      local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        group = lint_augroup,
        callback = function()
          -- Only run the linter in buffers that you can modify in order to
          -- avoid superfluous noise, notably within the handy LSP pop-ups that
          -- describe the hovered symbol using Markdown.
          if vim.bo.modifiable then lint.try_lint() end
        end,
      })
    end,
  },
}

-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- Debugger (DAP)
-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
lze.load {
  {
    "nvim-dap-view",
    lazy = true,
    on_plugin = "nvim-dap",
    after = function()
      local dapview = require "dap-view"
      dapview.setup {
        auto_toggle = true,
        winbar = {
          controls = { enabled = true },
          sections = { "console", "watches", "scopes", "exceptions", "breakpoints", "threads", "repl" },
          default_section = "console",
        },
      }
      vim.keymap.set("n", "<F7>", dapview.toggle, { desc = "nvim-dap-view: toggle the debugger panel (console, scopes, breakpoints)" })
      vim.keymap.set("n", "<leader>dw", dapview.add_expr, { desc = "nvim-dap-view: add a watch expression for the debugger" })
    end,
  },
  {
    "nvim-dap",
    lazy = true,
    event = "DeferredUIEnter",
    after = function()
      local dap = require "dap"

      -- remap .vscode/launch.json location to dap.jsonc
      -- .vscode folder in a project are too sussy baka
      local getconfig = require("dap.ext.vscode").getconfigs
      require("dap.ext.vscode").getconfigs = function() return getconfig(vim.fn.getcwd() .. "/dap.jsonc") end

      -- Go
      -- see https://codeberg.org/mfussenegger/nvim-dap/wiki/Debug-Adapter-installation#go-using-delve-directly
      dap.adapters.delve = function(callback, config)
        if config.mode == "remote" and config.request == "attach" then
          callback {
            type = "server",
            host = config.host or "127.0.0.1",
            port = config.port or "38697",
          }
        else
          callback {
            type = "server",
            port = "${port}",
            executable = {
              command = "dlv",
              args = { "dap", "-l", "127.0.0.1:${port}", "--log", "--log-output=dap" },
              detached = vim.fn.has "win32" == 0,
            },
          }
        end
      end
      -- TypeScript (and JavaScript also i think)
      -- bug https://github.com/mfussenegger/nvim-dap/issues/1492
      dap.adapters["pwa-node"] = {
        type = "server",
        host = "localhost",
        port = "${port}",
        executable = {
          command = "js-debug",
          args = { "${port}" },
        },
      }

      vim.api.nvim_set_hl(0, "DapBreak", { fg = "#e51400" })
      vim.api.nvim_set_hl(0, "DapStop", { fg = "#ffcc00" })
      local breakpoint_icons = vim.g.have_nerd_font
          and {
            Breakpoint = "",
            BreakpointCondition = "",
            BreakpointRejected = "",
            LogPoint = "",
            Stopped = "",
          }
        or {
          Breakpoint = "●",
          BreakpointCondition = "⊜",
          BreakpointRejected = "⊘",
          LogPoint = "◆",
          Stopped = "⭔",
        }
      for type, icon in pairs(breakpoint_icons) do
        local tp = "Dap" .. type
        local hl = (type == "Stopped") and "DapStop" or "DapBreak"
        vim.fn.sign_define(tp, { text = icon, texthl = hl, numhl = hl })
      end

      vim.keymap.set("n", "<F5>", dap.continue, { desc = "nvim-dap: start or continue the debug session" })
      vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint, { desc = "nvim-dap: toggle a breakpoint on the current line" })

      -- load nvim-dap-view after dap configured
      lze.trigger_load { "nvim-dap-view" }
    end,
  },
}

-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- UI
-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
lze.load {
  {
    "fzf-lua",
    lazy = true,
    event = "DeferredUIEnter",
    after = function()
      local fzflua = require "fzf-lua"
      fzflua.setup {
        "border-fused",
        previewers = {
          builtin = {
            syntax_limit_b = 1024 * 100,
          },
          extensions = {
            ["png"] = { "chafa" },
            ["svg"] = { "chafa" },
            ["jpg"] = { "chafa" },
          },
        },
      }

      -- - "gra" (Normal and Visual mode) is mapped to |vim.lsp.buf.code_action()|
      -- - "gri" is mapped to |vim.lsp.buf.implementation()|
      -- - "grn" is mapped to |vim.lsp.buf.rename()|
      -- - "grr" is mapped to |vim.lsp.buf.references()|
      -- - "grt" is mapped to |vim.lsp.buf.type_definition()|
      -- - "grx" is mapped to |vim.lsp.codelens.run()|
      -- - "gO" is mapped to |vim.lsp.buf.document_symbol()|
      -- - CTRL-S (Insert mode) is mapped to |vim.lsp.buf.signature_help()|
      -- - |v_an| and |v_in| fall back to LSP |vim.lsp.buf.selection_range()| if
      --   treesitter is not active.
      -- - |gx| handles `textDocument/documentLink`. Example: with gopls, invoking gx
      --   on "os" in this Go code will open documentation externally: >
      fzflua.register_ui_select(function(_, items)
        local min_h, max_h = 0.15, 0.70
        local h = (#items + 4) / vim.o.lines
        if h < min_h then
          h = min_h
        elseif h > max_h then
          h = max_h
        end
        return { winopts = { height = h, width = 0.60, row = 0.40 } }
      end)

      -- Keymaps
      vim.keymap.set("n", "<leader>sh", fzflua.helptags, { desc = "fzf-lua: search neovim help tags and documentation" })
      vim.keymap.set("n", "<leader>sk", fzflua.keymaps, { desc = "fzf-lua: search all keymaps and their descriptions" })
      vim.keymap.set("n", "<leader>sm", fzflua.marks, { desc = "fzf-lua: search marks and jump to one" })
      vim.keymap.set(
        "n",
        "<leader>sf",
        function()
          fzflua.files {
            actions = { ["ctrl-g"] = { require("fzf-lua").actions.toggle_ignore } },
            formatter = "path.filename_first",
            previewer = false,
            winopts = {
              height = 0.70,
              width = 0.50,
            },
          }
        end,
        { desc = "fzf-lua: search files by filename in the current project (ctrl-g toggles ignored files)" }
      )
      vim.keymap.set(
        "n",
        "<leader>sg",
        function()
          fzflua.live_grep {
            winopts = {
              preview = {
                layout = "vertical",
                vertical = "down:70%",
              },
            },
            formatter = "path.filename_first",
          }
        end,
        { desc = "fzf-lua: live grep for text across every file in the project" }
      )
      vim.keymap.set(
        "n",
        "<leader>/",
        function()
          fzflua.lgrep_curbuf {
            winopts = {
              width = 0.6,
              preview = {
                layout = "vertical",
                vertical = "down:60%",
              },
            },
          }
        end,
        { desc = "fzf-lua: live grep for text inside the current buffer only" }
      )
      vim.keymap.set(
        "n",
        "<leader><leader>",
        function()
          fzflua.buffers {
            formatter = "path.filename_first",
            previewer = false,
            winopts = { width = 0.4, height = 0.8 },
          }
        end,
        { desc = "fzf-lua: switch between open buffers" }
      )

      -- LSP Keymaps
      vim.keymap.set("n", "gd", fzflua.lsp_definitions, { desc = "fzf-lua: go to the lsp definition of the symbol under the cursor" })
      -- vim.keymap.set("n", "gi", fzflua.lsp_implementations)
      vim.keymap.set(
        "n",
        "gO",
        function()
          fzflua.lsp_document_symbols {
            previewer = false,
            winopts = {
              width = 0.5,
              height = 0.7,
            },
          }
        end,
        { noremap = true, silent = true, desc = "fzf-lua: search lsp document symbols in the current buffer" }
      )
      vim.keymap.set(
        "n",
        "grr",
        function()
          fzflua.lsp_references {
            winopts = {
              preview = {
                layout = "vertical",
                vertical = "down:60%",
              },
            },
          }
        end,
        { noremap = true, silent = true, desc = "fzf-lua: search lsp references to the symbol under the cursor" }
      )
      vim.keymap.set(
        { "n", "v" },
        "gra",
        function()
          fzflua.lsp_code_actions {
            previewer = false,
            winopts = {
              width = 0.4,
              height = 0.3,
            },
          }
        end,
        { noremap = true, silent = true, desc = "fzf-lua: pick an lsp code action for the cursor or selection" }
      )
    end,
  },
  {
    "hover.nvim",
    lazy = true,
    keys = {
      { "K", desc = "hover.nvim: show hover documentation for the symbol under the cursor" },
      { "gK", desc = "hover.nvim: enter the hover window to scroll it" },
    },
    after = function()
      require("hover").config {
        title = false,
      }
      vim.keymap.set("n", "K", function() require("hover").open() end, { desc = "hover.nvim: show hover documentation for the symbol under the cursor" })
      vim.keymap.set("n", "gK", function() require("hover").enter() end, { desc = "hover.nvim: enter the hover window to scroll it" })
    end,
  },
  {
    "goto-preview",
    lazy = true,
    keys = {
      { "gp", desc = "goto-preview: peek the definition of the symbol under the cursor in a floating window" },
    },
    after = function()
      local goto_preview = require "goto-preview"
      goto_preview.setup {}
      vim.keymap.set("n", "gp", goto_preview.goto_preview_definition, { desc = "goto-preview: peek the definition of the symbol under the cursor in a floating window" })
    end,
  },
  {
    "fidget.nvim",
    lazy = true,
    event = "DeferredUIEnter",
    after = function() require("fidget").setup {} end,
  },
  {
    "snacks.nvim",
    lazy = true,
    event = "DeferredUIEnter",
    after = function()
      local snacks = require "snacks"
      snacks.setup {
        zen = {
          enabled = true,
          -- toggles = { dim = false },
        },
        toggles = { dim = false },
        styles = { zen = { backdrop = { transparent = false } } },
      }
      vim.keymap.set("n", "<leader>z", function() snacks.zen() end, { desc = "snacks.nvim: toggle zen mode (distraction free centered buffer)" })
    end,
  },
  {
    "nvim-tree.lua",
    lazy = true,
    keys = {
      { "<leader>e", desc = "nvim-tree.lua: toggle the file explorer tree in a centered floating window" },
    },
    after = function()
      require("nvim-tree").setup {
        view = {
          relativenumber = true,
          float = {
            enable = true,
            -- recomputed on every open so the window stays centered after resizes
            open_win_config = function()
              local width = math.floor(vim.o.columns * 0.5)
              local height = math.floor((vim.o.lines - vim.o.cmdheight) * 0.7)
              return {
                relative = "editor",
                border = "rounded",
                width = width,
                height = height,
                row = math.floor((vim.o.lines - height) / 2) - 1,
                col = math.floor((vim.o.columns - width) / 2),
              }
            end,
          },
        },
        update_focused_file = { enable = true, update_root = false },
        filters = { dotfiles = false, git_ignored = false },
        renderer = { group_empty = true },
        actions = { open_file = { quit_on_open = true } },
      }
      -- vim.keymap.set("n", "<leader>e", function() require("nvim-tree.api").tree.toggle { find_file = true } end, { desc = "Toggle NvimTree" })
      vim.keymap.set("n", "<leader>e", function() require("nvim-tree.api").tree.toggle() end, { desc = "nvim-tree.lua: toggle the file explorer tree in a centered floating window" })
    end,
  },
  {
    "nvim.undotree",
    lazy = true,
    event = "DeferredUIEnter",
    after = function() vim.keymap.set("n", "<leader>u", require("undotree").open, { desc = "nvim.undotree: open the undo history tree for this buffer" }) end,
  },
  {
    "blink.indent",
    -- enabled = false,
    lazy = true,
    event = "DeferredUIEnter",
    -- ft = { "javascriptreact", "typescriptreact" },
    after = function() require("blink.indent").setup { scope = { enabled = false } } end,
  },
}

-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- Editor
-- ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
lze.load {
  {
    "gitsigns.nvim",
    lazy = true,
    event = "BufReadPost",
    after = function()
      require("gitsigns").setup {
        signs = {
          add = { text = "+" },
          change = { text = "~" },
          delete = { text = "_" },
          topdelete = { text = "‾" },
          changedelete = { text = "~" },
        },
      }
    end,
  },
  {
    "todo-comments.nvim",
    lazy = true,
    event = "BufReadPost",
    after = function() require("todo-comments").setup {} end,
  },
  {
    "nvim-colorizer.lua",
    lazy = true,
    event = "BufReadPre",
    after = function()
      require("colorizer").setup {
        options = { parsers = { css_fn = true } },
      }
      vim.keymap.set("n", "gtc", ":ColorizerToggle<cr>", { desc = "nvim-colorizer.lua: toggle inline color code highlighting (hex, rgb, css)" })
    end,
  },
  {
    "mini.nvim",
    lazy = true,
    event = "BufReadPost",
    after = function()
      require("mini.surround").setup {}

      local spec_treesitter = require("mini.ai").gen_spec.treesitter
      require("mini.ai").setup {
        n_lines = 500,
        custom_textobjects = {
          ["c"] = spec_treesitter { a = "@class.outer", i = "@class.inner" },
          ["/"] = spec_treesitter { a = "@comment.outer", i = "@comment.inner" },
          ["i"] = spec_treesitter { a = "@conditional.outer", i = "@conditional.inner" },
          ["f"] = spec_treesitter { a = "@function.outer", i = "@function.inner" },
          ["o"] = spec_treesitter { a = "@loop.inner", i = "@loop.outer" },
        },
      }
      -- motions:
      -- [r]eplace
      -- [m]ultiply
      -- [x]change (swap)
      -- [=]evaluate
      -- [s]ort
      require("mini.operators").setup {
        replace = { prefix = "cr" },
        exchange = { prefix = "cx" },
      }
    end,
  },
  {
    "treesj",
    lazy = true,
    keys = { { "<space>j", desc = "treesj: toggle splitting or joining the block under the cursor onto multiple lines" } },
    after = function()
      local treesj = require "treesj"
      treesj.setup {
        use_default_keymaps = false,
        max_join_length = 1024,
      }
      vim.keymap.set("n", "<space>j", treesj.toggle, { desc = "treesj: toggle splitting or joining the block under the cursor onto multiple lines" })
    end,
  },
  {
    "highlight-undo.nvim",
    lazy = true,
    keys = {
      { "u", desc = "highlight-undo.nvim: undo and briefly highlight the restored text" },
      { "<C-r>", desc = "highlight-undo.nvim: redo and briefly highlight the restored text" },
    },
    after = function() require("highlight-undo").setup {} end,
  },
  {
    "persistence.nvim",
    lazy = false,
    after = function()
      local persistence = require "persistence"
      persistence.setup()

      -- load the session for the current directory
      vim.keymap.set("n", "<A-s>", persistence.load, { desc = "persistence.nvim: restore the saved session for the current directory" })
      -- select a session to load
      vim.keymap.set("n", "<A-S>", persistence.select, { desc = "persistence.nvim: pick a saved session to restore from the session list" })
      -- load the last session
      vim.keymap.set("n", "<leader>ql", function() persistence.load { last = true } end, { desc = "persistence.nvim: restore the most recently used session" })
      -- stop Persistence => session won't be saved on exit
      vim.keymap.set("n", "<leader>qd", persistence.stop, { desc = "persistence.nvim: stop session tracking so this session is not saved on exit" })
    end,
  },
  {
    "indent-o-matic",
    lazy = true,
    event = "DeferredUIEnter",
    after = function() require("indent-o-matic").setup { standard_widths = { 2, 4 } } end,
  },
  {
    "nvim-ts-autotag",
    lazy = true,
    ft = { "html", "javascriptreact", "typescriptreact" },
    after = function() require("nvim-ts-autotag").setup {} end,
  },

  {
    "blink.pairs",
    lazy = true,
    event = { "InsertEnter", "CmdlineEnter" },
    after = function()
      require("blink.pairs").setup {
        highlights = { enabled = false },
      }
    end,
  },
  {
    "obsidian.nvim",
    lazy = true,
    on_plugin = "fzf-lua",
    after = function()
      require("obsidian").setup {
        workspaces = {
          { name = "notes", path = "~/notes" },
        },
        daily_notes = {
          folder = "daily",
          date_format = "%Y-%m-%d",
        },
        picker = { name = "fzf-lua" },
        ui = { enable = false },
        legacy_commands = false,
      }

      vim.keymap.set("n", "<leader>od", "<Cmd>Obsidian today<CR>", { desc = "obsidian.nvim: open today's daily note in the notes vault" })
      vim.keymap.set("n", "<leader>on", "<Cmd>Obsidian new<CR>", { desc = "obsidian.nvim: create a new note in the notes vault" })
      vim.keymap.set("n", "<leader>os", "<Cmd>Obsidian search<CR>", { desc = "obsidian.nvim: grep for text across all notes in the vault" })
      vim.keymap.set("n", "<leader>oo", "<Cmd>Obsidian quick_switch<CR>", { desc = "obsidian.nvim: quick switch to another note by filename" })
    end,
  },
  {
    "git-conflict.nvim",
    lazy = true,
    event = "DeferredUIEnter",
    after = function()
      require("git-conflict").setup { default_mappings = true, default_commands = true, disable_diagnostics = false }

      vim.api.nvim_set_hl(0, "GitConflictCurrent", { bg = "#1e3a3a" })
      vim.api.nvim_set_hl(0, "GitConflictIncoming", { bg = "#1e3a2a" })
      vim.api.nvim_set_hl(0, "GitConflictAncestor", { bg = "#3a2a3a" })
      vim.api.nvim_set_hl(0, "GitConflictCurrentLabel", { bg = "#2a4a4a", bold = true })
      vim.api.nvim_set_hl(0, "GitConflictIncomingLabel", { bg = "#2a4a3a", bold = true })
      vim.api.nvim_set_hl(0, "GitConflictAncestorLabel", { bg = "#4a3a4a", bold = true })
    end,
  },
  {
    -- ┌─────────┬────────────────────┬───────────────────────────────────┐
    -- │ Keybind │ You actually press │           What it does            │
    -- ├─────────┼────────────────────┼───────────────────────────────────┤
    -- │ \ll     │ Space l l          │ Start/stop continuous compilation │
    -- ├─────────┼────────────────────┼───────────────────────────────────┤
    -- │ \lv     │ Space l v          │ View PDF in Zathura               │
    -- ├─────────┼────────────────────┼───────────────────────────────────┤
    -- │ \le     │ Space l e          │ View compilation errors           │
    -- ├─────────┼────────────────────┼───────────────────────────────────┤
    -- │ \lk     │ Space l k          │ Stop compilation                  │
    -- ├─────────┼────────────────────┼───────────────────────────────────┤
    -- │ \lc     │ Space l c          │ Clean auxiliary files             │
    -- ├─────────┼────────────────────┼───────────────────────────────────┤
    -- │ \lt     │ Space l t          │ Table of contents                 │
    -- └─────────┴────────────────────┴───────────────────────────────────┘
    "vimtex",
    -- Disable under WSL (no native zathura PDF viewer there)
    enabled = not_wsl,
    lazy = false,
    after = function()
      vim.g.vimtex_view_method = "zathura"
      vim.g.vimtex_compiler_method = "latexmk"
    end,
  },
}

vim.cmd.colorscheme "monokai"
vim.api.nvim_set_hl(0, "StatusLine", { link = "Normal" })
vim.api.nvim_set_hl(0, "StatusLineNC", { link = "StatusLine" })
vim.api.nvim_set_hl(0, "debugPC", { bg = "#4C4C19" })

require("vim._core.ui2").enable {}
