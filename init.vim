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
" Markdown is handled by treesitter + render-markdown; skip polyglot's
" vim-markdown. Must be set before polyglot loads.
let g:polyglot_disabled = ['markdown']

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

    Plug 'Isrothy/neominimap.nvim'              " VSCode-like minimap on the right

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
" Python: format on save
" Opt-in per project, based on the project's config:
"   - ruff.toml / .ruff.toml, or a [tool.ruff*] section in pyproject.toml:
"     organize imports + format through the Ruff language server
"   - [tool.black] in pyproject.toml: format with Black (psf/black plugin)
" The project root is the first directory (walking up from the file) that has
" pyproject.toml, ruff.toml or .ruff.toml; the search stops at the repo root.
" ============================================================

" Returns the project root directory, or '' if there is none.
function! FindPyRoot()
  let l:dir = expand('%:p:h')
  while 1
    for l:f in ['pyproject.toml', 'ruff.toml', '.ruff.toml']
      if filereadable(l:dir . '/' . l:f)
        return l:dir
      endif
    endfor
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

" Returns the line-length set in [section] of a TOML file ('' = top level).
" If the section (or a subsection like [section.lint]) exists without a
" line-length, returns a:default; if it doesn't exist at all, returns 0.
function! s:TomlLineLength(file, section, default)
  let l:pat = '^\s*\[' . escape(a:section, '.')
  let l:in = empty(a:section)
  let l:found = l:in
  for l:line in readfile(a:file)
    if l:line =~# '^\s*\['
      let l:in = !empty(a:section) && l:line =~# l:pat . '\]'
      let l:found = l:found || (!empty(a:section) && l:line =~# l:pat . '[\].]')
    elseif l:in
      let l:m = matchlist(l:line, '^\s*line[-_]length\s*=\s*\(\d\+\)')
      if !empty(l:m)
        return str2nr(l:m[1])
      endif
    endif
  endfor
  return l:found ? a:default : 0
endfunction

" Returns [formatter, line_length] for the current file's project:
" ['ruff', n], ['black', n], or ['', 0] if the project uses neither.
function! PyFormatter()
  let l:root = FindPyRoot()
  if empty(l:root)
    return ['', 0]
  endif
  for l:f in ['ruff.toml', '.ruff.toml']
    if filereadable(l:root . '/' . l:f)
      return ['ruff', s:TomlLineLength(l:root . '/' . l:f, '', 88)]
    endif
  endfor
  let l:pyproject = l:root . '/pyproject.toml'
  if filereadable(l:pyproject)
    for l:tool in ['ruff', 'black']
      let l:len = s:TomlLineLength(l:pyproject, 'tool.' . l:tool, 88)
      if l:len > 0
        return [l:tool, l:len]
      endif
    endfor
  endif
  return ['', 0]
endfunction

function! PyFormatOnSave()
  " Projects with flake8-guard-empty-line in their .venv: insert empty lines
  " after guard clauses first, then run ruff (same order as `make format`).
  let l:root = FindPyRoot()
  if !empty(l:root) && executable(l:root . '/.venv/bin/guard-empty-line')
    call luaeval('GuardEmptyLine(0, _A)', l:root . '/.venv/bin/guard-empty-line')
  endif
  let l:fmt = PyFormatter()[0]
  if l:fmt ==# 'ruff'
    lua if RuffFormat then RuffFormat(0) end
  elseif l:fmt ==# 'black'
    Black
  endif
endfunction

" Put the ruler at the formatter's line length; otherwise keep the global default.
function! SetPyColorColumn()
  let l:len = PyFormatter()[1]
  if l:len > 0
    let &l:colorcolumn = l:len
  endif
endfunction

augroup py_format_on_save
  autocmd!
  autocmd BufWritePre *.py call PyFormatOnSave()
  autocmd FileType python call SetPyColorColumn()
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

-- Ruff (lint, import sorting, formatting) via `ruff server`. Prefers the
-- project's .venv/bin/ruff so the version matches the project's lockfile, and
-- falls back to ruff on PATH. Doesn't start if neither exists.
local function ruff_bin(root)
  local venv_ruff = root .. '/.venv/bin/ruff'
  if vim.fn.executable(venv_ruff) == 1 then return venv_ruff end
  if vim.fn.executable('ruff') == 1 then return 'ruff' end
end

vim.lsp.config('ruff', {
  capabilities = capabilities,
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, { 'pyproject.toml', 'ruff.toml', '.ruff.toml', '.git' })
    if root and ruff_bin(root) then on_dir(root) end
  end,
  cmd = function(dispatchers, config)
    return vim.lsp.rpc.start({ ruff_bin(config.root_dir), 'server' }, dispatchers, { cwd = config.root_dir })
  end,
})

