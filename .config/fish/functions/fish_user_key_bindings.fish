function fish_user_key_bindings
    # vi(insert) モードで emacs 風な操作をできるようにする
    bind -M insert ctrl-a beginning-of-line
    bind -M insert ctrl-b backward-char
    bind -M insert ctrl-d delete-char
    bind -M insert ctrl-e end-of-line
    bind -M insert ctrl-f forward-char
    bind -M insert ctrl-h backward-delete-char
    bind -M insert ctrl-k kill-line
    bind -M insert ctrl-n down-or-search
    bind -M insert ctrl-p up-or-search
    bind -M insert ctrl-u backward-kill-line
    bind -M insert ctrl-w backward-kill-word
    bind -M insert ctrl-y yank

    # ^g で ghq のリポジトリを fzf で選択して移動する
    bind -M insert ctrl-g fzf_ghq
    bind -M default ctrl-g fzf_ghq

    # ^r で history を fzf で選択してコマンドラインに展開する
    bind -M insert ctrl-r fzf_history
    bind -M default ctrl-r fzf_history
end
