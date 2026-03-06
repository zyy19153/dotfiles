" Tips
" `e %:h`: 打开当前文件所在目录
"
" ========================= 文件位置 ============================
" init.vim 路径：~/Appdate/local/nvim/init.vim
" 插件安装路径：~/.vim/plugged
" plug.vim (vim-plug 插件) ~/Appdate/local/nvim-date/site/autoload/plug.vim
" c/c++编译器：D:\mingw64\bin\
" ========================= 文件位置 ============================

" ======================== 基础插件 start ==========================
call plug#begin('~/.vim/plugged')

Plug 'tpope/vim-commentary'
Plug 'vim-scripts/argtextobj.vim'
Plug 'ej-shafran/compile-mode.nvim'
Plug 'nvim-lua/plenary.nvim'
Plug 'mikavilpas/yazi.nvim'
Plug 'nvim-telescope/telescope.nvim'
Plug 'junegunn/fzf.vim'
Plug 'kdheepak/lazygit.nvim'
Plug 'mg979/vim-visual-multi', {'branch': 'master'}
Plug 'tpope/vim-surround'
Plug 'gcmt/wildfire.vim' " 按下 enter 后可以快速选中光标下一定范围的内容
Plug 'lewis6991/gitsigns.nvim'
Plug 'preservim/nerdtree'
Plug 'nvim-lualine/lualine.nvim'
Plug 'nvim-tree/nvim-web-devicons'
Plug 'jiangmiao/auto-pairs'
Plug 'preservim/tagbar' " 显示文件的结构
Plug 'godlygeek/tabular' " 文本对齐插件
Plug 'behemothbucket/gruber-darker-theme.nvim' " 主题

Plug 'hrsh7th/nvim-cmp' 
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path' 
Plug 'hrsh7th/cmp-cmdline' 
Plug 'saadparwaiz1/cmp_luasnip' 
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-nvim-lua'

Plug 'folke/which-key.nvim'
" Plug 'onsails/lspkind-nvim' " 补全图标
" Plug 'glepnir/lspsaga.nvim' " LSP UI 美化

Plug 'L3MON4D3/LuaSnip'
Plug 'rafamadriz/friendly-snippets' 

Plug 'neovim/nvim-lspconfig' 
Plug 'williamboman/mason.nvim' 
Plug 'williamboman/mason-lspconfig.nvim' 
" Plug 'jose-elias-alvarez/null-ls.nvim' 
Plug 'nvimtools/none-ls.nvim' 

Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
Plug 'nvim-treesitter/nvim-treesitter-textobjects'

call plug#end()

" ======================== 基础插件 end ==========================

let g:mapleader = ' '
let g:AutoPairs = {'(':')', '[':']', '{':'}',"'":"'",'"':'"', '"""':'"""', "'''":"'''"}
let g:tagbar_ctags_bin = 'C:/Users/MaYujie/AppData/Local/nvim-data/ctags/ctags.exe' " Tagbar 插件依赖 ctags 所以这里直接下载了 ctags 
" 设置终端为 PowerShell
" 使用 PowerShell 作为 Neovim 的终端
" if has('win32') " 指如果是 windows 系统
"     " let &shell = 'pwsh'
"     let &shell = 'bash'
"     " let &shellcmdflag = '-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command'
"     " let &shellcmdflag = ''
"     " let &shellquote = ''
"     " let &shellxquote = ''
"     let &shell = executable('pwsh') ? 'pwsh' : 'powershell'
"     let &shellcmdflag = '-NoLogo -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();$PSDefaultParameterValues[''Out-File:Encoding'']=''utf8'';Remove-Alias -Force -ErrorAction SilentlyContinue tee;'
"     let &shellredir = '2>&1 | %%{ "$_" } | Out-File %s; exit $LastExitCode'
"     let &shellpipe  = '2>&1 | %%{ "$_" } | tee %s; exit $LastExitCode'
"     set shellpipe=\| shellredir=\| shelltemp
" endif
" 在你的 .vimrc 文件中添加以下配置：
" augroup MyMappings
"   autocmd!
"   autocmd InsertLeave * if v:char == '`' | normal! <Esc> endif
" augroup END

