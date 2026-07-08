# eza time/size listings (CachyOS already defines ls/la/ll/lt).
# lm == old `ls -altr`: newest file at the BOTTOM.
abbr -a lm 'eza -la --sort=modified'        # by mtime, newest at bottom
abbr -a lc 'eza -la --sort=changed'         # by ctime (metadata change)
abbr -a lz 'eza -la --sort=size'            # by size
abbr -a lg 'eza -la --git --sort=modified'  # + git status column
