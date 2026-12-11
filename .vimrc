" Configuring Vim-Plug
"
filetype off
call plug#begin()

Plug 'OlegKarasik/vim-lsp', { 'branch': 'vnext' } 
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'mattn/vim-lsp-settings'

Plug 'puremourning/vimspector'
Plug 'junegunn/vim-easy-align'
Plug 'ctrlpvim/ctrlp.vim'

Plug 'OlegKarasik/vim-cmake-naive'
Plug 'OlegKarasik/vim-markdown-links-naive'
Plug 'OlegKarasik/vim-buffers-naive'

Plug 'dracula/vim', {'as': 'dracula'}

call plug#end()
filetype plugin indent on
"
" End Configuring Vim-Plug

" Configuring Basics
"
set laststatus=2
set updatetime=100
set ttimeout ttimeoutlen=15
set encoding=utf-8
set scrolloff=4
set signcolumn=no
set termguicolors
set showcmd
set nocompatible
set nojoinspaces
set cul
set ttyfast
set belloff=all

let mapleader=' '

" (ensure to enable basic options on Windows)
if has('win32')
  set renderoptions=type:directx
  set nofixeol
endif

" (ensure UNDO is possible after buffer is written)
if has('persistent_undo')      
  set undofile                
  set undodir=$HOME/.vim/undo
endif

" (do not store global and local values inside a session, and folds)
set ssop-=options
set ssop-=folds

colorscheme dracula

scriptencoding utf-8
syntax on
"
" End Configuring Basics

" Configure Markdown
"
let g:markdown_fenced_languages = [
      \ 'c', 'cs', 'cpp', 'csharp=cs',
      \ 'json', 'graphql',
      \]
"
" End Configure Markdown

" Configuring Netrw
"
let g:netrw_banner       = 0
let g:netrw_winsize      = 30
let g:netrw_browse_split = 0
let g:netrw_list_hide    = '\(^\|\s\s\)\zs\.\S\+'

function! s:on_netrw_buffer_enabled() abort
  nnoremap <buffer><nowait>          <leader>f   :bd<enter>
  nnoremap <silent><buffer><nowait>          mp  :echo netrw#Expose("netrwmarkfilelist")<enter>
endfunction

augroup netrw_install
  autocmd!
  autocmd FileType netrw call s:on_netrw_buffer_enabled()
augroup END
"
" End Configuring Netrw

" Configuring CTRL-P
"
let g:ctrlp_working_path_mode = ''
let g:ctrlp_custom_ignore     = '\v[\/](\.(git|hg|svn)|build|node_modules|bin|obj)$'
let g:ctrlp_max_files         = 0

if executable('ag')
  set grepprg=ag\ --nogroup\ --nocolor\ --vimgrep
  set grepformat=%f:%l:%c:%m

  let g:ctrlp_user_command = 'ag %s -l --nocolor --hidden 
        \ --ignore .git 
        \ --ignore hg 
        \ --ignore svn 
        \ --ignore build 
        \ --ignore node_modules 
        \ --ignore bin 
        \ --ignore obj 
        \ -g ""'
  let g:ctrlp_use_caching  = 0
endif
"
" End Configuring CTRL-P

" Configuring vimspector
"
nnoremap <silent><nowait> <leader>dc <plug>VimspectorContinue
nnoremap <silent><nowait> <leader>db <plug>VimspectorToggleBreakpoint
nnoremap <silent><nowait> <leader>ds <plug>VimspectorStepOver
nnoremap <silent><nowait> <leader>dn <plug>VimspectorStepInto
nnoremap <silent><nowait> <leader>dr <plug>VimspectorRunToCursor
nnoremap <silent><nowait> <leader>dx :VimspectorReset<enter>
nnoremap <silent><nowait> <leader>di <plug>VimspectorUpFrame
nnoremap <silent><nowait> <leader>do <plug>VimspectorDownFrame
nnoremap <silent><nowait> <leader>dk <Plug>VimspectorBalloonEval
"
" End Configuring vimspector