" 对复制的内容进行高亮
autocmd TextYankPost * silent! lua vim.highlight.on_yank {higroup='Visual', timeout=300}
" =================== 插件的快捷键配置 start ======================
nnoremap <C-g> :LazyGit<CR>
nnoremap <C-f> :Telescope find_files<CR>
nnoremap <C-S-f> :Telescope live_grep<CR>
nnoremap <C-b> :Telescope buffers<CR>
nnoremap gs :Telescope grep_string<CR>
nnoremap <Leader>n :noh<CR>
nnoremap <Leader>d :NERDTree<CR>
nnoremap <Leader>D :NERDTreeClose<CR>
nnoremap <C-t><C-h> :Telescope command_history<CR>
nmap <C-s> :TagbarToggle<CR>
noremap <leader>a :Tabularize 
nnoremap <Leader>t :terminal<CR>
" 使用注释插件
" nnoremap <C-/> gcc 
" xnoremap <C-/> gc
" nnoremap <Leader>o :lua vim.lsp.buf.code_action()<CR>
nnoremap <M-CR> :lua vim.lsp.buf.code_action()<CR>
" 结合 copen 命令使用
nnoremap <C-A-n> :cn<CR>
nnoremap <C-A-p> :cp<CR>
" tnoremap <C-q> <C-\><C-n>
" 对 terminal 模式的退出到 normal 模式设置快捷键
tnoremap ` <C-\><C-n> 
" =================== 插件的快捷键配置 end ======================
 
 
" =========================== 基础配置 start ==========================
syntax on
set hidden " 新建一个 buffer 后，也可以直接切换 buffer，如果不设置，每次切换 buffer 都要 :b! other_buffer_name
set fileencodings=utf-8,ucs-bom,gb18030,gbk,gb2312,cp936 " 解决中文乱码
set encoding=utf-8
set nowrap " 不自动折行
set number
set relativenumber
set clipboard+=unnamedplus
set nocompatible
filetype plugin indent on
" colorscheme gruber-darker
colorscheme habamax
set incsearch
set ignorecase
set smartcase
"backup font Iosevka
" set guifont=Consolas:12
" 设置 Tab 宽度为 4 个空格
set tabstop=4
" 将 Tab 扩展为空格
set expandtab
" 设置缩进宽度为 4 个空格
set shiftwidth=4
" 设置在插入模式下按 Backspace 时退回的列数
set softtabstop=4
" 自动缩进：根据上一行自动缩进
set autoindent
" 智能缩进：根据语言和上下文智能缩进
set smartindent

" 光标在行首的时候，使用左右方向键可以跳转到上一行或下一行
set whichwrap=<,>,[,]

" 开启鼠标支持
set mouse=a

" 禁止创建备份文件
set nobackup
set nowritebackup
set noswapfile

" 缩短 swap file 的更新时间间隔
" set updatetime=300

" 设置快捷键触发的等待时间，不要设置太短，不然 leader 键加别的组合容易连不上。。。
set timeoutlen=300

" 分隔窗口的时候 新窗口从下面或者右边出现
set splitbelow
set splitright

" 自动补全但是不会自动选中
set completeopt=menu,menuone,preview

" 补全增强
set wildmenu
set pumheight=10

" 永远显示 tabline Default = 1
" set showtabline=1 

" 使用增强状态栏插件后不需要 vim 的模式提示
set noshowmode

" 样式
set background=dark
set termguicolors

set jumpoptions=stack

" tab、空格、行尾换行符
" set listchars=tab:>-,trail:·,eol:$
" 显示不可见字符，配合 listchars 使用
" set list
" 把空格显示成一个点
" set listchars=space:·

" Dont' pass messages to |ins-completin menu|
set shortmess+=c
" =========================== 基础配置 start ==========================

nnoremap <A-h> :tabprevious<CR>
nnoremap <A-l> :tabnext<CR>

nnoremap <A-x> :
vnoremap <A-x> :
noremap H ^
" 其实 0 是到行首，$ 是到行尾。而 ^ 和 g_ 是到行首或行尾的第一个字符。
" noremap L $ 
noremap L g_
noremap q b
" noremap b q
"inoremap jj <Esc>
vnoremap ` <Esc>
inoremap ` <Esc>
nmap ` <Esc>
noremap Y y$
"noremap ;
noremap <C-h> :tabprevious<CR>
noremap <C-j> 10j
noremap <C-k> 10k
noremap <C-l> :tabnext<CR>
inoremap <C-h> <left>
inoremap <C-j> <down>
inoremap <C-k> <up>
inoremap <C-l> <right>
" =========================== 基础配置 start ==========================

