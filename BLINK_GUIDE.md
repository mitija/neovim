# blink.cmp - Getting Started

blink.cmp is your autocomplete engine. It shows suggestions as you type.

## Basic Workflow

1. **Start typing** in insert mode - suggestions appear automatically
2. **Tab** to accept the highlighted suggestion
3. **Ctrl+Space** to force-show completions if the menu is hidden

## Navigation

| Key | Action |
|-----|--------|
| `Tab` | Accept suggestion / jump to next snippet placeholder |
| `Ctrl+Space` | Show completion menu |
| `Ctrl+e` | Cancel / hide menu |
| `Ctrl+b` | Scroll documentation up |
| `Ctrl+f` | Scroll documentation down |

## Tips

- **Ghost text**: Faded text shows the full completion preview. Press Tab to accept.
- **Documentation popup**: Appears automatically after hovering on a suggestion for 500ms.
- **Fuzzy matching**: Type partial text - blink matches loosely. `gtd` can match `get_todo_data`.
- **Snippets**: Friendly-snippets are included. Type common prefixes like `if`, `for`, `fn` to see snippet expansions.
- **Buffer source**: Completions also come from words in open buffers, not just LSP.

## Configuration

File: `lua/plugins/blink.lua`

Key options to customize:
- `completion.ghost_text.enabled` - toggle ghost text preview
- `completion.documentation.auto_show` - toggle auto doc popup
- `sources.default` - add/remove completion sources (lsp, path, snippets, buffer)
- `keymap.preset` - change keymap style ("super-tab", "default", "enter")
