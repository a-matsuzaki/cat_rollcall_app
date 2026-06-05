# 猫の点呼

多頭飼育の猫の点呼を、毎日簡単に行うための Flutter アプリです。

## アプリ概要

猫をタップするだけで点呼でき、全員確認したら LINE で家族に共有できます。
譲渡・卒業や虹の橋を渡った猫も記録として残せます。

## 機能一覧

| 機能 | 内容 |
|------|------|
| 点呼 | 猫を3列グリッドで表示。タップで消え、全員で完了 |
| 猫管理 | 名前・写真の登録・編集・並び替え |
| 点呼対象外管理 | 譲渡・卒業 / 虹の橋に分類して記録 |
| 履歴 | 完了日時を7日間保持 |
| LINE共有 | 点呼完了をテキストで共有 |

## 開発環境

| 項目 | バージョン |
|------|-----------|
| Flutter | ^3.12.1 |
| Dart | Flutter 同梱 |
| IDE | VS Code / Android Studio |

## 起動方法

```bash
# 依存パッケージをインストール
flutter pub get

# コード生成（Riverpod + Isar）
dart run build_runner build --delete-conflicting-outputs

# アプリ起動
flutter run
```

## ドキュメント

| ファイル | 内容 |
|----------|------|
| [docs/requirements.md](docs/requirements.md) | 要件定義 |
| [docs/design.md](docs/design.md) | 設計書（画面構成・データモデル・DB設計） |
| [docs/development_rules.md](docs/development_rules.md) | 開発ルール |
| [docs/release_checklist.md](docs/release_checklist.md) | リリースチェックリスト |
