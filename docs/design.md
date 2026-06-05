# 設計書 — 猫の点呼

## 画面構成

| # | 画面名 | 概要 |
|---|--------|------|
| 1 | 点呼画面 | アクティブな猫を3列グリッド表示。タップで消え、全員で完了ダイアログ表示 |
| 2 | 点呼完了ダイアログ | 完了日時 + LINE共有ボタン |
| 3 | 猫管理画面 | 猫の追加・名前/写真編集・並び替え・対象外への移動 |
| 4 | 点呼対象外画面 | 「譲渡・卒業」「虹の橋」をセクション分けして同一ページに表示 |
| 5 | 履歴画面 | 完了日時のみ一覧表示（7日分） |

---

## 画面遷移

```
BottomNavigationBar（常時表示）
├── 点呼画面（デフォルト）
│   └── [全員完了] → 点呼完了ダイアログ（オーバーレイ）
│                        └── [LINE共有] → OS共有シート
├── 猫管理画面
│   └── [追加 / 編集ボタン] → 猫登録・編集シート（モーダル）
├── 点呼対象外画面
└── 履歴画面
```

---

## データモデル

```dart
// features/cat/model/cat.dart
@collection
class Cat {
  Id id = Isar.autoIncrement;
  late String name;
  String? photoPath;       // null = デフォルトアイコン表示
  late int sortOrder;
  @Enumerated(EnumType.name)
  late CatStatus status;
  late DateTime createdAt;
}

enum CatStatus { active, transferred, rainbow }

// features/history/model/roll_call.dart
@collection
class RollCall {
  Id id = Isar.autoIncrement;
  late DateTime startedAt;
  DateTime? completedAt;   // null = 点呼中
  late bool isCompleted;
  late List<int> confirmedCatIds; // タップ済み猫のIDリスト
}
```

---

## DB設計

### コレクション一覧

| コレクション | 用途 | 保持期間 |
|-------------|------|---------|
| Cat | 猫のプロフィール | 永続 |
| RollCall | 点呼セッション | 完了から7日（未完了は残す） |

### 点呼の状態遷移

| タイミング | 処理 |
|------------|------|
| 点呼開始 | RollCall を作成（isCompleted: false） |
| 猫をタップ | confirmedCatIds に追加して即 DB 保存 |
| アプリ再起動 | 未完了の RollCall があれば途中から再開 |
| 全員完了 | isCompleted: true、completedAt を記録 |
| 起動時クリーンアップ | completedAt が7日以前のレコードを削除（未完了は残す） |

---

## アーキテクチャ

Clean Architecture は採用しない。feature 単位のシンプルな3層構成とする。

```
view（Widget）
  ↓ ref.watch / ref.read
provider（Riverpod Notifier）
  ↓ Isar 操作
model（Isar スキーマ）
```

### ディレクトリ構成

```
lib/
├── main.dart
├── app.dart               # MaterialApp・テーマ・BottomNavigationBar
├── router.dart            # go_router ルート定義
├── features/
│   ├── rollcall/          # 点呼
│   │   ├── provider/
│   │   └── view/
│   ├── cat/               # 猫管理
│   │   ├── model/         # Cat, CatStatus（Isar スキーマ）
│   │   ├── provider/
│   │   └── view/
│   ├── inactive/          # 点呼対象外
│   │   ├── provider/
│   │   └── view/
│   └── history/           # 履歴
│       ├── model/         # RollCall（Isar スキーマ）
│       ├── provider/
│       └── view/
└── shared/
    └── widgets/           # 複数 feature で使い回すウィジェット
```

---

## 使用パッケージ

| パッケージ | 用途 |
|------------|------|
| flutter_riverpod + riverpod_annotation | 状態管理 |
| isar + isar_flutter_libs + isar_generator | ローカルDB |
| go_router | ルーティング |
| image_picker | 猫の写真選択 |
| share_plus | LINE共有 |
| path_provider | 写真保存先パス管理 |
| intl | 日付フォーマット |
| build_runner | コード生成（Riverpod + Isar） |

並び替えは Flutter 標準の `ReorderableListView` を使用。追加パッケージ不要。
