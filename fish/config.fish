if status is-interactive
    # Commands to run in interactive sessions can go here
    # Disable the default welcome message
    set -g fish_greeting ""

    # Run Fastfetch on startup
    fastfetch --pipe false

    # Enable Vim Keybindings
    fish_vi_key_bindings

    # ==========================================
    # Aliases
    # ==========================================
    alias ls='ls -1 --color'
    alias llm='koboldcpp --config /mnt/VAULT/Softwares/llms/models/st_launch-settings.kcpps'
    alias st='bash /mnt/VAULT/Softwares/llms/SillyTavern/start.sh'
    alias sd='bash /mnt/VAULT/Softwares/llms/stable-diffusion-webui/webui.sh'
    alias n='nohup wlsunset -t 3000 -T 4000 &'
    alias nk='killall wlsunset'
    alias w='nohup waybar &'
    alias wk='killall waybar'
    alias cli='cd ~/env/'
    alias ef='nvim ~/.config/fish/config.fish'
    alias axel='axel -n 10'
    # AI & LLM aliases
    alias deepseek='koboldcpp --config ~/Softwares/llms/models/deepseek.kcpps'
    alias vrm='bash /mnt//Softwares/llms/MateEngineX/launch.sh'
    alias agent='npx stdio-to-ws "npx @google/gemini-cli --experimental-acp" --port 3019'

    # Project & Environment execution
    alias ody='cd ~/Projects/; uv run python -m uvicorn app:app --host 127.0.0.1 --port 7000'
    alias mn='cd ~/ml_proj/; uv run marimo new;'
    alias jn="cd ~/rl_projects/rl_algos/; uv run jupyter notebook"
    alias davinci="env LD_PRELOAD=/usr/lib/libtbbmalloc.so.2 __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia /opt/resolve/bin/resolve"

    alias yta="yt-dlp -f 'bestaudio'"
    alias ytv="yt-dlp -f 'bestvideo'"
    alias yt="yt-dlp -f 'bestaudio+bestvideo'"
    # ==========================================
    # Custom Functions
    # ==========================================

    # Video Clipping Tool
    function clip
        set input $argv[1]
        set start $argv[2]
        set end $argv[3]
        set output $argv[4]

        if test -z "$output"
            set output "clip.mp4"
        end

        ffmpeg -ss $start -to $end -i $input \
            -c:v libx264 -crf 18 -preset medium \
            -c:a aac \
            $output
    end

    # Yazi Wrapper (Changes directory to yazi's exit path)
    function y
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        yazi $argv --cwd-file=$tmp
        if set cwd (cat -- $tmp); and test -n "$cwd"; and test "$cwd" != "$PWD"
            builtin cd -- $cwd
        end
        rm -f -- $tmp
    end

    # ==========================================
    # Shell Integrations
    # ==========================================
    zoxide init --cmd cd fish | source

end