-- Organize imports, then format, with the Ruff server. Synchronous so it can
-- run from BufWritePre (called by PyFormatOnSave in the vimscript above).
function _G.RuffFormat(bufnr)
  if bufnr == nil or bufnr == 0 then bufnr = vim.api.nvim_get_current_buf() end
  local client = vim.lsp.get_clients({ bufnr = bufnr, name = 'ruff' })[1]
  if not client then return end
  local res = client:request_sync('textDocument/codeAction', {
    textDocument = vim.lsp.util.make_text_document_params(bufnr),
    range = {
      start = { line = 0, character = 0 },
      ['end'] = { line = vim.api.nvim_buf_line_count(bufnr), character = 0 },
    },
    context = { only = { 'source.organizeImports.ruff' }, diagnostics = {} },
  }, 2000, bufnr)
  for _, action in ipairs(res and res.result or {}) do
    if not action.edit and action.data then  -- edit is resolved lazily
      local resolved = client:request_sync('codeAction/resolve', action, 2000, bufnr)
      action = resolved and resolved.result or action
    end
    if action.edit then
      vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
    end
  end
  vim.lsp.buf.format({ bufnr = bufnr, name = 'ruff', async = false, timeout_ms = 2000 })
end

-- Run guard-empty-line (flake8-guard-empty-line's fixer) on a buffer. The
-- fixer only rewrites files, so run it on a temp copy and apply just the
-- changed hunks back to the buffer (keeps cursor, marks and undo intact).
-- Exit codes: 0 = no change, 1 = changed, 2 = couldn't parse (e.g. a syntax
-- error mid-edit) -- in that case leave the buffer alone.
function _G.GuardEmptyLine(bufnr, bin)
  if bufnr == nil or bufnr == 0 then bufnr = vim.api.nvim_get_current_buf() end
  local old = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  local tmp = vim.fn.tempname() .. '.py'
  vim.fn.writefile(old, tmp)
  local res = vim.system({ bin, tmp }, { text = true }):wait(5000)
  local new = res.code == 1 and vim.fn.readfile(tmp) or nil
  vim.fn.delete(tmp)
  if not new then
    if res.code ~= 0 then
      vim.notify('guard-empty-line: ' .. vim.trim(res.stderr or ''), vim.log.levels.WARN)
    end
    return
  end
  local a, b = table.concat(old, '\n') .. '\n', table.concat(new, '\n') .. '\n'
  local hunks = vim.diff(a, b, { result_type = 'indices' })
  for i = #hunks, 1, -1 do  -- bottom-up so earlier line numbers stay valid
    local sa, ca, sb, cb = unpack(hunks[i])
    local lines = vim.list_slice(new, sb, sb + cb - 1)
    local first = ca == 0 and sa or sa - 1  -- ca == 0: pure insertion after line sa
    vim.api.nvim_buf_set_lines(bufnr, first, first + ca, false, lines)
  end
end

vim.lsp.enable({ 'clangd', 'pyright', 'ruff', 'gopls' })

-- LSP keybindings (replaces YouCompleteMe mappings)
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    -- nowait: fire immediately instead of waiting for Neovim's default grr/grn/gra/... mappings
    local opts = { buffer = ev.buf, nowait = true }
    -- Ruff and pyright both attach to Python files; let pyright own hover
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client.name == 'ruff' then
      client.server_capabilities.hoverProvider = false
    end
    vim.keymap.set('n', 'gt', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', 'gI', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', 'gh', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', '<Leader>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', '<Leader>ca', vim.lsp.buf.code_action, opts)
  end,
})

vim.opt.cursorline = true  -- highlight the line the cursor is on

-- ------------------------------------------------------------
-- YouCompleteMe-style diagnostics
--   * '>>' signs in the gutter on a red (error) / yellow (warning) background
--   * squiggly underline under the offending code
--   * the message for the diagnostic under the cursor is echoed in the
--     command line as you move (like g:ycm_echo_current_diagnostic)
--   * <Leader>d opens the full message in a popup (:YcmShowDetailedDiagnostic)
-- ------------------------------------------------------------
vim.opt.signcolumn = 'yes'  -- keep the gutter open so text doesn't shift

local sev = vim.diagnostic.severity
vim.diagnostic.config({
  virtual_text = false,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  signs = {
    text = { [sev.ERROR] = '>>', [sev.WARN] = '>>', [sev.INFO] = '>', [sev.HINT] = '>' },
  },
  float = { border = 'rounded', source = 'if_many', header = '', scope = 'cursor' },
})

-- YCM colours: YcmErrorSign -> Error, YcmWarningSign -> Todo,
-- YcmErrorSection -> SpellBad, YcmWarningSection -> SpellCap.
-- Re-applied on every colorscheme change (e.g. <Leader>tl).
local function ycm_highlights()
  local hl = function(name, link) vim.api.nvim_set_hl(0, name, { link = link }) end
  hl('DiagnosticSignError', 'Error')
  hl('DiagnosticSignWarn', 'Todo')
  hl('DiagnosticUnderlineError', 'SpellBad')
  hl('DiagnosticUnderlineWarn', 'SpellCap')
end
ycm_highlights()
vim.api.nvim_create_autocmd('ColorScheme', { callback = ycm_highlights })

