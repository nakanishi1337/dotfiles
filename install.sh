#!/usr/bin/env bash
# dotfiles のセットアップ（macOS、Ubuntu の開発用サーバー・WSL）。chezmoi を入れて、このリポジトリを適用する。
# 何度実行してもよい。2 回目からは `chezmoi apply` だけでよい。
# --edge: 軽量版（エッジコンピュータ用の Ubuntu。パッケージは最小限で、Neovim の設定は配らない）
set -euo pipefail
EDGE=false
case "${1:-}" in
  "") ;;
  --edge) EDGE=true ;;
  *) echo "usage: $0 [--edge]" >&2; exit 1 ;;
esac
if [[ "$EDGE" == true && "$(uname -s)" != "Linux" ]]; then
  echo "--edge is for Linux only" >&2; exit 1
fi
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PATH="$HOME/.local/bin:$PATH"

if ! command -v chezmoi >/dev/null 2>&1; then
  if [[ "$(uname -s)" == "Darwin" ]]; then
    if ! command -v brew >/dev/null 2>&1; then
      /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi
    [[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
    brew install chezmoi
  else
    sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$HOME/.local/bin"
  fi
fi

# 既存のファイル（前の install-*.sh が張ったリンクを含む）は、違いがあれば chezmoi が確認する
chezmoi init --source "$DIR" --promptBool "edge=$EDGE" --apply

echo "Done. Open a new terminal.$( [[ "$(uname -s)" == "Darwin" ]] || echo " Run 'gh auth login' if needed." )"
