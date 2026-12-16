if status is-interactive
    # No greeting
    function fish_greeting
    end

    # Simple prompt I made
    function fish_prompt
        set -l last_status $status
        echo -s (set_color green)"["$USER"@"(prompt_hostname)" "(prompt_pwd)"]" (set_color red)"["$last_status"]" (set_color purple)"<"$CMD_DURATION"ms>" (set_color blue)(fish_git_prompt) (set_color --reset)
        echo -n "\$ "
    end

    # I prefer C-y for completion, like in Neovim
    bind ctrl-f false
    bind ctrl-y accept-autosuggestion

    set VISUAL "nvim"
    export VISUAL
    set PATH "$HOME/.local/bin:$PATH"

    abbr --add vi nvim
    abbr --add dn d n
    abbr --add dc d c
    abbr --add dr d r
end
