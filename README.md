# 猫の点呼

多頭飼育の猫の点呼を、簡単・素早く行うための Flutter アプリです。

## 概要

複数の猫を飼っている方が毎日の安否確認（点呼）をスムーズに行えるよう設計されています。点呼結果を LINE で家族と共有したり、過去の履歴を振り返ることもできます。

## 機能

| 機能 | 説明 |
|------|------|
| 猫登録 | 名前・写真などの猫のプロフィールを登録・管理する |
| 点呼 | 登録済みの猫を一覧表示し、確認済みをチェックしていく |
| 履歴 | 過去の点呼記録を日時付きで確認できる |
| LINE 共有 | 点呼結果をテキスト形式で LINE に共有する |
| 点呼対象外管理 | 譲渡・卒業や虹の橋を渡った猫を点呼対象から外して記録に残す |

## 技術スタック

- **フレームワーク**: Flutter
- **言語**: Dart
- **対応プラットフォーム**: iOS / Android

## 開発環境のセットアップ

### 前提条件

- Flutter SDK `^3.12.1`
- Dart SDK（Flutter に同梱）
- iOS: Xcode（Mac のみ）
- Android: Android Studio / JDK

### インストール

```bash
# リポジトリをクローン
git clone <repository-url>
cd cat_rollcall_app

# 依存パッケージをインストール
flutter pub get
```

### 実行

```bash
# デバッグビルドで起動
flutter run

# iOS シミュレーターで起動
flutter run -d ios

# Android エミュレーターで起動
flutter run -d android
```

## ビルド

```bash
# iOS（リリース）
flutter build ios --release

# Android APK（リリース）
flutter build apk --release

# Android App Bundle（リリース）
flutter build appbundle --release
```

## ライセンス

Private — 個人利用目的のプロジェクトです。
