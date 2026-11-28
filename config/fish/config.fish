set fish_greeting ""
set PATH "$HOME/.local/bin:$PATH"
set -g fish_transient_prompt 1

fish_theme
fish_aliases
clear & fastfetch

function batman
    man $argv[1] | bat -plman --theme 'TwoDark'
end
