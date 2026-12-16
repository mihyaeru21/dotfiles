# ghq で管理しているリポジトリを fzf で選択して移動する
function fzf_ghq
    set -l repo (ghq list | fzf --prompt 'repo> ' --query (commandline))
    if test -n "$repo"
        set -l dir (ghq list --full-path --exact $repo)[1]
        and cd $dir
        commandline -r ''
    end
    commandline -f repaint
end
