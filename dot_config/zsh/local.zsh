# local.zsh

# echo "Loading local.zsh"

# zsh settings
setopt EXTENDED_GLOB
setopt INTERACTIVE_COMMENTS

# Command not found handler for Ubuntu
if [[ -x /usr/lib/command-not-found ]]; then
  command_not_found_handler() {
    /usr/lib/command-not-found -- "$1"
    return $?
  }
fi

# Keychain
  # Add all private keys in ~/.ssh to keychain
if command -v keychain >/dev/null 2>&1; then
  eval $(keychain --eval --agents ssh $(cd ~/.ssh; ls id_*~*.pub))
fi
