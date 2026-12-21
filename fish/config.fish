# --- PATH ---
# fish_add_path automatically deduplicates and prepends to PATH
fish_add_path /usr/local/bin
# uv
fish_add_path $HOME/.local/bin
# homebrew
fish_add_path /opt/homebrew/bin
# pixi
fish_add_path /Users/sikai/.pixi/bin

# --- Interactive-only setup ---
if status is-interactive
    starship init fish | source
    # --- Conda ---
    if test -f /Users/sikai/miniforge3/bin/conda
        eval /Users/sikai/miniforge3/bin/conda "shell.fish" hook $argv | source
    else
        if test -f "/Users/sikai/miniforge3/etc/fish/conf.d/conda.fish"
            source "/Users/sikai/miniforge3/etc/fish/conf.d/conda.fish"
        else
            fish_add_path /Users/sikai/miniforge3/bin
        end
    end

    # --- Mamba ---
    set -gx MAMBA_EXE /Users/sikai/miniforge3/bin/mamba
    set -gx MAMBA_ROOT_PREFIX /Users/sikai/miniforge3
    if test -f $MAMBA_EXE
        $MAMBA_EXE shell hook --shell fish --root-prefix $MAMBA_ROOT_PREFIX | source
    else
        alias mamba $MAMBA_EXE
    end

    if test "$TERM" = dumb
        return
    end

    set -g fish_greeting
    set -g fish_color_command green

    # Prompt & navigation
    zoxide init fish | source
    # starship init fish | source
    fzf --fish | source

    # Broot launcher (run `broot --install` once to generate the fish version)
    if test -f $HOME/.config/broot/launcher/fish/br.fish
        source $HOME/.config/broot/launcher/fish/br.fish
    end

    # Yazi wrapper (changes directory on exit)
    function y
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        yazi $argv --cwd-file="$tmp"
        if set cwd (command cat -- "$tmp"); and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
            builtin cd -- "$cwd"
        end
        rm -f -- "$tmp"
    end

    # Aliases
    alias lg lazygit
    alias l 'eza --oneline --icons=always'
    alias ls 'eza --icons=always'
    alias ll 'eza --long --icons=always --header'
    alias la 'eza --oneline --all --icons=always'
    alias lla 'eza --long --all --icons=always --header'
    alias tree 'eza --tree --level 1'
end
