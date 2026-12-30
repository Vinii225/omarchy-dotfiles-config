# Only the terminal opens fish (shell=fish in foot.ini). Bash stays the login
# shell, so Omarchy's own scripts are not affected.
status is-interactive; or exit

set -g fish_greeting

# Same environment Omarchy gives bash
set -q EDITOR; or set -gx EDITOR "omarchy-launch-editor --inline"
set -gx SUDO_EDITOR $EDITOR
set -q BROWSER; or set -gx BROWSER omarchy-launch-browser
set -gx BAT_THEME ansi
set -gx MANROFFOPT -c
set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"

# The terminal's own colors, so typing follows the Omarchy theme
set -g fish_color_normal normal
set -g fish_color_command blue --bold
set -g fish_color_keyword magenta
set -g fish_color_param normal
set -g fish_color_option cyan
set -g fish_color_quote green
set -g fish_color_redirection yellow
set -g fish_color_end magenta
set -g fish_color_operator yellow
set -g fish_color_escape yellow
set -g fish_color_comment brblack --italics
set -g fish_color_error red
set -g fish_color_valid_path --underline
set -g fish_color_autosuggestion brblack
set -g fish_color_search_match --reverse
set -g fish_pager_color_prefix blue --bold
set -g fish_pager_color_completion normal
set -g fish_pager_color_description brblack
set -g fish_pager_color_selected_background --reverse

# Tools
command -q mise; and mise activate fish | source
command -q starship; and starship init fish | source
command -q zoxide; and zoxide init fish --cmd cd | source
fish_add_path --global --move --path ~/.local/state/omarchy/agent-accounts/bin

# The aliases Omarchy has in bash
if command -q eza
    alias ls 'eza -lh --group-directories-first --icons=auto'
    alias lsa 'ls -a'
    alias lt 'eza --tree --level=2 --long --icons --git'
    alias lta 'lt -a'
end
alias ff "fzf --preview 'bat --style=numbers --color=always {}'"
alias .. 'cd ..'
alias ... 'cd ../..'
alias .... 'cd ../../..'
alias a 'omarchy-agent --inline'
alias t 'tmux attach; or tmux new -s Work'

function cx
    printf '\033[2J\033[3J\033[H'
    claude --permission-mode auto $argv
end

function open
    xdg-open $argv &>/dev/null &
    disown
end

# These expand as you type, so you see the full command
abbr -a g git
abbr -a gcm 'git commit -m'
abbr -a gcam 'git commit -a -m'
abbr -a gcad 'git commit -a --amend'

# fastfetch with the animated helmet
function fastfetch
    if test (count $argv) -eq 0
        ares-fetch
    else
        command fastfetch $argv
    end
end