" 特别好用的小技巧 (学习 linux 终端上的操作) ============== start ==========================
inoremap <C-e> <Esc>A
inoremap <C-a> <Esc>I
" 特别好用的小技巧 (学习 linux 终端上的操作) ============== end ==========================
" 
" 关键字的自动补全
inoremap <C-n> <C-x><C-n>
 
" =================== quickfix start =================
" nnoremap ]p :cNext<CR>
" nnoremap ]P :cLast<CR>
" nnoremap [p :cprevious<CR>
" nnoremap [P :cFirst<CR>
" =================== quickfix end =================

" =================== for vscode =================
" 没啥用。。。
if exists('g:vscode')
    imap ` <Esc>
endif
" =================== for vscode =================

" 使用 <expr> 动态判断是否清除高亮
nnoremap <expr> <Esc> v:hlsearch ? ':nohlsearch<CR>' : "\<Esc>"

nnoremap <leader>p "0p
" nnoremap  :lua vim.diagnostic.open_float()<CR>
nnoremap <M-C-P> :lua vim.diagnostic.setloclist()<CR>:lopen<CR>

" Ex 模式增强
" 对Ex模式中的方向键进行映射, A-U;B-D;D-L;C-R;
" Ctrl + f: 历史搜索，也可以在这里编辑历史命令重新执行
" Ctrl + d: 补全命令
" Ctrl + v: 后面可以跟 回车、tab 等，用来输入难以输入的符号
" Ctrl + r: 后面可以跟着寄存器名，把寄存器的内容粘进来
" Ctrl + r: 后面可以跟 / ,把刚刚搜索的内容复制进来
" cnoremap <Esc>[A <C-p>
" cnoremap <Esc>[B <C-n>
" cnoremap <Esc>[D <Left>
" cnoremap <Esc>[C <Right>
" cnoremap <C-a> <HOME>
" cnoremap <C-e> <END>
" cnoremap <C-b> <Left>
" cnoremap <C-f> <Right>

" 显示当前是哪个模式
set showmode
" 显示按下了什么命令
set showcmd

" 取消 CursorLineNr 的任何特殊高亮，配合 set rnu 使用
hi CursorLineNr None

" 设置 ripgrep 作为默认的 grep 程序
set grepprg=rg\ --vimgrep

" 设置 grep 输出格式
" set grepformat=%f:%l:%c:%m

" 启用 quickfix 列表高亮
" set errorformat=%f:%l:%c:%m

" 优化 < 和 > 
" 让 > < 之后保持选区
vnoremap < <gv
vnoremap > >gv

" 让 normal 下的 << 和 >> 后光标不变
nnoremap >> mz>>`z
nnoremap << mz<<`z
" 让 normal 模式下按下 > < 直接进入行选择模式，感觉没啥用
" nnoremap > V>
" nnoremap < V<
" insert 模式下也可以前后缩进： ^t ^d

" set noerrorbells  " 关闭错误提示
set novisualbell " 关闭视觉提示（如屏幕闪烁）
set jumpoptions=stack

nnoremap  zz
nnoremap  zz
nnoremap n nzz
nnoremap N Nzz

vnoremap <leader>f y/\V<C-r>"<CR>

nnoremap <leader>s :s/\<<C-r><C-w>\>//g<Left><Left>

vnoremap <leader>s y:let @/=@"<CR>:s//<C-r>=input('Replace with: ')<CR>/g<Left><Left>
" 定义视觉模式映射
" set path+=** "配合下面的命令使用，代表搜索的时候会把子目录也考虑进去
" set wildignorecase                  " 忽略大小写 
" set wildignore+=*.pyc               " Python 编译文件 
" set wildignore+=*.class             " Java 编译文件 
" set wildignore+=*.jar               " Java 包 
" set wildignore+=*/node_modules/*    " 前端依赖 
" set wildignore+=*/__pycache__/*     " Python 缓存 
" set wildignore+=*/target/*          " Java/Maven 构建目录 
" set wildignore+=*/dist/*            " 前端构建输出 
" set wildignore+=*.min.js            " 压缩后的JS 
" set wildignore+=*.swp,*.bak         " Vim 临时文件
" 快速切换文件、buffer
" vnoremap  "9y:find 9
" vnoremap <C-S-F> "9y:grep "9"<left>
" nnoremap  :!pwd<CR>:echo "vim path ="&path<CR>:find 
" nnoremap <C-S-F> :!pwd<CR>:grep 
" nnoremap  :ls<CR>:b 

nnoremap b %
vnoremap b %
vnoremap <M-j> :m '>+1<CR>gv=gv
vnoremap <M-k> :m '<-2<CR>gv=gv
nnoremap <M-j> V:m '>+1<CR>gv=gv
nnoremap <M-k> V:m '<-2<CR>gv=gv
vnoremap <M-n> *
vnoremap <M-p> #
nnoremap <M-n> *
nnoremap <M-p> #
nnoremap  :Yazi<CR>
inoremap <M-`> `

lua << EOF
require('gitsigns').setup()
require('lualine').setup()
require'nvim-treesitter.configs'.setup {
  -- A list of parser names, or "all" (the listed parsers MUST always be installed)
  ensure_installed = {"java", "javascript", "python"},

  -- Install parsers synchronously (only applied to `ensure_installed`)
  sync_install = false,

  -- Automatically install missing parsers when entering buffer
  -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
  auto_install = true,

  -- List of parsers to ignore installing (or "all")
  -- ignore_install = { "javascript" },

  ---- If you need to change the installation directory of the parsers (see -> Advanced Setup)
  -- parser_install_dir = "/some/path/to/store/parsers", -- Remember to run vim.opt.runtimepath:append("/some/path/to/store/parsers")!

  highlight = {
    enable = true,

    -- NOTE: these are the names of the parsers and not the filetype. (for example if you want to
    -- disable highlighting for the `tex` filetype, you need to include `latex` in this list as this is
    -- the name of the parser)
    -- list of language that will be disabled
    -- disable = { "c", "rust" },
    -- Or use a function for more flexibility, e.g. to disable slow treesitter highlight for large files
    -- disable = function(lang, buf)
    --     local max_filesize = 100 * 1024 -- 100 KB
    --     local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
    --     if ok and stats and stats.size > max_filesize then
    --         return true
    --     end
    -- end,

    -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
    -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
    -- Using this option may slow down your editor, and you may see some duplicate highlights.
    -- Instead of true it can also be a list of languages
    additional_vim_regex_highlighting = false,
  },

  indent = {
      enable = true, -- 开启自动缩进
  },
  incremental_selection = {
      enable = true,
      keymaps = {
          init_selection = "gnn", -- 初始化选择节点
          node_incremental = "grn", -- 扩大选择
          scope_incremental = "grc", -- 选择整个范围
          node_decremental = "grm", -- 缩小选择
      },
  },
  textobjects = {
      select = {
          enable = true,
          lookahead = true, -- 向前搜索
          keymaps = {
              ["af"] = "@function.outer", -- 选择整个函数
              ["if"] = "@function.inner", -- 选择函数体
              ["ac"] = "@class.outer", -- 选择整个类
              ["ic"] = "@class.inner", -- 选择类体
          },
      },
      move = {
          enable = true,
          set_jumps = true, -- 设置跳转列表
          goto_next_start = {
              ["]m"] = "@function.outer", -- 跳到下一个函数
              ["]c"] = "@class.outer", -- 跳到下一个类
          },
          goto_previous_start = {
              ["[m"] = "@function.outer", -- 跳到上一个函数
              ["[c"] = "@class.outer", -- 跳到上一个类
          },
      },
  },
}
require('which-key').setup()
require('user.cmp')
require('user.lsp')
EOF

