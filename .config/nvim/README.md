# Neovim Configuration

A well-organized, modular Neovim configuration using Lua and vim.pack for plugin management.

## Directory Structure

```
nvim/
├── init.lua              # Main entry point - loads all modules in order
│
├── config/              # Core Vim configuration
│   ├── options.lua      # Vim settings and options
│   ├── autocommands.lua # Autocommands (highlight on yank, treesitter, etc.)
│   ├── theme.lua        # Colorscheme and highlight configuration
│   └── statusline.lua   # Minimal custom statusline
│
├── plugins/            # Plugin management and configuration
│   ├── specs.lua       # Plugin specifications (vim.pack.add)
│   └── setup/          # Individual plugin configurations
│       ├── blink.lua           # Completion engine
│       ├── conform.lua         # Code formatter
│       ├── img_clip.lua        # Image paste utility
│       ├── mason.lua           # Language server manager
│       ├── mini.lua            # Mini.nvim modules (pairs, icons, ai)
│       ├── render_markdown.lua # Markdown rendering
│       ├── snacks.nvim         # Snacks plugin
│       ├── telescope.lua       # Fuzzy finder
│       └── tree.lua            # File explorer
│
├── keymaps/           # Organized keymaps
│   ├── init.lua       # Keymap loader and leader key setup
│   ├── general.lua    # General editing keymaps
│   ├── telescope.lua  # Telescope (fuzzy finder) keymaps
│   ├── explorer.lua   # File explorer keymaps
│   ├── format.lua     # Code formatting keymaps
│   ├── utilities.lua  # Utility keymaps (undotree, copilot, etc.)
│   ├── images.lua     # Image paste keymaps
│   ├── lsp.lua        # LSP keymaps
│   ├── rex.lua        # Rex pane navigation
│   └── rex_worker.lua # Rex worker script
│
└── lsp/              # LSP (Language Server Protocol) configuration
    ├── init.lua      # LSP loader
    ├── setup.lua     # LSP handlers, diagnostics config, autocommands
    └── servers.lua   # Individual LSP server configurations
```

## Key Features

### Core Configuration (`config/`)
- **options.lua**: All Vim settings in one place for easy modification
- **autocommands.lua**: Text yank highlight, treesitter setup, markdown shortcuts
- **theme.lua**: Tokyonight theme with custom highlights for UI consistency
- **statusline.lua**: Minimal custom statusline showing mode, file, diagnostics, position

### Plugin Management (`plugins/`)
- Uses **vim.pack.add()** for native plugin management (no external package manager)
- Each plugin's configuration is in its own file for easy navigation
- Quick setup/modification of individual plugins

### Keymaps (`keymaps/`)
- **Organized by function**: general editing, telescope, explorer, LSP, utilities
- **Easy to find and modify**: each category in separate file
- **Rex pane navigation**: seamless switching between Neovim windows and Rex panes
- **Leader key**: Space (`<leader> = " "`)

### LSP Configuration (`lsp/`)
- **Multiple servers**: Python (pyright), Rust (rust-analyzer), Lua (lua_ls), YAML (yamlls), JSON (jsonls), Zig (zls)
- **Special rust-analyzer handling**: Smart macro error filtering with delay
- **Features**: Inlay hints, signature help, code actions, diagnostics
- **Keymaps**: Go-to definition, rename, format, etc.

## Customization Guide

### Add a New Option
1. Open `config/options.lua`
2. Add your setting with comments explaining what it does
3. Example: `vim.opt.number = true  -- Show line numbers`

### Add a New Plugin
1. Add plugin URL to `plugins/specs.lua` in the `vim.pack.add()` call
2. Create configuration file `plugins/setup/yourplugin.lua`
3. Add require statement to `init.lua`

### Add a New Keymap
1. Find the most relevant keymap file or create a new one:
   - Editing: `keymaps/general.lua`
   - Search/Navigation: `keymaps/telescope.lua`
   - File Explorer: `keymaps/explorer.lua`
   - Code: `keymaps/format.lua`, `keymaps/lsp.lua`
   - Utilities: `keymaps/utilities.lua`
2. Add keymap with descriptive comment

### Configure LSP Servers
1. Open `lsp/servers.lua`
2. Find your server in the `servers` table
3. Modify settings or add a new server
4. Settings vary by server - check documentation

### Change Theme
1. Open `config/theme.lua`
2. Modify the colorscheme line: `vim.cmd.colorscheme("tokyonight-night")`
3. Adjust colors as needed in highlight sections

## Plugin List

- **snacks.nvim** - Image rendering in documents
- **img-clip.nvim** - Paste images from clipboard
- **mini.pairs** - Auto-closing brackets
- **render-markdown.nvim** - Markdown rendering
- **mini.icons** - Icons for file types
- **mini.nvim** - Text objects, surround, etc.
- **conform.nvim** - Code formatter
- **blink.cmp** - Completion engine
- **nvim-tree.lua** - File explorer
- **nvim-web-devicons** - File type icons
- **plenary.nvim** - Lua utilities (dependency)
- **telescope.nvim** - Fuzzy finder
- **tokyonight.nvim** - Theme
- **friendly-snippets** - Snippet library
- **nvim-treesitter** - Syntax highlighting
- **nvim-treesitter-textobjects** - Text objects from treesitter
- **nvim-lspconfig** - LSP configurations
- **mason.nvim** - Language server manager
- **vim-fugitive** - Git integration

## Tips

### Performance
- Load LSP servers on-demand: They load automatically when you open relevant file types
- Use `:PackAdd` to lazily add plugins
- Monitor with `:LspInfo` for active LSP servers

### Debugging
- Check LSP logs: `:lua vim.lsp.set_log_level(1)` then check `~/.local/share/nvim/lsp.log`
- Reload config: `:luafile %` or `:restart`
- Check options: `:set` to see current values

### Common Commands
- `:PackAdd user/repo` - Add plugin
- `:PackDel plugin` - Remove plugin  
- `:PackUpdate` - Update all plugins
- `:PackUpdate plugin_name` - Update specific plugin
- `<leader>f` - Find files
- `<leader>s` - Live grep
- `<leader>b` - Buffers
- `-` or `<leader>e` - Toggle file explorer

## Notes

- Configuration uses Neovim Lua API (requires Neovim 0.9+)
- All settings are well-commented for easy understanding and modification
- Structure is organized by function rather than by settings type
- Each file is self-contained and can be modified independently
