# dotfiles

macOS / Ubuntu（WSL を含む）用の dotfiles。[chezmoi](https://www.chezmoi.io/) で管理。

## Setup

```sh
# Ubuntu: sudo apt update && sudo apt install -y git curl
git clone https://github.com/nakanishi1337/dotfiles.git ~/mymy/dotfiles
~/mymy/dotfiles/install.sh
```

`install.sh` は chezmoi を導入し、`chezmoi init --apply` でパッケージの導入と設定の配置を行う。

共有マシン向けの軽量版（tmux、lazygit、unzip のみ。dotfiles は配置しない）:

```sh
git clone https://github.com/nakanishi1337/dotfiles.git
cd dotfiles && ./install-edge.sh
```

## Contents

| 対象 | ソース | macOS | Ubuntu |
|---|---|:-:|:-:|
| zsh | `home/dot_zshrc` | ✓ | |
| bash | `home/dot_bashrc` | ✓ | ✓ |
| profile | `home/dot_profile` | | ✓ |
| Git | `home/dot_gitconfig` | ✓ | ✓ |
| Neovim (AstroNvim) | `home/dot_config/nvim/` | ✓ | ✓ |
| tmux | `home/dot_tmux.conf` | | ✓ |
| Ghostty | `home/dot_config/ghostty/` | ✓ | |
| cmux | `home/dot_config/cmux/` | ✓ | |
| パッケージ | `Brewfile` | ✓ | |
| パッケージ | `home/.chezmoiscripts/*-linux.sh.tmpl` | | ✓ |

- `mode = "symlink"` のため、`home/` の変更は即時反映される（テンプレートと実行ファイルを除く）。
- OS ごとの除外は `home/.chezmoiignore`。
- `.chezmoiscripts/` は内容が変わったときに `chezmoi apply` で再実行される。

## Usage

```sh
chezmoi diff                      # 差分を確認
chezmoi apply                     # 適用
chezmoi add ~/.config/foo/bar     # 管理対象に追加
```
