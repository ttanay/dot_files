" Redirect shada/state to ~/.local/share (writable) if ~/.local/state is not
" NOTE: permanent fix is: sudo chown -R $(whoami) ~/.local/state/
if !isdirectory(expand('~/.local/state/nvim'))
  set shadafile=~/.local/share/nvim/shada/main.shada
endif

" ============================================================
" Plugin Manager: vim-plug
" Install: https://github.com/junegunn/vim-plug
" Run :PlugInstall after opening Neovim for the first time
" ============================================================
call plug#begin(stdpath('data') . '/plugged')

    Plug 'preservim/nerdtree'                   " File Explorer on the left
    Plug 'PhilRunninger/nerdtree-visual-selection'
    Plug 'tiagofumo/vim-nerdtree-syntax-highlight'
    Plug 'ryanoasis/vim-devicons'               " Icons

    Plug 'vim-airline/vim-airline'              " Status bar at the bottom

    Plug 'chaoren/vim-wordmotion'               " Skip all types of words
    Plug 'tpope/vim-commentary'                 " Comment selection using 'gc'
    Plug 'jiangmiao/auto-pairs'                 " Add brackets in pairs
    Plug 'tpope/vim-surround'                   " Change surrounding pairs
    Plug 'gcmt/wildfire.vim'                    " Select nearest group
    Plug 'ntpeters/vim-better-whitespace'

    Plug 'joshdick/onedark.vim'                 " One Dark Pro colors
    Plug 'morhetz/gruvbox'                      " Gruvbox theme
    Plug 'NLKNguyen/papercolor-theme'           " High-contrast theme
    Plug 'miikanissi/modus-themes.nvim'         " WCAG AAA high-contrast theme

    Plug 'sheerun/vim-polyglot'                 " Language Pack

    " LSP & completion (replaces YouCompleteMe + jedi-vim)
    Plug 'neovim/nvim-lspconfig'                " Default server configs for vim.lsp.config
    Plug 'hrsh7th/nvim-cmp'
    Plug 'hrsh7th/cmp-nvim-lsp'
    Plug 'hrsh7th/cmp-buffer'
    Plug 'hrsh7th/cmp-path'
    Plug 'L3MON4D3/LuaSnip'
    Plug 'saadparwaiz1/cmp_luasnip'

    Plug 'fatih/vim-go'                         " Golang
    Plug 'rhysd/vim-clang-format'               " Clang format

    Plug 'tpope/vim-fugitive'                   " Git plugin
    Plug 'lewis6991/gitsigns.nvim'              " Git markers in the side (replaces vim-gitgutter)

    " Telescope (replaces ctrlp)
    Plug 'nvim-lua/plenary.nvim'
    Plug 'nvim-telescope/telescope.nvim'

    Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
    Plug 'nvim-treesitter/nvim-treesitter-context' " Sticky function header (replaces context.vim)

    Plug 'lukas-reineke/indent-blankline.nvim'  " Indent line markers (replaces indentLine)

    Plug 'editorconfig/editorconfig-vim'        " EditorConfig support

    Plug 'MeanderingProgrammer/render-markdown.nvim' " Render markdown in the buffer

    Plug 'psf/black', { 'branch': 'stable' }

    Plug 'Julian/lean.nvim' "Lean

    Plug '3rd/image.nvim' "Image rendering support

    Plug 'ray-x/lsp_signature.nvim' "Preview function signatures

call plug#end()

filetype plugin indent on

" ============================================================
" General Settings
" ============================================================

set foldmethod=indent
set linebreak

syntax on
set mouse=a

set encoding=utf-8
set fileencodings=utf-8

set autoindent
set background=dark
set expandtab
set smarttab
set wildignore=*.pyc
set ignorecase
set smartcase
set hlsearch
set incsearch
set shiftround
set history=1000
set undolevels=1000
set noswapfile
set nobackup
set number relativenumber
set nu rnu
set linespace=3
set backspace=indent,eol,start

