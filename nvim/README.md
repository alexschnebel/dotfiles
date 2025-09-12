# Dotfiles Configuration

This repository contains my personal dotfiles configuration, including Neovim and Tmux setups.

## Neovim Key Bindings

### Leader Key
- **Leader**: `Space`

### Window Navigation
| Key Binding | Description |
|-------------|-------------|
| `Ctrl+h` | Move to left window/pane (integrates with Tmux) |
| `Ctrl+j` | Move to lower window/pane (integrates with Tmux) |
| `Ctrl+k` | Move to upper window/pane (integrates with Tmux) |
| `Ctrl+l` | Move to right window/pane (integrates with Tmux) |

### File Operations
| Key Binding | Description |
|-------------|-------------|
| `Ctrl+p` | Open file finder (Telescope) |
| `<leader>fg` | Live grep search across files (Telescope) |
| `<leader><leader>` | Open recently used files (Telescope) |
| `Ctrl+n` | Toggle file explorer (Neo-tree) |

### LSP (Language Server Protocol)
| Key Binding | Description |
|-------------|-------------|
| `K` | Show hover information for symbol under cursor |
| `<leader>gd` | Go to definition |
| `<leader>gr` | Show references |
| `<leader>ca` | Show code actions |
| `<space>rn` | Rename symbol |
| `<leader>gf` | Format code |

### Testing (vim-test)
| Key Binding | Description |
|-------------|-------------|
| `<leader>t` | Run nearest test |
| `<leader>T` | Run all tests in current file |
| `<leader>a` | Run entire test suite |

### Editing & Utilities
| Key Binding | Description |
|-------------|-------------|
| `<leader>y` | Copy selection to system clipboard (visual mode) |
| `<leader>h` | Clear search highlighting |

### Auto-completion (nvim-cmp)
*Active in Insert mode when completion popup is visible:*

| Key Binding | Description |
|-------------|-------------|
| `Ctrl+j` | Next completion item (or show completions) |
| `Ctrl+k` | Previous completion item (or show completions) |
| `Ctrl+Space` | Accept selected completion (or show completions) |
| `Ctrl+@` | Accept selected completion (terminal compatibility) |
| `Ctrl+e` | Hide completion popup |
| `Enter` | Confirm selected completion |
| `Up/Down` | Navigate completion items |
| `Ctrl+]` | Toggle completion documentation |
| `Ctrl+u` | Scroll documentation up |
| `Ctrl+d` | Scroll documentation down |
| `Ctrl+f` | Expand snippet or jump to next snippet position |
| `Ctrl+b` | Jump to previous snippet position |

### Custom Commands
| Command | Description |
|---------|-------------|
| `:JestRunner` | Run tests with Jest (auto-detects project root) |
| `:VitestRunner` | Run tests with Vitest (auto-detects project root) |

## Plugin Overview

### Core Plugins
- **Lazy.nvim**: Plugin manager
- **Mason**: LSP server installer
- **nvim-lspconfig**: LSP configuration
- **nvim-cmp**: Auto-completion engine
- **LuaSnip**: Snippet engine

### Navigation & UI
- **Telescope**: Fuzzy finder for files, grep, and more
- **Neo-tree**: File explorer
- **christoomey/vim-tmux-navigator**: Seamless Vim/Tmux navigation
- **Catppuccin**: Color scheme

### Development Tools
- **none-ls**: Formatting and linting
- **nvim-treesitter**: Syntax highlighting and parsing
- **vim-test**: Test runner integration
- **vimux**: Tmux integration for running commands

### Language Support
- **TypeScript/JavaScript**: `tsserver` via Mason
- **Lua**: `lua_ls` via Mason

## Configuration Structure

```
nvim/
├── init.lua                    # Entry point
├── lua/
│   ├── vim-options.lua        # Basic Vim settings and keymaps
│   ├── plugins.lua            # Plugin loading configuration
│   └── plugins/
│       ├── lsp-config.lua     # LSP setup
│       ├── completions.lua    # Auto-completion setup
│       ├── telescope.lua      # File finder configuration
│       ├── neo-tree.lua       # File explorer setup
│       ├── navigator.lua      # Tmux navigation
│       ├── vim-test.lua       # Test runner setup
│       ├── none-ls.lua        # Formatting/linting
│       ├── treesitter.lua     # Syntax highlighting
│       └── catppuccin.lua     # Color scheme
```

## Setup Instructions

1. Install Neovim (>= 0.9.0)
2. Clone this dotfiles repository
3. Symlink or copy the `nvim` directory to your config location:
   - macOS/Linux: `~/.config/nvim/`
   - Windows: `~/AppData/Local/nvim/`
4. Open Neovim - plugins will auto-install via Lazy.nvim
5. LSP servers will auto-install when opening supported file types

## Notes

- Leader key is set to `Space`
- Auto-completion works with Tab completion and various Ctrl combinations
- Window navigation works seamlessly between Vim splits and Tmux panes
- Test runners support both Jest and Vitest with auto project root detection
- All file operations use Telescope for fuzzy finding
- LSP features are available for TypeScript/JavaScript and Lua out of the box