# Dotfiles

My personal configuration files for macOS.

## Contents

- **Shell**: Zsh configuration with Powerlevel10k
  - `.zshrc`
  - `.p10k.zsh`

- **Editors**:
  - Neovim
  - Zed

- **Tools**:
  - Tmux
  - Aerospace (window manager)
  - Karabiner (keyboard customization)
  - Zellij (terminal workspace)

## Installation

### Fresh Installation

```bash
# Clone the repository
git clone <your-repo-url> ~/dotfiles

# Run the installation script
cd ~/dotfiles
./install.sh
```

### Updating Configurations

If you make changes to your configurations, update the repository:

```bash
cd ~/dotfiles
git add .
git commit -m "Update configurations"
git push
```

## Structure

```
dotfiles/
├── shell/          # Shell configurations
│   ├── .zshrc
│   └── .p10k.zsh
├── nvim/           # Neovim configuration
├── zed/            # Zed configuration
├── tmux/           # Tmux configuration
│   └── .tmux.conf
├── aerospace/      # Aerospace configuration
│   └── .aerospace.toml
├── karabiner/      # Karabiner configuration
├── zellij/         # Zellij configuration
├── install.sh      # Installation script
└── README.md       # This file
```

## Notes

- The `install.sh` script automatically creates backups of your existing files
- Files are linked using symlinks, so any changes are automatically reflected in the repository
- Backups are saved to `~/dotfiles_backup_<timestamp>`

## Requirements

- Git
- Zsh
- Homebrew (recommended for installing tools)

### Recommended Tools

```bash
# Install tools via Homebrew
brew install neovim tmux
brew install --cask zed karabiner-elements aerospace zellij
```
