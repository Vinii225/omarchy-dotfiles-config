# Notebook: Acer Aspire 5 (A515-54)

Versão leve das minhas configs do Omarchy. Só tem o que muda em relação ao padrão.

Intel Comet Lake com vídeo UHD, 8 GB de RAM DDR4, SSD de 240 GB, tela 1080p.

## Diferenças para o PC

- Sem animações, blur e sombras.
- Sem plugins de terceiros na barra, Docker, Postgres e pgAdmin.
- `Super + Shift + M` abre o Spotify no Firefox, porque os web apps do Omarchy precisam de um navegador Chromium.
- Monitor e terminal (foot) ficam no padrão do Omarchy.
- Mesma fonte do PC (CaskaydiaMono), mas em tamanho 9, porque a tela usa escala 1,5.
- VS Code como editor padrão e do git.

## Restaurar

Dentro desta pasta:

```bash
cp -r config/. ~/.config/
omarchy default browser firefox
omarchy pkg add ttf-cascadia-mono-nerd
omarchy font set "CaskaydiaMono Nerd Font Mono"
omarchy install editor vscode
omarchy default editor code
git config --global core.editor "code --wait"
omarchy toggle animations off
sudo systemctl disable --now docker.socket docker.service cups.path cups.socket cups.service
sudo pacman -Rns $(cat pacotes-removidos.txt)
hyprctl reload
```
