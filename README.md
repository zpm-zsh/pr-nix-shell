# Plugin for ZSH who display the Nix shell indicator

Plugin creates a global variable `pr_nix_shell` that can be displayed in prompts. It is set when `$IN_NIX_SHELL` is set (`nix-shell`, `nix develop`): the symbol and the shell `$name` (or `nix-shell` when there is none). Pure shells are blue, impure ones yellow.

### Example

```sh
PROMPT='$pr_nix_shell ...REST OF PROMPT'
```

## Settings

Read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_NIX_SHELL_SYMBOL` | `` (U+F313, nf-linux-nixos) | Symbol before the shell name |

## Installation

Depends on [zsh-colors](https://github.com/zpm-zsh/colors).

### If you use my [ZPM](https://github.com/zpm-zsh/zpm)

* Add `zpm load zpm-zsh/pr-nix-shell` into your `.zshrc`
