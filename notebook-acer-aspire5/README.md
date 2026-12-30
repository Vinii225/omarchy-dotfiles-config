# Notebook: Acer Aspire 5 (A515-54)

Versão leve das minhas configs do Omarchy, para levar para a faculdade. Só tem o que muda em relação ao padrão.

Intel Comet Lake com vídeo UHD, 8 GB de RAM DDR4, SSD de 240 GB, tela 1080p.

## Diferenças para o PC

- Sem animações, blur, sombras, protetor de tela, intros e fundos em vídeo.
- Sem dock, ditado, web apps, Game Vibes, LocalSend, Docker, Postgres, pgAdmin e ferramentas de dev.
- Mesmos plugins da barra, com o system-stats a cada 5s e o Omaplug sem busca automática de updates.
- Botão de desligar na barra (`ares.shutdown`), que abre o menu do sistema.
- Botão do menu com o elmo de Ares (`ares.o`) e prompt com usuário, pasta e git (`starship.toml`).
- `fastfetch` com o elmo de Ares animado nas cores do tema (`local/bin/ares-fetch`).
- 8 áreas de trabalho sempre na barra (`hyprland.lua`).
- Mouse e touchpad sem aceleração (`input.lua`).
- Terminal (`foot.ini`), gerenciador de arquivos e VS Code (`looknfeel.lua`) transparentes, sem blur.
- Terminal abre com fish: cores e sugestões ao digitar (`fish/config.fish`). O bash continua como shell do sistema.
- Economia de energia automática na bateria.
- Firefox descarrega abas quando falta RAM (`firefox/user.js`).
- Spotify e Discord nativos (`Super + Shift + M` e `Super + Shift + D`).
- Mesma fonte do PC (CaskaydiaMono), mas em tamanho 9, porque a tela usa escala 1,5.
- VS Code como editor padrão e do git, com o tema que o Omarchy gera, sem extensão nem internet (`hooks/theme-set.d/30-vscode-theme`) e menos extensões que o PC.
- Tema Vantablack.

## Restaurar

Dentro desta pasta:

```bash
cp -r config/. ~/.config/
mkdir -p ~/.local/bin && cp local/bin/* ~/.local/bin/
echo 'fastfetch() { if (( $# == 0 )); then ares-fetch; else command fastfetch "$@"; fi; }' >> ~/.bashrc
while read -r id url; do git clone "$url" ~/.config/omarchy/plugins/"$id"; done < plugins.txt

sudo systemctl disable --now docker.socket docker.service cups.path cups.socket cups.service
omarchy pkg drop $(cat pacotes-removidos.txt)
omarchy webapp remove all
rm -f ~/.local/share/applications/"Game Vibes.desktop"
sudo ufw delete allow 53317/tcp
sudo ufw delete allow 53317/udp
omarchy pkg add ttf-cascadia-mono-nerd visual-studio-code-bin spotify discord fish

omarchy default browser firefox
omarchy default editor code
omarchy font set "CaskaydiaMono Nerd Font Mono"
git config --global core.editor "code --wait"

omarchy toggle animations off
omarchy toggle skip-vscode-theme-changes on
omarchy theme bg intro disable
omarchy toggle screensaver   # alterna: rodar uma vez só
systemctl --user disable --now owed.service
omarchy powerprofiles set battery power-saver
omarchy powerprofiles set autodetect

# Abrir o Firefox uma vez antes, para o perfil existir
cp firefox/user.js ~/.config/mozilla/firefox/*.default-release/
hyprctl reload
```
