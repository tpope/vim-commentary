" Run with: vim -Nu NONE -n -es -S test/mixed-comments.vim
set nocompatible
execute 'source' fnameescape(expand('<sfile>:p:h:h') . '/plugin/commentary.vim')

setlocal commentstring=#\ %s
call setline(1, ['# one', '#', '#two', '# three'])
1,4Commentary
call assert_equal(['one', '', 'two', 'three'], getline(1, '$'))

%delete _
call setline(1, ['one', '', 'two'])
1,3Commentary
call assert_equal(['# one', '', '# two'], getline(1, '$'))
1,3Commentary
call assert_equal(['one', '', 'two'], getline(1, '$'))

%delete _
setlocal commentstring=//\ %s
call setline(1, ['// one', '//', '//two'])
1,3Commentary
call assert_equal(['one', '', 'two'], getline(1, '$'))

%delete _
setlocal commentstring=>\ %s
call setline(1, ['> Quote', '>', '> Multiline'])
1,3Commentary
call assert_equal(['Quote', '', 'Multiline'], getline(1, '$'))

%delete _
setlocal commentstring=/*\ %s\ */
call setline(1, ['/* one */', '/* two */'])
1,2Commentary
call assert_equal(['one', 'two'], getline(1, '$'))
1,2Commentary
call assert_equal(['/* one */', '/* two */'], getline(1, '$'))

%delete _
setlocal commentstring=#\ %s
call setline(1, ['# one', 'untouched', '#two'])
1,3Commentary!
call assert_equal(['one', 'untouched', 'two'], getline(1, '$'))

if len(v:errors)
  call writefile(v:errors, '/dev/stderr')
  cquit
endif
qa!
