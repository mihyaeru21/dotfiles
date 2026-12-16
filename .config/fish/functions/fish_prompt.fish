function fish_prompt
    set -l last_status $status

    # 1 行目: [user@host(ssh):dir](git)
    set_color cyan
    echo -n "["(whoami)"@"(prompt_hostname)
    if set -q SSH_CONNECTION
        set_color magenta
        echo -n "(ssh)"
        set_color cyan
    end
    echo -n ":"(fish_prompt_pwd_dir_length=0 prompt_pwd)"]"
    set_color normal
    __fish_git_prompt "(%s)"
    echo

    # 2 行目: [vi モード][終了ステータス](顔)
    switch $fish_bind_mode
        case default
            set_color yellow
            echo -n "[N]"
        case visual
            set_color yellow
            echo -n "[V]"
        case replace replace_one
            set_color yellow
            echo -n "[R]"
        case '*'
            set_color normal
            echo -n "[I]"
    end

    if test $last_status -eq 0
        set_color green
        echo -n "[$last_status](っ `-' c) "
    else
        set_color red
        echo -n "[$last_status](っ '-` c) "
    end
    set_color normal
end