-- Echo the diagnostic under the cursor (or the most severe one on the line).
local last_echo = ''
local function echo_diagnostic()
  if vim.fn.mode() ~= 'n' then return end
  local lnum, col = unpack(vim.api.nvim_win_get_cursor(0))
  local diags = vim.diagnostic.get(0, { lnum = lnum - 1 })
  local msg = ''
  if #diags > 0 then
    table.sort(diags, function(a, b) return a.severity < b.severity end)
    local pick = diags[1]
    for _, d in ipairs(diags) do
      if col >= d.col and col < math.max(d.end_col or d.col, d.col + 1) then pick = d break end
    end
    msg = pick.message:gsub('%s*\n%s*', ' ')
    if pick.source then msg = string.format('%s [%s]', msg, pick.source) end
    -- truncate so the echo never triggers a "Press ENTER" prompt
    local width = vim.v.echospace - 1
    if vim.fn.strdisplaywidth(msg) > width then
      msg = vim.fn.strcharpart(msg, 0, width - 3) .. '...'
    end
  end
  if msg == last_echo then return end
  last_echo = msg
  local group = (#diags > 0 and diags[1].severity == sev.ERROR) and 'ErrorMsg' or 'WarningMsg'
  vim.api.nvim_echo({ { msg, msg ~= '' and group or 'Normal' } }, false, {})
end

local diag_group = vim.api.nvim_create_augroup('ycm_style_diagnostics', { clear = true })
vim.api.nvim_create_autocmd({ 'CursorMoved', 'DiagnosticChanged', 'BufEnter' }, {
  group = diag_group,
  callback = echo_diagnostic,
})
vim.api.nvim_create_autocmd('InsertEnter', {
  group = diag_group,
  callback = function() last_echo = '' end,
})

vim.keymap.set('n', '<Leader>d', function()
  vim.diagnostic.open_float({ scope = 'line' })
end, { desc = 'Show detailed diagnostic (YCM style)' })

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
  -- Extra parsers, installed but not started by the FileType autocmd below:
  -- markdown_inline/html/latex/yaml are used by render-markdown (inline
  -- formatting, HTML comments, math, frontmatter); the rest highlight fenced
  -- code blocks in markdown via injection.
  ts.install(vim.list_extend({
    'markdown_inline', 'html', 'latex', 'yaml',
    'bash', 'json', 'toml', 'javascript', 'typescript', 'diff', 'regex',
  }, ts_langs))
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
-- markdown excluded: guides clash with render-markdown's bullets and code blocks
if ok_ibl then ibl.setup({ exclude = { filetypes = { 'markdown' } } }) end

-- markdown: prose-friendly window settings
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'markdown',
  callback = function()
    vim.opt_local.colorcolumn = ''              -- ruler is noise in wrapped prose
    vim.opt_local.wrap = true
    vim.opt_local.breakindent = true            -- wrapped lines keep their indent
    vim.opt_local.breakindentopt = 'list:-1'    -- wrapped list items align after the bullet
    vim.opt_local.spell = true
    vim.opt_local.spelllang = 'en_us'
    vim.opt_local.foldmethod = 'expr'           -- fold by heading section
    vim.opt_local.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.opt_local.foldlevel = 99                -- start with everything open
    -- move by screen line through wrapped paragraphs (counts still use real lines)
    local o = { buffer = true, expr = true, silent = true }
    vim.keymap.set({ 'n', 'x' }, 'j', "v:count ? 'j' : 'gj'", o)
    vim.keymap.set({ 'n', 'x' }, 'k', "v:count ? 'k' : 'gk'", o)
  end,
})

-- render-markdown
local ok_rm, render_md = pcall(require, 'render-markdown')
if ok_rm then
  render_md.setup({
    -- heading / code backgrounds hug the content instead of spanning the window
    heading = { width = 'block', left_pad = 1, right_pad = 2, min_width = 30 },
    code = { width = 'block', left_pad = 2, right_pad = 4, min_width = 60, border = 'thin' },
    pipe_table = { preset = 'round' },
    -- math needs latex2text (pipx install pylatexenc) or utftex on PATH
    latex = { enabled = true },
    -- callout ("> [!NOTE]") and checkbox completions through nvim-cmp's LSP source
    completions = { lsp = { enabled = true } },
  })
  vim.keymap.set('n', '<Leader>mr', '<cmd>RenderMarkdown toggle<CR>', { desc = 'Toggle markdown rendering' })
end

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

" ============================================================
" Minimap (neominimap.nvim)
" ============================================================

lua << LUA
vim.g.neominimap = {
  auto_enable = true,
  layout = "float",          -- floats on the right edge like VSCode
  float = { minimap_width = 15 },
  git = { enabled = true },
  diagnostic = { enabled = true },
  treesitter = { enabled = true },
  -- Neovim has no fold-change event, so fold-aware mode uses stale fold data
  -- and jumps the minimap to the top when a fold is opened. Show the full file.
  fold = { enabled = false },
}
LUA
nnoremap <Leader>nm <cmd>Neominimap Toggle<CR>
