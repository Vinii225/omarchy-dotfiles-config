#!/bin/bash
set -e
cd "$(dirname "$0")"

R="rsync -a --delete --exclude=*.bak.* --exclude=*.sample"

mkdir -p config/omarchy local/share/applications home

$R ~/.config/hypr/ config/hypr/
for f in shell.json shell.toml; do cp ~/.config/omarchy/$f config/omarchy/; done
for d in extensions hooks branding themes; do $R ~/.config/omarchy/$d/ config/omarchy/$d/; done

for d in alacritty foot kitty ghostty btop mise; do $R ~/.config/$d/ config/$d/; done
cp ~/.config/starship.toml config/
mkdir -p config/git && cp ~/.config/git/config config/git/
cp ~/.XCompose home/XCompose

$R --exclude='claude-code-url-handler.desktop' --exclude='unityhub-*.desktop' --exclude='ollama-chat.desktop' --include='*.desktop' --exclude='*' \
  ~/.local/share/applications/ local/share/applications/

mkdir -p local/bin local/share/icons config/systemd/user
for f in pgadmin postgres-up postgres-idle-stop; do cp ~/.local/bin/$f local/bin/; done
cp ~/.local/share/icons/pgadmin.png local/share/icons/
cp ~/.config/systemd/user/postgres-* config/systemd/user/

for d in ~/.config/omarchy/plugins/*/; do
  url=$(git -C "$d" remote get-url origin 2>/dev/null) && echo "$(basename "$d") $url"
done > plugins.txt

echo "Sincronizado. Revise com: git status"
