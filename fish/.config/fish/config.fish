source /usr/share/cachyos-fish-config/cachyos-config.fish

# CachyOS aliases use bare --icons, which eats the next argument as its value
# (e.g. `ls *.csv` fails). Redefine with --icons=auto.
alias ls='eza -al --color=always --group-directories-first --icons=auto'
alias la='eza -a --color=always --group-directories-first --icons=auto'
alias ll='eza -l --color=always --group-directories-first --icons=auto'
alias lt='eza -aT --color=always --group-directories-first --icons=auto'

# overwrite greeting: fastfetch with rotating Spider-Man themes
# (~/.local/bin/spidey; use `spidey -r` for random or `spidey -m` for mix-and-match)
function fish_greeting
    spidey
end