" Auto-reload files changed outside Neovim (unmodified buffers only)
set autoread
autocmd FocusGained,BufEnter,CursorHold,CursorHoldI * if mode() !~ '\v(c|r.?|!|t)' && getcmdwintype() == '' | checktime | endif
autocmd FileChangedShellPost * echohl WarningMsg | echo "File changed on disk. Buffer reloaded." | echohl None

" True color support (Neovim)
set termguicolors

set colorcolumn=80
highlight ColorColumn ctermbg=lightcyan

try
  colorscheme PaperColor
catch /E185/
  " Plugin not installed yet — run :PlugInstall
endtry
"colorscheme onedark

" Switch to the light theme. Change g:light_theme to use a different one.
let g:light_theme = 'modus_operandi'

function! SetLightTheme()
  set background=light
  execute 'colorscheme' g:light_theme
endfunction

nnoremap <silent> <Leader>tl :call SetLightTheme()<CR>

" ============================================================
" NERDTree
" ============================================================

let g:NERDTreeMapChangeRoot = "`"
let g:NERDTreeShowHidden = 1
let NERDTreeMinimalUI = 1
let NERDTreeDirArrows = 0
let NERDTreeQuitOnOpen = 1
let NERDTreeIgnore = ['\.pyc$', '\~$']
let NERDTreeShowLineNumbers = 1
let NERDTreeWinSize = 25

nmap <Leader>] :NERDTreeToggle<CR>
nnoremap <Space>c :NERDTreeCWD<CR>

function! NERDTreeQuit()
  redir => buffersoutput
  silent buffers
  redir END
  let pattern = '^\s*\(\d\+\)\(.....\) "\(.*\)"\s\+line \(\d\+\)$'
  let windowfound = 0
  for bline in split(buffersoutput, "\n")
    let m = matchlist(bline, pattern)
    if (len(m) > 0)
      if (m[2] =~ '..a..')
        let windowfound = 1
      endif
    endif
  endfor
  if (!windowfound)
    quitall
  endif
endfunction
autocmd WinEnter * call NERDTreeQuit()

" ============================================================
" vim-devicons
" ============================================================

let g:webdevicons_enable_nerdtree = 1
let g:webdevicons_enable_airline_tabline = 1

" ============================================================
" Airline
" ============================================================

let g:airline#extensions#tabline#enabled = 1
let g:airline_powerline_fonts = 1

" ============================================================
" Clipboard
" ============================================================

vmap <Leader>y "+y
vmap <Leader>d "+d
nmap <Leader>p "+p
nmap <Leader>P "+P
vmap <Leader>p "+p
vmap <Leader>P "+P

" ============================================================
" Window navigation
" ============================================================

nmap <silent> <c-k> :wincmd k<CR>
nmap <silent> <c-j> :wincmd j<CR>
nmap <silent> <c-h> :wincmd h<CR>
nmap <silent> <c-l> :wincmd l<CR>

" New Tab
nmap <Leader>n :tabnew<CR>

" ============================================================
" Telescope (replaces ctrlp)
" ============================================================

nnoremap <C-p> <cmd>Telescope find_files<CR>
nnoremap <Leader>fg <cmd>Telescope live_grep<CR>
nnoremap <Leader>fb <cmd>Telescope buffers<CR>

" ============================================================
" Trailing whitespace
" ============================================================

fun! StripTrailingWhitespace()
    if &ft =~ 'markdown'
        return
    endif
    %s/\s\+$//e
endfun

autocmd BufWritePre * call StripTrailingWhitespace()

" ============================================================
" Clang Format
" ============================================================

let g:clang_format#detect_style_file = 1
let g:clang_format_on_save = 1

function! FormatBuffer()
  if g:clang_format_on_save == 1 && &modified && !empty(findfile('.clang-format', expand('%:p:h') . ';'))
    let cursor_pos = getpos('.')
    :%!clang-format-18
    call setpos('.', cursor_pos)
  endif
endfunction

autocmd BufWritePre *.h,*.hpp,*.c,*.cpp,*.vert,*.frag :call FormatBuffer()

