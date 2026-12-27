# dotfiles

macOS / Ubuntu（WSL を含む）用の dotfiles。[chezmoi](https://www.chezmoi.io/) で管理。

## Setup

```sh
# Ubuntu: sudo apt update && sudo apt install -y git curl
git clone https://github.com/nakanishi1337/dotfiles.git ~/mymy/dotfiles
~/mymy/dotfiles/install.sh
```

`install.sh` は chezmoi を導入し、`chezmoi init --apply` でパッケージの導入と設定の配置を行う。

共有マシン向けの軽量版（Ubuntu。パッケージは tmux、lazygit、unzip、fzf、ripgrep、jq、btop、bat、fd のみ。Neovim の設定は配置しない）は、自分のユーザーで `--edge` を付けて実行する:

```sh
~/mymy/dotfiles/install.sh --edge
```

軽量版かどうかは `~/.config/chezmoi/chezmoi.toml` の `edge` に残り、次からは `chezmoi apply` だけでよい。

## Contents

| 対象 | ソース | macOS | Ubuntu | Ubuntu（軽量版） |
|---|---|:-:|:-:|:-:|
| zsh | `home/dot_zshrc`、`home/dot_zprofile` | ✓ | | |
| bash | `home/dot_bashrc` | ✓ | ✓ | ✓ |
| profile | `home/dot_profile` | | ✓ | ✓ |
| Git | `home/dot_gitconfig`、`home/dot_config/git/` | ✓ | ✓ | ✓ |
| Neovim (AstroNvim) | `home/dot_config/nvim/` | ✓ | ✓ | |
| tmux | `home/dot_tmux.conf` | | ✓ | ✓ |
| Ghostty | `home/dot_config/ghostty/` | ✓ | | |
| cmux | `home/dot_config/cmux/` | ✓ | | |
| パッケージ | `Brewfile` | ✓ | | |
| パッケージ | `home/.chezmoiscripts/*-linux.sh.tmpl` | | ✓ | |
| パッケージ | `home/.chezmoiscripts/*-edge.sh.tmpl` | | | ✓ |

- `mode = "symlink"` のため、`home/` の変更は即時反映される（テンプレートと実行ファイルを除く）。
- OS ごとの除外は `home/.chezmoiignore`。
- `.chezmoiscripts/` は内容が変わったときに `chezmoi apply` で再実行される。

## Usage

```sh
chezmoi diff                      # 差分を確認
chezmoi apply                     # 適用
chezmoi add ~/.config/foo/bar     # 管理対象に追加
```
