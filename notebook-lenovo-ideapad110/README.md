# Notebook: Lenovo IdeaPad 110 (110-15IBR)

Versão bem leve das minhas configs do Omarchy. Só tem o que muda em relação ao PC.

Celeron N3060 (2 núcleos), 4 GB de RAM DDR3, SSD de 120 GB, tela 1366x768.

## Diferenças para o PC

- Sem animações, blur, sombras, protetor de tela, intros e fundos em vídeo.
- Sem dock, ditado, web apps, Game Vibes, Neovim, Docker, Postgres, pgAdmin e ferramentas de dev.
- Só o foot como terminal.
- Mesmos plugins da barra, com o system-stats a cada 5s e o Omaplug sem busca automática de updates.
- Terminal (`foot.ini`), gerenciador de arquivos e VS Code (`looknfeel.lua`) transparentes, sem blur.
- Mouse e touchpad sem aceleração.
- Botão de desligar na barra (`ares.shutdown`), que abre o menu do sistema.
- Botão do menu em forma de O (`ares.o`) e prompt com usuário, pasta e git (`starship.toml`).
- `fastfetch` com um O animado nas cores do tema (`local/bin/omarchy-o`).
- Firefox ajustado para gastar menos RAM (`firefox/user.js`).
- Monitor no padrão do Omarchy. Tema `wallhaven-3z2med`, com o wallpaper reduzido para o tamanho da tela.
- Spotify nativo e VS Code como editor do git.

## Restaurar

Dentro desta pasta:

```bash
cp -r config/. ~/.config/
cp -r ../config/omarchy/themes/wallhaven-3z2med ~/.config/omarchy/themes/
cp ../home/XCompose ~/.XCompose
mkdir -p ~/.local/bin && cp local/bin/* ~/.local/bin/
echo 'fastfetch() { if (( $# == 0 )); then omarchy-o; else command fastfetch "$@"; fi; }' >> ~/.bashrc
while read -r id url; do git clone "$url" ~/.config/omarchy/plugins/"$id"; done < plugins.txt

omarchy pkg drop $(cat pacotes-removidos.txt)
omarchy webapp remove all
rm -f ~/.local/share/applications/"Game Vibes.desktop"
rm -rf ~/.config/{alacritty,kitty,ghostty,nvim}
sed -i '0,/^\[Desktop Entry\]/s//[Desktop Entry]\nNoDisplay=true/' ~/.local/share/applications/foot.desktop
omarchy pkg add ttf-cascadia-mono-nerd visual-studio-code-bin spotify

omarchy default browser firefox
omarchy font set "CaskaydiaMono Nerd Font Mono"
magick ../config/omarchy/themes/wallhaven-3z2med/backgrounds/wallhaven-3z2med.jpg -resize '1366x768^' \
  ~/.config/omarchy/themes/wallhaven-3z2med/backgrounds/wallhaven-3z2med.jpg
omarchy theme set wallhaven-3z2med
git config --global core.editor "code --wait"

omarchy toggle animations off
omarchy theme bg intro disable
omarchy toggle screensaver   # alterna: rodar uma vez só
systemctl --user disable --now owed.service

# Abrir o Firefox uma vez antes, para o perfil existir
cp firefox/user.js ~/.config/mozilla/firefox/*.default-release/
hyprctl reload
```
