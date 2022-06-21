set nocompatible
filetype off

" source if file exists
function! SourceIfExists(file)
  if filereadable(expand(a:file))
    execute 'source '.a:file
  endif
endfunction

" profile-specific config
if $DOTFILES_PROFILE != ''
  let g:profile = $DOTFILES_PROFILE
else
  let g:profile = 'default'
endif

" load profile-specific config
call SourceIfExists('~/.vimrc.'.g:profile)

" load local config, if exists
call SourceIfExists('~/.vimrc.local')
