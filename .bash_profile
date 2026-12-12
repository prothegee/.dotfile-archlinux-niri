#
# ~/.bash_profile
#

export NEWT_COLORS='
    root=black,black;
    window=black,black;
    border=white,black;
    listbox=white,black;
    label=blue,black;
    checkbox=red,black;
    title=green,black;
    button=white,red;
    actsellistbox=white,red;
    actlistbox=white,gray;
    compactbutton=white,gray;
    actcheckbox=white,blue;
    entry=lightgray,black;
    textbox=blue,black
'

# --------------------------------------------------------- #

rbashrc () {
	. ~/.bashrc;
}

# --------------------------------------------------------- #

_calc() {
    squiid;
}

# --------------------------------------------------------- #

_shutdown() {
    shutdown -h now;
}
_reboot() {
    reboot;
}
_logout() {
    # niri msg action quit;
    # niri msg action quit --skip-confirmation
    echo "NOTE: current niri action quit can't back you login\n    - find alternative";
}

# --------------------------------------------------------- #

# _format_go() {
#     #
# }
# _format_clang() {
#     #
# }
# _format_rust() {
#     #
# }

# --------------------------------------------------------- #

_pacman-search() {
	sudo pacman -Ssq | grep "^$1";
}
_pacman-unused() {
	sudo pacman -Qqtd;
}
_pacman-unused-remove() {
	sudo pacman -Qqtd | sudo pacman -Rsu -;
}

# --------------------------------------------------------- #

# _yay-search() {
# 	yay -Ssq | grep "^$1";
# }
# _yay-unused() {
# 	yay -Qqtd;
# 	yay -Qqtd;
# }
# _yay-unused-remove() {
# 	yay -Qqtd;
# 	yay -Qqtd | yay -Rsu -;
# }

# --------------------------------------------------------- #

_used-ports() {
	sudo lsof -i -P -n | grep LISTEN;
}

# --------------------------------------------------------- #

_eza() {
	if [ -f "/usr/bin/eza" ]; then
		eza $@ --icons
	else
		ls $@
	fi
}

alias ls="_eza"
alias _ls="_eza"

# --------------------------------------------------------- #

_update-desktop-db() {
    update-desktop-database ~/.local/share/applications;
}

# --------------------------------------------------------- #

_react-nextjs-init() {
    npx create-next-app@latest;
}
_vue-init() {
    npm create vue@latest;
}
_angular-init() {
    npx -p @angular/cli@latest ng new;
}
_angular-init-routing() {
    npx -p @angular/cli@latest ng new --routing;
}
_svelte-init() {
    npx sv create;
}

# --------------------------------------------------------- #

# alias kubectl="minikube kubectl --"

# --------------------------------------------------------- #

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/pr/.lmstudio/bin"
# End of LM Studio CLI section

# --------------------------------------------------------- #

_llama-cpp-models() {
    echo "LLMA.CPP MODELS:";
    echo "- ggml-org/gemma-3-1b-it-GGUF";
    echo "- ggml-org/gemma-4-26B-A4B-it-GGUF";
}

_llama-cli-default() {
    llama-cli -hf ggml-org/gemma-3-1b-it-GGUF;
}

# --------------------------------------------------------- #

_niri-pick-cast_window() {
    niri msg action set-dynamic-cast-window --id $(niri msg --json pick-window | jq .id)
}

# --------------------------------------------------------- #

_monitor-hardware() {
    mkdir -p ~/.monitor/monitor-hardware;
    cd ~/.monitor/monitor-hardware || exit 1;
    # echo "$(pwd)";
    sleep 0.5;
    btop;
}
_monitor-gpu() {
    mkdir -p ~/.monitor/monitor-gpu;
    cd ~/.monitor/monitor-gpu || exit 1;
    # echo "$(pwd)";
    sleep 0.5;
    watch -n 0.5 nvidia-smi; 
}

# --------------------------------------------------------- #

_switch-dbrowser() {
    # args:
    # 1. firefox
    # 2. firefox-dev
    # 3. chrome
    # 4. current (show default browser)
    local desktop_file

    case "$1" in
        current)
            echo "current: $(xdg-settings get default-web-browser)";
            return 0;
            ;;
        firefox) desktop_file="firefox.desktop" ;;
        firefox-dev) desktop_file="firefox-developer-edition.desktop" ;;
        chrome) desktop_file="com.google.Chrome.desktop" ;;
        *)
            echo "usage: _switch-dbrowser <firefox|firefox-dev|chrome|current>";
            echo "current: $(xdg-settings get default-web-browser)";
            return 1;
            ;;
    esac

    xdg-settings set default-web-browser "$desktop_file";

    echo "default browser: $(xdg-settings get default-web-browser)";
}

# --------------------------------------------------------- #

_dpsa() {
    docker ps -a --format "table {{.ID}}\t{{.Names}}\t{{.Command}}\t{{.Status}}\t{{.Ports}}"
}

# --------------------------------------------------------- #

_test_hello() {
    echo "Hello, test"
}
. "/home/pr/.deno/env"
source /home/pr/.local/share/bash-completion/completions/deno.bash

# Hermes Agent command
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
