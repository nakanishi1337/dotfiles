# dotfiles

**新しいマシンを、いつもの使い心地にする**ための個人の設定ファイルです。macOS と Ubuntu（WSL を含む）に対応し、[chezmoi](https://www.chezmoi.io/) で管理しています。

## セットアップ

Ubuntu では、先に `sudo apt update && sudo apt install -y git curl` を実行します。

```sh
git clone https://github.com/nakanishi1337/dotfiles.git ~/mymy/dotfiles
~/mymy/dotfiles/install.sh
```

必要なツールの導入と、設定ファイルの配置まで行います。

<details>
<summary>共有のマシンで、最小限のツールだけを入れる場合</summary>

tmux、lazygit、unzip だけを入れます。個人の設定は置きません。

```sh
sudo apt update && sudo apt install -y git
git clone https://github.com/nakanishi1337/dotfiles.git
cd dotfiles && ./install-edge.sh
```

</details>

## 入っているもの

| 対象 | ファイル（`home/` の中） | macOS | Ubuntu |
|---|---|:-:|:-:|
| シェル（zsh） | `dot_zshrc` | ○ | |
| シェル（bash） | `dot_bashrc` | ○ | ○ |
| ログイン時の設定 | `dot_profile` | | ○ |
| Git | `dot_gitconfig` | ○ | ○ |
| Neovim（AstroNvim） | `dot_config/nvim/` | ○ | ○ |
| tmux | `dot_tmux.conf` | | ○ |
| Ghostty、cmux | `dot_config/ghostty/`、`dot_config/cmux/` | ○ | |
| ツールの一覧 | macOS は `Brewfile`、Ubuntu は `.chezmoiscripts/` | ○ | ○ |

## ふだんの使い方

```mermaid
flowchart LR
    edit["home/ のファイルを直す"] --> link["ホームにすぐ反映<br>（リンクなので）"]
    edit --> push["コミットして push"]
    push --> other["ほかのマシンで<br>git pull と chezmoi apply"]
```

| やりたいこと | 方法 |
|---|---|
| 設定を直す | `home/` のファイルを直す |
| 違いを確かめる | `chezmoi diff` |
| 配り直す、ツールを入れる | `chezmoi apply` |
| 新しいファイルを加える | `chezmoi add ~/.config/foo/bar` |
| 片方の OS だけに配る | `home/.chezmoiignore` に書く |

このリポジトリは公開しています。秘密の値や、特定のサーバーの情報は入れません。
