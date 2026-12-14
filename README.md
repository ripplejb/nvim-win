# 💤 LazyVim

## Prerequisites

Dear friend,
Before you begin,
Please ensure you have the following prerequisites installed:

- git
- lazygit
- ripgrep
- fd
- fzf
- nodejs [If you don't want node support, remove the plugins]
- golang [If you don't want golang support, remove the plugins]
- unzip

**To set up clipboard, please set up appropriate clipboard tool for your OS:**

- Linux with X11: `xclip` or `xsel`
- Linux with Wayland: `wl-clipboard`
- Windows: `win32yank.exe` (included with LazyVim)
- MacOS: No additional tool needed

Optional, depending on the plugins you keep:

- `copilot` CLI (Avante ACP provider)
- `ollama` (local models; default model `deepseek-coder`)
- `pwsh` (PowerShell 7, used as the shell on Windows)

## Structure

```
init.lua                     # Windows pwsh shell setup, then loads config.lazy
lua/config/
  lazy.lua                   # lazy.nvim bootstrap + LazyVim spec
  options.lua                # system clipboard, autoformat off, root_spec = cwd
  keymaps.lua                # custom keymaps (currently empty)
  autocmds.lua               # disables autoformat for C# (`cs`) buffers
lua/plugins/                 # plugin specs / overrides
```

## Plugins (`lua/plugins`)

| File | Plugin | Notes |
| --- | --- | --- |
| `avante-ai.lua` | yetone/avante.nvim | Uses `copilot --acp` as the `copilot-cli` provider |
| `codecompanion.lua` | olimorris/codecompanion.nvim | Copilot adapter, MCPHub tool integration |
| `copilot-chat.lua` | CopilotChat.nvim | Model `auto`, sticky `@copilot` |
| `mcphub.lua` | ravitemer/mcphub.nvim | MCP hub on port 3000, config at `~/.config/nvim/mcpservers.json` |
| `ollama.lua` | nomnivore/ollama.nvim | `<leader>oo` prompt, `<leader>oG` generate code |
| `lazygit.lua` | kdheepak/lazygit.nvim | `:LazyGit` and related commands |
| `gitlinker.lua` | linrongbin16/gitlinker.nvim | `<leader>gy` yank link, `<leader>gY` open in browser |
| `csharp-lsp.lua` | nvim-lspconfig | Disables `omnisharp` and `csharp_ls` (Roslyn is used instead) |

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Please review the [documentation](https://lazyvim.github.io/installation) to get started.
