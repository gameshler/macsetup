#!/bin/sh

# menu: Shell Setup
# desc: zsh, starship prompt and a Nerd Font

. "$COMMON_SCRIPT"

backup_config() {
    printf "%b\n" "Backing up existing Zsh configuration..."

    if [ -f "$HOME/.zshrc" ] && [ ! -f "$HOME/.zshrc.bak" ]; then
        cp "$HOME/.zshrc" "$HOME/.zshrc.bak"
        printf "%b\n" "Backed up ~/.zshrc to ~/.zshrc.bak"
    fi

    if [ -d "$HOME/.config/zsh" ] && [ ! -d "$HOME/.config/zsh.bak" ]; then
        cp -r "$HOME/.config/zsh" "$HOME/.config/zsh.bak"
        printf "%b\n" "Backed up ~/.config/zsh to ~/.config/zsh.bak"
    fi
}

install_depend() {
    printf "%b\n" "Installing dependencies..."

    DEPENDENCIES="zsh-autocomplete bat tree multitail fastfetch unzip fontconfig starship fzf"

    # shellcheck disable=SC2086
    install_packages $DEPENDENCIES

    install_casks "font-fira-code-nerd-font"

    if [ -f "$HOME/.fzf/install" ]; then
        "$HOME/.fzf/install" --all
    fi
}

setup_zsh() {
    printf "%b\n" "Setting up Zsh configuration..."

    mkdir -p "$HOME/.config"
    mkdir -p "$HOME/.local/share/zsh"
    
    if [ -f "$DOT_FILES/starship.toml" ]; then
        cp "$DOT_FILES/starship.toml" "$HOME/.config/starship.toml"
        printf "%b\n" "Installed starship config."
    else
        printf "%b\n" "Warning: starship.toml not found, skipping."
    fi

    if [ -f "$DOT_FILES/.zshrc" ]; then
        cp "$DOT_FILES/.zshrc" "$HOME/.zshrc"
        printf "%b\n" "Installed .zshrc"
    else
        printf "%b\n" "Error: .zshrc not found in $DOT_FILES"
        exit 1
    fi

    printf "%b\n" ""
    printf "%b\n" "Zsh configuration complete."
    printf "%b\n" "Restart your shell or run:"
    printf "%b\n" "source ~/.zshrc"
}

backup_config
install_depend
setup_zsh
