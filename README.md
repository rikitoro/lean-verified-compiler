# lean-verified-compiler

[![Lean Action CI](https://github.com/rikitoro/lean-verified-compiler/actions/workflows/lean_action_ci.yml/badge.svg)](https://github.com/rikitoro/lean-verified-compiler/actions/workflows/lean_action_ci.yml)

チェシャ猫 著『コンパイラ証明技法 ― Lean による Wasm コンパイラの実装と検証』の写経。
定理の主張と証明を分け、`lake comparator` に対応。

## ビルド・証明検証

```bash
lake build
lake comparator                                          # 主定理 2 本
lake comparator --config=comparator-all.json --paranoid  # 補題を含む 4 本（CI）
```

## コンパイル・実行

```bash
lake exe lean-verified-compiler sum3
wat2wasm out/sum3.wat -o out/sum3.wasm
node run.mjs out/sum3.wasm 10 20 30  # 60
```

| [プログラム](LeanVerifiedCompiler/Examples/Programs.lean) | 実行時の引数例 | 結果 |
| --- | --- | --- |
| `sum3` | `10 20 30` | `60` |
| `not` | `0` | `1` |
| `mul` | `0 6 7` | `42` |
| `gcd` | `48 18` | `6` |
| `julia` | `0 0 0 0 0 0 0` | `200` |

## ジュリア集合のデモ

```bash
lake exe lean-verified-compiler julia
wat2wasm out/julia.wat -o out/julia.wasm
python3 -m http.server 8000 --bind 127.0.0.1
```

<http://127.0.0.1:8000/web/>

## ファイル・ディレクトリ構成

| パス | 内容 |
| --- | --- |
| [LeanVerifiedCompiler/Model/](LeanVerifiedCompiler/Model/) | 言語定義・実行規則・コンパイラ（[Compile.lean](LeanVerifiedCompiler/Model/Compile.lean)） |
| [LeanVerifiedCompiler/Challenge/](LeanVerifiedCompiler/Challenge/) | 定理・補題の主張（`sorry`） |
| [LeanVerifiedCompiler/Proof/](LeanVerifiedCompiler/Proof/) | `Challenge/` の同名ファイルに対応する証明 |
| [LeanVerifiedCompiler/Examples/](LeanVerifiedCompiler/Examples/) | サンプル（[Programs.lean](LeanVerifiedCompiler/Examples/Programs.lean)）と評価例（[Eval.lean](LeanVerifiedCompiler/Examples/Eval.lean)） |
| [LeanVerifiedCompiler/Wat.lean](LeanVerifiedCompiler/Wat.lean) | Wasm 命令列から WAT への変換 |
| [Main.lean](Main.lean) | プログラムの選択と `out/*.wat` への出力 |
| [run.mjs](run.mjs) / [web/](web/) | Node.js での実行 / ブラウザデモ |
| [comparator.json](comparator.json) / [comparator-all.json](comparator-all.json) | 主定理 2 本 / 補題を含む 4 本の検証設定 |
| [lakefile.toml](lakefile.toml) / [lean-toolchain](lean-toolchain) | ビルド設定 / Lean のバージョン |
| [.github/workflows/lean_action_ci.yml](.github/workflows/lean_action_ci.yml) | ビルドと証明検証の CI |
