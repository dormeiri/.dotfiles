#!/bin/bash

set -e

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install zsh git gh stow
chsh -s $(which zsh)

gh auth login
gh repo clone dormeiri/.dotfiles ~/.dotfiles

touch ~/.credentials
touch ~/.hushlogin

cd ~/.dotfiles
# Real dir, so stow links mygh into it instead of folding ~/.local into this repo.
mkdir -p ~/.local/bin
stow --ignore='^\.ai$' .
# Real skills dirs, so stow links each skill and flow's install.sh can add its own next to them.
mkdir -p ~/.claude/skills ~/.claude-personal/skills ~/.cursor/skills
stow .ai -t ~/.claude
stow .ai -t ~/.claude-personal
stow .ai -t ~/.cursor

source ~/.zprofile
yolo

brew install \
    ghostty \
    fd \
    ripgrep \
    nvm \
    neovim \
    pyenv \
    tmux \
    fzf \
    yazi \
    yarn \
    gcalcli \
    zoxide \
    zsh-autosuggestions \
    zsh-vi-mode \
    f1bonacc1/tap/process-compose \
    gum \
    flyctl \
    awscli \
    docker \
    helm \
    htop \
    imagemagick \
    jqp \
    make \
    opencode \
    parallel \
    tree \
    rtk \
    oven-sh/bun/bun \
    glow

gh repo clone dormeiri/flow ~/dev/dormeiri/flow
~/dev/dormeiri/flow/install.sh
# flow's config names Port internals, so it lives outside this repo; fill it in from flow's config.example.json.
[ -f ~/.config/flow/config.json ] || ~/dev/dormeiri/flow/src/main.ts config

bunx skills add addyosmani/clarity -g -a claude-code cursor -y
# The claude-code agent links into $CLAUDE_CONFIG_DIR, so a second pass covers the claude-personal profile.
CLAUDE_CONFIG_DIR=~/.claude-personal bunx skills add addyosmani/clarity -g -a claude-code -y

git clone https://github.com/Aloxaf/fzf-tab ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/fzf-tab

gh extension install dlvhdr/gh-dash

curl -fsSL https://get.jetify.com/devbox | bash

echo "👉🏻👉🏻👉🏻👉🏻👉🏻 After you install Cursor/Claude, initialize RTK and Caveman 🗿"

echo "✨ Setup complete! Restart your terminal to apply changes"
