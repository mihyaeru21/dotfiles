# fzf を使った widget
# キーマップを明示して bindkey するので、vi モードへの切り替えタイミングに左右されない

(( $+commands[fzf] )) || return

# ^r: history を fzf で選択して現在のコマンドラインに展開する
fzf-history-widget() {
  # 新しい順に "イベント番号 日時 コマンド" の形式で並べる (複数行のコマンドは \n にエスケープされて 1 行になる)
  local selected=$(fc -rli 1 | fzf --no-sort --exact --prompt='history> ' --query="$BUFFER")
  if [[ -n "$selected" ]]; then
    # イベント番号で履歴を取り出すので複数行のコマンドもそのまま復元できる
    zle vi-fetch-history -n ${${=selected}[1]}
  fi
  zle reset-prompt
}
zle -N fzf-history-widget
bindkey -M viins '^R' fzf-history-widget
bindkey -M vicmd '^R' fzf-history-widget

# ^g: ghq で管理しているリポジトリを fzf で選択して移動する
# 移植元: https://github.com/subaru-shoji/zsh-fzf-ghq
fzf-ghq-widget() {
  local dir=$(ghq list --full-path | fzf --prompt='repo> ' --query="$LBUFFER")
  if [[ -n "$dir" ]]; then
    # 履歴に残るように cd をコマンドとして実行する
    BUFFER="cd ${(q)dir}"
    zle accept-line
  fi
  zle reset-prompt
}
zle -N fzf-ghq-widget
bindkey -M viins '^G' fzf-ghq-widget
bindkey -M vicmd '^G' fzf-ghq-widget
