# physics-lab-template

物理学実験レポートの Typst テンプレート。Typst・フォント・PDF 結合ツールは Nix が用意する。

## セットアップ

[Nix](https://nixos.org/)（flakes 有効）と [direnv](https://direnv.net/) を使う。[nix-direnv](https://github.com/nix-community/nix-direnv) も入れておくと、2回目以降の読み込みが速い。

1. レポートを置くディレクトリへ移動し、`.envrc` を作る。

   ```bash
   cd <レポートを置くディレクトリ>
   echo 'use flake github:suzuuuuu09/physics-lab-template' > .envrc
   ```

   親ディレクトリにも `.envrc` があり、その環境も引き継ぐ場合は、先頭に `source_up` の行を足す。Git 管理下なら `.direnv/` を `.gitignore` に入れる。

2. `.envrc` を許可する。

   ```bash
   direnv allow
   ```

3. コマンドが使えることを確認する。

   ```bash
   typst --version
   ```

以後は、このディレクトリとその中のテーマへ移動するだけで `typst`・`tinymist`・`build-report` が使える。

## 使い方

### 1. テーマのディレクトリを作る

ディレクトリ名は `T<番号>_<実施日>` にする。番号は出力 PDF のファイル名に使われる。

```bash
mkdir T3_2026-10-30 && cd T3_2026-10-30
nix flake init -t github:suzuuuuu09/physics-lab-template
```

`main.typ` の `T○` は、テーマ番号へ書き換える。

### 2. プレビューしながら書く

```bash
typst watch main.typ
```

### 3. スキャンと結合して提出版を作る

```bash
build-report <スキャンPDF>
```

`pdf/T3_v1.pdf` ができ、実行するたびに番号が1つ増える。

- スキャンを `pdf/T3.pdf` に置いておけば、引数は省略できる。
- 末尾に番号を付けると、そのバージョンを上書きする（例: `build-report <スキャンPDF> 2`）。

## エージェント用スキル

レポートの準備から提出版の作成までの手順を、[Agent Skill](skills/physics-lab-report/SKILL.md) として用意している。レポートを置くディレクトリで次を実行すると入る。

```bash
npx skills add suzuuuuu09/physics-lab-template
```

## 構成

| ファイル | 内容 |
| --- | --- |
| `template/main.typ` | レポート本文 |
| `template/refs.yaml` | 参考文献データ |
| `template/refs.csl` | 参考文献の書式 |
| `build-report.sh` | コンパイルとスキャンの結合 |
| `skills/` | エージェント用スキル |

動作確認は `nix flake check` で行う。

## ライセンス

[MIT License](LICENSE)