" ============================================================
" Python: format with Black on save (psf/black plugin)
" Opt-in per project: only runs if the project's pyproject.toml has [tool.black].
" The project root is found the same way Black does it: walk up from the file
" and stop at the first directory containing .git or pyproject.toml, so the
" search never leaves the repo.
" ============================================================

" Returns the project's pyproject.toml path, or '' if there is none.
function! FindPyproject()
  let l:dir = expand('%:p:h')
  while 1
    let l:pyproject = l:dir . '/pyproject.toml'
    if filereadable(l:pyproject)
      return l:pyproject
    endif
    if isdirectory(l:dir . '/.git') || filereadable(l:dir . '/.git')
      return ''
    endif
    let l:parent = fnamemodify(l:dir, ':h')
    if l:parent ==# l:dir
      return ''
    endif
    let l:dir = l:parent
  endwhile
endfunction

" Returns Black's line length for this project: the line-length under
" [tool.black], 88 (Black's default) if the section has none, or 0 if the
" project doesn't use Black.
function! BlackLineLength()
  let l:pyproject = FindPyproject()
  if empty(l:pyproject)
    return 0
  endif
  let l:in_black = 0
  let l:found = 0
  for l:line in readfile(l:pyproject)
    if l:line =~# '^\s*\['
      let l:in_black = l:line =~# '^\s*\[tool\.black\]'
      let l:found = l:found || l:in_black
    elseif l:in_black
      let l:m = matchlist(l:line, '^\s*line[-_]length\s*=\s*\(\d\+\)')
      if !empty(l:m)
        return str2nr(l:m[1])
      endif
    endif
  endfor
  return l:found ? 88 : 0
endfunction

function! BlackOnSave()
  if BlackLineLength() > 0
    Black
  endif
endfunction

" Put the ruler at Black's line length; otherwise keep the global default.
function! SetBlackColorColumn()
  let l:len = BlackLineLength()
  if l:len > 0
    let &l:colorcolumn = l:len
  endif
endfunction

augroup black_on_save
  autocmd!
  autocmd BufWritePre *.py call BlackOnSave()
  autocmd FileType python call SetBlackColorColumn()
augroup END

" ============================================================
" Go
" ============================================================

let g:go_highlight_types = 1
let g:go_highlight_fields = 1
let g:go_highlight_functions = 1
let g:go_highlight_function_calls = 1
let g:go_highlight_operators = 1
let g:go_highlight_extra_types = 1

" ============================================================
" LSP + Completion (Lua config)
" ============================================================

lua << EOF
-- Guard: only run if plugins are installed
local ok_cmp, cmp = pcall(require, 'cmp')
local ok_snip, luasnip = pcall(require, 'luasnip')
if not (ok_cmp and ok_snip) then
  vim.notify('Run :PlugInstall to install plugins', vim.log.levels.WARN)
  return
end

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<CR>']      = cmp.mapping.confirm({ select = false }),
    ['<Tab>']     = cmp.mapping(function(fallback)
      if cmp.visible() then cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then luasnip.expand_or_jump()
      else fallback() end
    end, { 'i', 's' }),
    ['<S-Tab>']   = cmp.mapping(function(fallback)
      if cmp.visible() then cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then luasnip.jump(-1)
      else fallback() end
    end, { 'i', 's' }),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
    { name = 'path' },
  }),
})

-- LSP servers (native vim.lsp.config API, Neovim 0.11+)
local ok_caps, cmp_lsp = pcall(require, 'cmp_nvim_lsp')
local capabilities = ok_caps and cmp_lsp.default_capabilities() or vim.lsp.protocol.make_client_capabilities()

vim.lsp.config('clangd', { capabilities = capabilities })
vim.lsp.config('pyright', {  -- install: npm i -g pyright
  capabilities = capabilities,
})
vim.lsp.config('gopls', {   -- install: go install golang.org/x/tools/gopls@latest
  capabilities = capabilities,
})

vim.lsp.enable({ 'clangd', 'pyright', 'gopls' })

