#!/usr/bin/env bash
# ============================================================================
#  Instalador de Neovim + dependencias para Ubuntu / WSL  (no requiere sudo)
#  Uso:  bash install.sh
#  - Instala en ~/.local/bin: nvim, rg (ripgrep), fd, tree-sitter, lazygit, win32yank.exe
#  - Enlaza esta carpeta como ~/.config/nvim
# ============================================================================
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN="$HOME/.local/bin"
OPT="$HOME/.local/opt"
mkdir -p "$BIN" "$OPT" "$HOME/.config"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

for cmd in git curl tar unzip make gcc node npm; do
  command -v "$cmd" >/dev/null || echo "AVISO: falta '$cmd' (instalalo con: sudo apt install $cmd)"
done

# URL del asset de la ultima release de un repo de GitHub que coincida con una regex
gh_asset() {
  curl -fsSL "https://api.github.com/repos/$1/releases/latest" |
    grep -oE '"browser_download_url": *"[^"]+"' | cut -d'"' -f4 | grep -E "$2" | head -1
}

echo "==> Neovim"
curl -fsSL "$(gh_asset neovim/neovim 'nvim-linux-x86_64\.tar\.gz$')" -o "$TMP/nvim.tgz"
rm -rf "$OPT/nvim-linux-x86_64"
tar -xzf "$TMP/nvim.tgz" -C "$OPT"
ln -sf "$OPT/nvim-linux-x86_64/bin/nvim" "$BIN/nvim"

echo "==> ripgrep (busqueda de texto para Telescope)"
curl -fsSL "$(gh_asset BurntSushi/ripgrep 'x86_64-unknown-linux-musl\.tar\.gz$')" -o "$TMP/rg.tgz"
mkdir "$TMP/rg" && tar -xzf "$TMP/rg.tgz" -C "$TMP/rg"
install -m755 "$(find "$TMP/rg" -type f -name rg)" "$BIN/rg"

echo "==> fd (busqueda de archivos para Telescope)"
curl -fsSL "$(gh_asset sharkdp/fd 'x86_64-unknown-linux-musl\.tar\.gz$')" -o "$TMP/fd.tgz"
mkdir "$TMP/fd" && tar -xzf "$TMP/fd.tgz" -C "$TMP/fd"
install -m755 "$(find "$TMP/fd" -type f -name fd)" "$BIN/fd"

echo "==> tree-sitter CLI (compila los parsers de sintaxis)"
curl -fsSL "$(gh_asset tree-sitter/tree-sitter 'tree-sitter-linux-x64\.gz$')" -o "$TMP/ts.gz"
gunzip "$TMP/ts.gz" && install -m755 "$TMP/ts" "$BIN/tree-sitter"

echo "==> lazygit (interfaz de git en terminal)"
curl -fsSL "$(gh_asset jesseduffield/lazygit '[Ll]inux_x86_64\.tar\.gz$')" -o "$TMP/lg.tgz"
mkdir "$TMP/lg" && tar -xzf "$TMP/lg.tgz" -C "$TMP/lg"
install -m755 "$TMP/lg/lazygit" "$BIN/lazygit"

if grep -qi microsoft /proc/version 2>/dev/null; then
  echo "==> win32yank (portapapeles compartido WSL <-> Windows)"
  curl -fsSL "$(gh_asset equalsraf/win32yank 'win32yank-x64\.zip$')" -o "$TMP/wy.zip"
  mkdir "$TMP/wy" && unzip -q "$TMP/wy.zip" -d "$TMP/wy"
  install -m755 "$TMP/wy/win32yank.exe" "$BIN/win32yank.exe"
fi

echo "==> Enlazando configuracion en ~/.config/nvim"
if [ -e "$HOME/.config/nvim" ] && [ ! -L "$HOME/.config/nvim" ]; then
  backup="$HOME/.config/nvim.bak.$(date +%Y%m%d%H%M%S)"
  echo "    Ya existia ~/.config/nvim -> respaldo en $backup"
  mv "$HOME/.config/nvim" "$backup"
fi
ln -sfn "$REPO_DIR" "$HOME/.config/nvim"

echo "==> Instalando plugins (puede tardar unos minutos)"
"$BIN/nvim" --headless "+Lazy! sync" +qa

echo "==> Instalando servidores LSP y formateadores con Mason (varios minutos)"
"$BIN/nvim" --headless "+MasonInstall typescript-language-server lua-language-server html-lsp css-lsp json-lsp pyright bash-language-server intelephense prettier stylua black shfmt" +qa ||
  echo "AVISO: algun paquete de Mason fallo; revisalo dentro de nvim con :Mason"

case ":$PATH:" in
  *":$BIN:"*) ;;
  *) echo "AVISO: agrega ~/.local/bin a tu PATH:  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zshrc" ;;
esac

echo
"$BIN/nvim" --version | head -1
echo "Listo. Abre Neovim con: nvim"
echo "La primera vez se descargan los servidores LSP y parsers en segundo plano (ver :Mason)."
