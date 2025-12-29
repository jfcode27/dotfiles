#!/bin/bash

# Script de instalación de dotfiles
# Crea symlinks desde ~/dotfiles a las ubicaciones apropiadas

set -e

echo "🚀 Instalando dotfiles..."

# Directorio de dotfiles
DOTFILES_DIR="$HOME/dotfiles"
BACKUP_DIR="$HOME/dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

# Función para crear backup si el archivo existe
backup_if_exists() {
    if [ -e "$1" ]; then
        echo "  📦 Backing up $1"
        mkdir -p "$BACKUP_DIR"
        cp -r "$1" "$BACKUP_DIR/"
    fi
}

# Función para crear symlink
create_symlink() {
    local source="$1"
    local target="$2"

    if [ -e "$target" ] || [ -L "$target" ]; then
        backup_if_exists "$target"
        rm -rf "$target"
    fi

    mkdir -p "$(dirname "$target")"
    ln -s "$source" "$target"
    echo "  ✅ Linked $target -> $source"
}

echo ""
echo "📝 Shell configurations..."
create_symlink "$DOTFILES_DIR/shell/.zshrc" "$HOME/.zshrc"
create_symlink "$DOTFILES_DIR/shell/.p10k.zsh" "$HOME/.p10k.zsh"

echo ""
echo "✏️  Editor configurations..."
create_symlink "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
create_symlink "$DOTFILES_DIR/zed" "$HOME/.config/zed"

echo ""
echo "🛠️  Tool configurations..."
create_symlink "$DOTFILES_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"
create_symlink "$DOTFILES_DIR/aerospace/.aerospace.toml" "$HOME/.aerospace.toml"
create_symlink "$DOTFILES_DIR/karabiner" "$HOME/.config/karabiner"
create_symlink "$DOTFILES_DIR/zellij" "$HOME/.config/zellij"

echo ""
if [ -d "$BACKUP_DIR" ]; then
    echo "📦 Backups guardados en: $BACKUP_DIR"
fi

echo ""
echo "✨ ¡Instalación completada!"
echo ""
echo "💡 Próximos pasos:"
echo "   1. Reinicia tu terminal o ejecuta: source ~/.zshrc"
echo "   2. Los archivos originales están respaldados en: $BACKUP_DIR"
