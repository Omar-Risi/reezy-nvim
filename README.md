# Reezy Vim

Neovim, but reezy. 😎 A hand-packed config with just enough plugins to feel like an IDE and
not enough to need its own therapist. Smart completion, a proper file explorer, fuzzy
everything, Git one keystroke away, and a homemade dark theme.

*Still updating it from time to time, because no Neovim config is ever finished.*

## Installation

Back up your current config first, if you have one:

```sh
mv ~/.config/nvim ~/.config/nvim.bak
```

Then clone and launch. Plugins install themselves on first start:

```sh
git clone https://github.com/Omar-Risi/reezy-nvim.git ~/.config/nvim && nvim
```

You'll want a recent Neovim (I run 0.13), `git`, Node.js, the `tree-sitter` CLI, a C compiler, `fzf`, `ripgrep`,
`lazygit`, and a [Nerd Font](https://www.nerdfonts.com/) for the icons.