" Configuring asyncomplete
"
let g:asyncomplete_auto_popup = 0

inoremap <silent><nowait><expr> <C-P>   pumvisible() ? "\<C-P>" : asyncomplete#force_refresh()
inoremap <silent><nowait><expr> <C-N>   pumvisible() ? "\<C-N>" : asyncomplete#force_refresh()
inoremap <silent><nowait><expr> <enter> pumvisible() ? asyncomplete#close_popup() : "\<enter>"
"
" End Configuring asyncomplete

" Configuring vim-lsp
"
function! s:on_lsp_buffer_enabled() abort
  " (vim-lsp: settings)
  setlocal omnifunc=lsp#complete
  setlocal tagfunc=lsp#tagfunc

  " (vim-lsp: hotkeys)
  nnoremap <buffer><silent><nowait>       gd          <plug>(lsp-definition)
  nnoremap <buffer><silent><nowait>       gD          <plug>(lsp-implementation)
  nnoremap <buffer><silent><nowait>       gr          <plug>(lsp-references)
  "nnoremap <buffer><silent><nowait>       ,           :call <SID>show_diagnostic()<CR>
  nnoremap <buffer><silent><nowait>       K           <plug>(lsp-hover-float)
  nnoremap <buffer><silent><nowait>       <leader>rn  <plug>(lsp-rename)
  nnoremap <buffer><silent><nowait>       <leader>qf  <plug>(lsp-code-lens)
  nnoremap <buffer><silent><nowait>       <leader>qa  <plug>(lsp-code-action-float)
  nnoremap <buffer><silent><nowait>       <leader>dl  <plug>(lsp-document-diagnostics)
  nnoremap <buffer><silent><nowait>       <leader>ss  <plug>(lsp-workspace-symbol-search)
  nnoremap <buffer><silent><nowait>       [r          <plug>(lsp-previous-hint)
  nnoremap <buffer><silent><nowait>       ]r          <plug>(lsp-next-hint)
  nnoremap <buffer><silent><nowait>       [e          <plug>(lsp-previous-error)
  nnoremap <buffer><silent><nowait>       ]e          <plug>(lsp-next-error)
  nnoremap <buffer><silent><nowait>       [w          <plug>(lsp-previous-warning)
  nnoremap <buffer><silent><nowait>       ]w          <plug>(lsp-next-warning)
  nnoremap <buffer><silent><nowait>       <C-S>       :LspSignatureHelp<enter>
  nnoremap <buffer><silent><nowait><expr> <C-J>       lsp#scroll(+4)
  nnoremap <buffer><silent><nowait><expr> <C-K>       lsp#scroll(-4)
  inoremap <buffer><silent><nowait>       <C-S>       <C-O>:LspSignatureHelp<enter>
  inoremap <buffer><silent><nowait><expr> <C-J>       lsp#scroll(+4)
  inoremap <buffer><silent><nowait><expr> <C-K>       lsp#scroll(-4)
endfunction

" (vim-lsp: global configuration)
let g:lsp_auto_enable = 1
let g:lsp_semantic_enabled = 1
let g:lsp_signature_help_enabled = 0
let g:lsp_document_highlight_enabled = 0
let g:lsp_diagnostics_float_cursor = 1
let g:lsp_diagnostics_virtual_text_enabled = 0
let g:lsp_diagnostics_signs_enabled = 1
let g:lsp_document_code_action_signs_enabled = 0
let g:lsp_async_completion = 1

function! FindRoot(path, patterns) abort
  let path = a:path
  if !isdirectory(path)
    let path = fnamemodify(path, ':p:h')
  endif

  if len(a:patterns) == 1
    let files = globpath(path, a:patterns[0], 0, 1)
    if len(files) != 0
      return path
    endif

    let parent = fnamemodify(path, ':p:h')
    if parent == path
      " It means we reached the root
      return ''
    endif

    return FindRoot(fnamemodify(path, ':p:h'), a:patterns)
  else
    for l:pattern in a:patterns
      let match = FindRoot(path, [l:pattern])
      if match != ''
        return match
      endif
    endfor

    return ''
  endif
