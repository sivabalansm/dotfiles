#! /bin/bash
# homebrew & apps
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
/opt/homebrew/bin/brew install fish wezterm zoxide yazi tmux watch opencode sketchybar node neovim htop fzf chezmoi

# chezmoi
/opt/homebrew/bin/chezmoi init sivabalansm --apply

# chsh
fish_shell_path="/opt/homebrew/bin/fish"
sudo sh -c "echo $fish_shell_path >> /etc/shells"
chsh -s $fish_shell_path

# rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