-- LSP keybindings (replaces YouCompleteMe mappings)
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    -- nowait: fire immediately instead of waiting for Neovim's default grr/grn/gra/... mappings
    local opts = { buffer = ev.buf, nowait = true }
    vim.keymap.set('n', 'gt', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', 'gI', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', 'gh', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', '<Leader>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', '<Leader>ca', vim.lsp.buf.code_action, opts)
  end,
})

-- lsp_signature: show function signature while typing arguments
local ok_sig, lsp_signature = pcall(require, 'lsp_signature')
if ok_sig then
  lsp_signature.setup({
    bind = true,
    handler_opts = { border = 'rounded' },
  })
end

-- gitsigns
local ok_gs, gitsigns = pcall(require, 'gitsigns')
if ok_gs then gitsigns.setup() end

-- treesitter (main branch API; parser install needs: npm i -g tree-sitter-cli)
local ts_langs = { 'c', 'cpp', 'go', 'python', 'lua', 'vim', 'markdown' }
local ok_ts, ts = pcall(require, 'nvim-treesitter')
if ok_ts then
  ts.install(vim.list_extend({ 'markdown_inline' }, ts_langs))
  vim.api.nvim_create_autocmd('FileType', {
    pattern = ts_langs,
    callback = function()
      pcall(vim.treesitter.start)
      -- treesitter highlighting turns off regex syntax, which polyglot's
      -- python indent relies on; use treesitter's indent instead
      vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
  })
end

-- treesitter-context
local ok_ctx, tsctx = pcall(require, 'treesitter-context')
if ok_ctx then tsctx.setup({ enable = true }) end

-- indent-blankline
local ok_ibl, ibl = pcall(require, 'ibl')
if ok_ibl then ibl.setup() end

-- lean
-- vim-polyglot disables Neovim's built-in filetype detection and doesn't know Lean
vim.api.nvim_create_autocmd({ 'BufRead', 'BufNewFile' }, {
  pattern = '*.lean',
  command = 'setfiletype lean',
})

vim.g.lean_config = {
  mappings = true,
  infoview = {
    autoopen = true,
  },
}

--image.nvim
require("image").setup({
  backend = "kitty", -- or "ueberzug" or "sixel"
  processor = "magick_cli", -- or "magick_rock"
  integrations = {
    markdown = {
      enabled = true,
      clear_in_insert_mode = false,
      download_remote_images = true,
      only_render_image_at_cursor = false,
      only_render_image_at_cursor_mode = "popup", -- or "inline"
      floating_windows = false, -- if true, images will be rendered in floating markdown windows
      filetypes = { "markdown", "vimwiki" }, -- markdown extensions (ie. quarto) can go here
    },
    asciidoc = {
      enabled = true,
      clear_in_insert_mode = false,
      download_remote_images = true,
      only_render_image_at_cursor = false,
      only_render_image_at_cursor_mode = "popup",
      floating_windows = false,
      filetypes = { "asciidoc", "adoc" },
    },
    neorg = {
      enabled = true,
      filetypes = { "norg" },
    },
    rst = {
      enabled = true,
    },
    typst = {
      enabled = true,
      filetypes = { "typst" },
    },
    html = {
      enabled = false,
    },
    css = {
      enabled = false,
    },
  },
  max_width = nil,
  max_height = nil,
  max_width_window_percentage = nil,
  max_height_window_percentage = 50,
  scale_factor = 1.0,
  kitty_direct_chunk_size = 4096, -- chunk size for direct Kitty graphics protocol transmission
  window_overlap_clear_enabled = false, -- toggles images when windows are overlapped
  window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "snacks_notif", "scrollview", "scrollview_sign" },
  editor_only_render_when_focused = false, -- auto show/hide images when the editor gains/looses focus
  tmux_show_only_in_active_window = false, -- auto show/hide images in the correct Tmux window (needs visual-activity off)
  hijack_file_patterns = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.avif" }, -- render image files as images when opened
})
EOF
