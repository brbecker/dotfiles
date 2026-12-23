# Setup

## MacOS

1. Install [Homebrew](https://brew.sh/)
  - `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`


- Run these commands in your terminal to add Homebrew to your PATH:
    ```
    echo >> /Users/bbecke01/.zprofile
    echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> /Users/bbecke01/.zprofile
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
    ```

2. Install [chezmoi](https://www.chezmoi.io/)
  - `brew install chezmoi`

3. Initialize chezmoi from my github dotfiles repo
  - `chezmoi init brbecker [--apply]`

## WSL2 Ubuntu

1. Install [chezmoi](https://www.chezmoi.io/)
  - `sudo snap install chezmoi --classic`

2. Initialize chezmoi from my github dotfiles repo
  - `chezmoi init brbecker [--apply]`

## Linux (without root)

1. Install [chezmoi](https://www.chezmoi.io/)
  - `sh -c "$(curl -fsLS https://get.chezmoi.io)" -- -b $HOME/.local/bin`

2. Initialize chezmoi from my github dotfiles repo
  - `chezmoi init brbecker [--apply]`

## Windows

Nothing is applied on Windows yet. Existing dotfiles and install scripts are
for Linux and macOS, and `.chezmoiignore.tmpl` skips them on Windows. Add new
Unix-only targets to the list there. Remove an entry to start managing that
target on Windows.

## Machine roles

Run `chezmoi init` in an existing checkout to refresh roles after changing
the rules in `.chezmoi.yaml.tmpl`. Check them before running `chezmoi apply`.

```sh
chezmoi execute-template '{{ .roles | toJson }}'
```

| Machine | Roles |
| --- | --- |
| MacBook G0WLQLP7N6 | work, macbook |
| Windows BSCPV3347858404 | work, parallels |
| Ubuntu WSL1 | work, wsl, wsl1 |
| RHEL uapp5155s | work, rhel |
| Ubuntu WSL2 | home, wsl, wsl2 |
| Ubuntu k8scp1, k8scp2, k8scp3 | home, kubernetes |

Ubuntu kernel releases containing `microsoft-standard` indicate WSL2.
Other releases containing `microsoft` are treated as WSL1. Check the rules
before using a custom kernel or adding machines with different roles.

Unmatched systems get an empty list.

Use `{{ if has "work" .roles }}…{{ end }}` for shared work settings.
Keep OS checks for platform-specific commands and paths.

## TODO:

- Populate SSH private keys from sources other than KeePass (e.g. Bitwarden)
