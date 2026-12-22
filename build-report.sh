# テーマディレクトリ（例: T3_2026-10-30）内で実行する。
# 使い方: build-report [スキャンPDF] [バージョン番号]

fail() {
  echo "エラー: $1" >&2
  exit 1
}

[[ -f main.typ ]] || fail "main.typ が見つかりません ($PWD)"

theme="$(basename "$PWD")"
theme="${theme%%_*}"
[[ "$theme" =~ ^T[0-9]+$ ]] || fail "ディレクトリ名を T3_2026-10-30 の形式にしてください"

scan="pdf/${theme}.pdf"
version=""

if [[ $# -ge 1 && ! "$1" =~ ^[0-9]+$ ]]; then
  scan="$1"
  shift
fi

if [[ $# -ge 1 ]]; then
  [[ "$1" =~ ^[0-9]+$ ]] || fail "バージョン番号が不正です: $1"
  version="$1"
fi

[[ -f "$scan" ]] || fail "スキャン原本が見つかりません: $scan"

if [[ -z "$version" ]]; then
  version=1

  for file in pdf/"${theme}"_v*.pdf; do
    number="${file##*_v}"
    number="${number%.pdf}"

    if [[ "$number" =~ ^[0-9]+$ ]] && ((10#$number >= version)); then
      version=$((10#$number + 1))
    fi
  done
fi

body="$(mktemp)"
trap 'rm -f "$body"' EXIT

typst compile --format pdf main.typ "$body"

mkdir -p pdf
output="pdf/${theme}_v${version}.pdf"
qpdf --empty --pages "$scan" "$body" -- "$output"

echo "完了: $output（全$(qpdf --show-npages "$output")ページ）"
