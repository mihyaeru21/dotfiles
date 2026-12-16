# カラー表示
set -gx LSCOLORS gxfxcxdxbxegedabagacad
set -gx LS_COLORS 'di=36:ln=35:so=32:pi=33:ex=31:bd=46;34:cd=43;34:su=41;30:sg=46;30:tw=42;30:ow=43;30'

# prompt に表示する git 部分のスタイル (zsh の git-prompt.zsh の見た目に寄せている)
set -g __fish_git_prompt_show_informative_status yes
set -g __fish_git_prompt_showdirtystate yes
set -g __fish_git_prompt_showuntrackedfiles yes
set -g __fish_git_prompt_showstashstate yes
set -g __fish_git_prompt_char_stateseparator '|'
set -g __fish_git_prompt_char_upstream_prefix ''
set -g __fish_git_prompt_char_upstream_ahead '+'
set -g __fish_git_prompt_char_upstream_behind -
set -g __fish_git_prompt_char_invalidstate m
set -g __fish_git_prompt_char_stagedstate a
set -g __fish_git_prompt_char_dirtystate x
set -g __fish_git_prompt_char_untrackedfiles u
set -g __fish_git_prompt_char_stashstate '⚑'
set -g __fish_git_prompt_char_cleanstate ok
set -g __fish_git_prompt_color_branch --bold blue
set -g __fish_git_prompt_color_upstream yellow
set -g __fish_git_prompt_color_invalidstate red
set -g __fish_git_prompt_color_stagedstate green
set -g __fish_git_prompt_color_dirtystate red
set -g __fish_git_prompt_color_untrackedfiles yellow
set -g __fish_git_prompt_color_stashstate blue
set -g __fish_git_prompt_color_cleanstate --bold green
