#!/usr/bin/env bash
#
# Instala a configuração de git no $HOME, com backup do que já existia.
# Uso:  ./install.sh
#
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

install_file() {
	local src="$DIR/$1"
	local dest="$HOME/$2"

	if [[ ! -f "$src" ]]; then
		echo "ERRO: não encontrei $src" >&2
		exit 1
	fi

	if [[ -e "$dest" ]]; then
		mv "$dest" "$dest.backup-$STAMP"
		echo "  backup: $dest.backup-$STAMP"
	fi

	cp "$src" "$dest"
	echo "  ok:     $dest"
}

echo "Instalando configuração de git em $HOME"
install_file gitconfig        .gitconfig
install_file gitignore_global .gitignore_global

echo
echo "Validando..."
git config --list >/dev/null && echo "  ok:     o git leu a configuração sem erro"

email="$(git config --global --get user.email || true)"
if [[ -z "$email" || "$email" == *"EMPRESA.COM"* ]]; then
	echo
	echo "FALTA PREENCHER a identidade:"
	echo "  git config --global user.email \"seu.email@empresa.com\""
	echo "  git config --global user.name  \"Seu Nome Completo\""
else
	echo "  ok:     identidade = $(git config --global --get user.name) <$email>"
fi

echo
echo "Pronto. Confira tudo com:  git config --list --show-origin"
