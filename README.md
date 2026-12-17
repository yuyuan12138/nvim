# Neovim Structure 
nvim/                           # Cross-platform config (symlinked to OS config path)
├── init.lua                    # Entry point: leader key, offline PATH, core imports
├── lsp/                        # Native LSP server configs (Neovim 0.11+ built-in)
│   ├── lua_ls.lua
│   ├── pyright.lua
│   └── clangd.lua
├── lua/
│   ├── config/                 # Core editor behavior (zero plugin dependencies)
│   │   ├── options.lua         # UI, tabs, search, OS-specific shell/clipboard
│   │   ├── keymaps.lua         # Universal <Space> muscle-memory mappings
│   │   ├── autocmds.lua        # LspAttach bindings, yank highlight, cursor restore
│   │   └── pack.lua            # Lightweight lazy-loader wrapping vim.cmd.packadd()
│   └── plugins/                # One tiny config file per plugin (easy to delete)
│       ├── colorscheme.lua
│       ├── telescope.lua
│       └── gitsigns.lua
├── after/
│   └── ftplugin/               # Native per-language indentation & buffer settings
│       ├── c.lua
│       ├── lua.lua
│       └── python.lua
├── plugin/                     # Auto-sourced personal utilities (e.g., floating terminal)
│   └── terminal.lua
├── pack/                       # Native offline plugin storage (Git submodules or vendored)
│   └── plugins/
│       ├── start/              # Loaded automatically at startup
│       │   ├── tokyonight.nvim/
│       │   └── gitsigns.nvim/
│       └── opt/                # Loaded on demand via vim.cmd.packadd()
│           ├── plenary.nvim/
│           └── telescope.nvim/
├── spell/                      # Custom offline dictionary files (en.utf-8.add)
└── snippets/                   # Local language snippets (JSON/Lua)
tools/                          # Offline compiled binaries (LSPs, ripgrep, fd, formatters)
├── linux-x64/
├── macos-arm64/
└── win-x64/
scripts/                        # One-command offline setup scripts
├── install.sh                  # Symlinks nvim/ on Linux & macOS + builds helptags
└── install.ps1                 # Symlinks nvim/ on Windows + builds helptags
