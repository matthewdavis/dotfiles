-- ~/.config/nvim/init.lua
-- Minimal, Treesitter-focused Neovim config. No LSP, no frills.
-- nvim-treesitter gives accurate syntax highlighting, folding, and structure.

-- Leader key (set before plugins load). Space is the common pick.
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- ---------- Sensible base options ----------
local opt = vim.opt
opt.number = true             -- line numbers
opt.mouse = 'a'               -- mouse: click, scroll, select
opt.ignorecase = true         -- case-insensitive search...
opt.smartcase = true          -- ...unless you type a capital letter
opt.termguicolors = true      -- 24-bit color (Treesitter themes need this)
opt.clipboard = 'unnamedplus' -- y/p use the system clipboard
opt.undofile = true           -- undo survives closing the file
opt.scrolloff = 5             -- keep 5 lines of context around the cursor
opt.wrap = true
opt.linebreak = true          -- wrap at word boundaries, not mid-word

-- Treesitter-based folding, but DON'T fold on open (beginners hate that).
-- Use  za  to toggle a fold,  zR  to open all,  zM  to close all.
opt.foldmethod = 'expr'
opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
opt.foldenable = false

-- Press Esc to clear search highlighting.
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- ---------- Bootstrap lazy.nvim (the plugin manager) ----------
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    'git', 'clone', '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable', lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- ---------- Plugins ----------
require('lazy').setup({
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',          -- REQUIRED on Neovim 0.12+ (master only supports 0.10/0.11)
    lazy = false,
    build = ':TSUpdate',
    config = function()
      -- Install the parsers we want. Async — first run needs a network connection;
      -- watch for the progress messages, then reopen the file.
      require('nvim-treesitter').install({
        'bash', 'fish', 'lua', 'markdown', 'markdown_inline',
        'json', 'yaml', 'toml', 'diff', 'git_config', 'vim', 'vimdoc',
      })

      -- The 'main' branch has no highlight/indent "modules". Instead, turn on
      -- Neovim's native Treesitter highlighting for any buffer whose parser exists.
      vim.api.nvim_create_autocmd('FileType', {
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
  {
    'sakakibara/tablature.nvim',
    ft = { 'markdown', 'org', 'rst', 'asciidoc' },
    opts = {},  -- turns on Tab / Shift-Tab inside tables
  },
    {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = { 'markdown' },
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    opts = { render_modes = { 'n', 'c', 't' } },
  },
})