endfunction

if executable('csharp-ls')
  let g:lsp_setup_called_cs = []

  function! HandleLspMetadataUrls(uri)
    let l:res = lsp#request('csharp-ls', {
        \ 'method': 'csharp/metadata',
        \ 'params': { 'textDocument': { 'uri': a:uri } }
        \ })
  endfunction
  
  function! HandleLspSetup()
    let root = FindRoot(
        \  lsp#utils#get_buffer_path(),
        \  ['*.slnx', '*.sln', '*.csproj', '.git', '.git/']
        \  )
    if empty(root)
      let root = getcwd()
    endif

    let root = lsp#utils#path_to_uri(root)
    if index(g:lsp_setup_called_cs, root) < 0
      call lsp#register_server({
        \ 'name': 'csharp-ls',
        \ 'cmd': {server_info->['csharp-ls', '--features', 'metadata-uris']},
        \ 'allowlist': ['cs'],
        \ 'root_uri': {server_info->root},
        \ 'config': {},
        \ 'workspace_config': { "csharp": { "analyzersEnabled": "true" } },
        \ })

      call add(g:lsp_setup_called_cs, root)
    endif
  endfunction

  augroup lsp_configure
    au!
    autocmd User lsp_setup call HandleLspSetup()
    autocmd BufReadCmd csharp:/* call s:HandleLspMetadataUrls(expand("<amatch>"))
  augroup END
endif

augroup lsp_install
  au!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

" Setting the border style for popups (need to be done explicitly)
let g:lsp_popup_borderchars = ['─', '│', '─', '│', '┌', '┐', '┘', '└']
"
" End Configuring vim-lsp

" Configuring Macro and Hotkeys
"
" (basic commands)
"
command! Cnext if !empty(getqflist()) | try | cnext | catch | cfirst | catch | endtry | endif
command! Cprev if !empty(getqflist()) | try | cprev | catch | clast  | catch | endtry | endif

"
" (basic mappings)
inoremap                  <C-@>        <enter>
nnoremap                  <F1>         "=strftime("%F")<cr>P
nnoremap                  <F2>         :wa<Bar>exe "mksession! " .. v:this_session<cr>
nnoremap <silent><nowait> <leader>f    :Ex %:p:h<cr>
nnoremap <silent><nowait> <leader>b    <plug>(BuffersList)
nnoremap <silent><nowait> <leader>J    i<cr><esc>
nnoremap <silent><nowait> [q           :Cprev<enter>
nnoremap <silent><nowait> ]q           :Cnext<enter>

" (plugin: EasyAlign)
nnoremap <silent>ga <plug>(EasyAlign)
vnoremap <silent>ga <plug>(EasyAlign)
"
" End Configuring Macro and Hotkeys

" Configuring Russian Keyboard
"
" (enable keymap for Mac - Russian)
set keymap=russian-jcukenmac
set iminsert=0
set imsearch=0

" (map SHIFT+OPTIONS+1 - reverse ! to |)
inoremap ⁄ \| 
" (map OPTIONS+8       - bullet    to *)
inoremap • *
" (map OPTIONS+3       - EURO      to #)
inoremap £ #
"
" End Configuring Russian Keyboard

" Configuring Formatting
"
set shiftwidth=2
set tabstop=2

set autoindent
set expandtab

" (recognise .txt files like markdown and configure them)
autocmd FileType text 
      \   setlocal filetype=markdown
      \ | setlocal syntax=markdown

" (configure settings for code files)
autocmd FileType cpp,cs,ps1,typescriptreact,typescript
      \   setlocal signcolumn=yes
      \ | setlocal foldmethod=syntax
      \ | setlocal foldlevel=10
      \ | setlocal formatoptions=rjcq
      \ | setlocal smartindent
      \ | setlocal number
"
" End Configuring Formatting
