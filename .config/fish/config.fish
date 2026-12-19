# mise を先に読んでおかないと各種ツールが見えないため他の設定でコケるケースがある
if test -x $HOME/.local/bin/mise
    $HOME/.local/bin/mise activate fish | source
end

# ログイン時に出てくるメッセージを表示させない
set -g fish_greeting

set -e LANGUAGE # Linux Desktop で GUI を日本語にしていると ja:en が入ってくるが CUI では日本語になってほしくない
set -gx LANG C.UTF-8 # ja_JP だと地味に日本語になって逆にわかりづらい
set -gx LESSCHARSET UTF-8
set -gx EDITOR nvim

set -gx XDG_CONFIG_HOME $HOME/.config

# Rust
fish_add_path --global --append --path $HOME/.cargo/bin

# Go
set -gx GOPATH $HOME/go
fish_add_path --global --append --path $GOPATH/bin

# Java のデフォルトの文字コードを設定する
set -gx JAFA_TOOL_OPTIONS -Dfile.encoding=UTF-8

# なんか入れておく場所
fish_add_path --global --append --path $HOME/.bin

# たまに要求される
fish_add_path --global --append --path $HOME/.local/bin

# fzf でマウスを無効に
set -gx FZF_DEFAULT_OPTS --no-mouse

# ripgrep のデフォルト引数を設定するファイル
set -gx RIPGREP_CONFIG_PATH $HOME/.config/ripgrep/ripgreprc

# bun
set -gx BUN_INSTALL $HOME/.bun
fish_add_path --global --prepend --path $BUN_INSTALL/bin

# awc cli で pager が動くと邪魔
set -gx AWS_PAGER ''

# secure package registry proxy
# https://shisho.dev/docs/ja/t/guard/
set -gx NPM_CONFIG_REGISTRY https://npm.flatt.tech
set -gx PNPM_CONFIG_REGISTRY https://npm.flatt.tech
set -gx YARN_NPM_REGISTRY_SERVER https://npm.flatt.tech
set -gx GOPROXY https://golang.flatt.tech
set -gx BUNDLE_MIRROR__RUBYGEMS__ORG https://rubygems.flatt.tech
set -gx PIP_INDEX_URL https://pypi.flatt.tech/simple

if status is-interactive
    # キーバインドを vi モードにする (追加のキーバインドは fish_user_key_bindings で設定)
    set -g fish_key_bindings fish_vi_key_bindings

    # プロンプトは starship で表示する (設定は .config/starship.toml)
    starship init fish | source

    # ssh-agent for tmux
    # https://qiita.com/sonots/items/2d7950a68da0a02ba7e4
    set -l agent $HOME/.ssh/agent
    if test -S "$XDG_RUNTIME_DIR/ssh-agent.socket"
        # ローカルの Linux では systemd で起動済みな想定
        # https://stackoverflow.com/questions/18880024/start-ssh-agent-on-login/38980986#38980986
        set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/ssh-agent.socket"
    else if test -S "$SSH_AUTH_SOCK"
        if string match -qr '^/tmp/.*/agent\.[0-9]' -- $SSH_AUTH_SOCK
            ln -snf $SSH_AUTH_SOCK $agent; and set -gx SSH_AUTH_SOCK $agent
        end
    else if test -S $agent
        set -gx SSH_AUTH_SOCK $agent
    else
        echo "no ssh-agent"
    end
end

# OS ごとの設定
switch (uname)
    case Darwin
        set -gx LANG ja_JP.UTF-8 # mac だと C.UTF-8 がない
        alias ls="ls -xFG"
        alias owata="notify-me ｵﾜﾀ '＼(^o^)／'"
    case Linux
        alias ls="ls -xF --color=auto"
        alias pbcopy='xsel --clipboard --input'
        alias bat='batcat'
end

# 環境ごとの設定
test -f $HOME/dotfiles/local/fish.fish; and source $HOME/dotfiles/local/fish.fish
