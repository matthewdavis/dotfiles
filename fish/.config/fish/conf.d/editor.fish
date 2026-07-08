# Make Neovim the default editor everywhere.
set -gx EDITOR nvim
set -gx VISUAL nvim

# (MANPAGER is left to CachyOS's default, which colorizes man pages with bat.)

# Route muscle-memory `vim`/`vi` to nvim, but only as a command (not inside args).
# These EXPAND as you type, so you see the switch happen and stay aware real vim exists.
abbr -a --position command vim nvim
abbr -a --position command vi nvim
