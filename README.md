# dotfiles

個人の設定ファイル。[chezmoi](https://www.chezmoi.io/) で管理する。

- `home/`: ホームディレクトリに配るもの（chezmoi のソース。`.chezmoiroot` で指定）
  - `dot_zshrc`: macOS のシェル設定
  - `dot_bashrc`, `dot_profile`: Ubuntu（開発用のサーバー・WSL）のシェル設定
  - `dot_gitconfig`: Git の共通設定
  - `dot_tmux.conf`: tmux（Ubuntu）
  - `dot_config/nvim/`: Neovim（AstroNvim）
  - `dot_config/ghostty/config`, `dot_config/cmux/cmux.json`: Ghostty、cmux（macOS）
  - `.chezmoiignore`: OS ごとに配らないもの
  - `.chezmoiscripts/`: パッケージの導入（macOS は Brewfile、Ubuntu は apt など）と macOS の設定。内容が変わったときに `chezmoi apply` が実行する
- `Brewfile`: Homebrew で入れるツール一覧
- `install.sh`: 最初のセットアップ（chezmoi を入れて適用する）
- `install-edge.sh`: Ubuntu / 共有エッジコンピュータ用の軽量セットアップ（tmux, lazygit, unzip のみ。個人の dotfiles は配置しない）

ファイルはシンボリックリンクで配る（`mode = "symlink"`）。リポジトリのファイルを直せばすぐ効く。

## セットアップ (macOS、Ubuntu / 開発用リモートサーバー・WSL)

```sh
# Ubuntu では先に: sudo apt update && sudo apt install -y git curl
git clone https://github.com/nakanishi1337/dotfiles.git ~/mymy/dotfiles
~/mymy/dotfiles/install.sh
```

## ふだんの使い方

```sh
chezmoi diff     # リポジトリと実機の違いを見る
chezmoi apply    # 配る（スクリプトも、内容が変わっていれば実行される）
```

- 設定ファイルは `home/` の中を直す（ホームのファイルはリポジトリへのリンクなので、そこを直しても同じ）。
- 新しいファイルを管理に加える: `chezmoi add ~/.config/foo/bar`（`home/` に写される）
- macOS だけ・Linux だけのものは `home/.chezmoiignore` で分ける。

## セットアップ (Ubuntu / 共有エッジコンピュータ)

```sh
sudo apt update
sudo apt install -y git

git clone https://github.com/nakanishi1337/dotfiles.git
cd ./dotfiles
./install-edge.sh
```
