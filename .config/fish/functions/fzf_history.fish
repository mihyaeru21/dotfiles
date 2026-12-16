# history を fzf で選択して現在のコマンドラインに展開する
function fzf_history
    # 複数行のコマンドも扱えるように NUL 区切りでやり取りする
    set -l cmd (history --null | fzf --read0 --print0 --scheme=history --prompt 'history> ' --query (commandline) | string split0)
    if test -n "$cmd"
        commandline -r -- $cmd
    end
    commandline -f repaint
end
