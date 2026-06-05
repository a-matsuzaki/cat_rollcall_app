# 開発ルール

## 基本方針

- 小規模アプリ向けのシンプルな構成を優先する
- Clean Architecture は採用しない
- やり取り・コメント・ドキュメントはすべて日本語で行う
- MVP 最優先。保守性より完成を優先する

---

## 技術スタック

| 用途 | パッケージ |
|------|------------|
| UI フレームワーク | Flutter |
| 状態管理 | flutter_riverpod（コード生成あり） |
| ローカル DB | Isar |
| ルーティング | go_router |

---

## ディレクトリ構成

feature 単位でフォルダを切る。共通コンポーネントは `shared` に置く。

```
lib/
├── main.dart
├── app.dart               # MaterialApp・テーマ・BottomNavigationBar
├── router.dart            # go_router のルート定義
├── features/
│   ├── rollcall/          # 点呼
│   │   ├── provider/
│   │   └── view/
│   ├── cat/               # 猫管理
│   │   ├── model/         # Isar スキーマ
│   │   ├── provider/
│   │   └── view/
│   ├── inactive/          # 点呼対象外
│   │   ├── provider/
│   │   └── view/
│   └── history/           # 履歴
│       ├── model/         # Isar スキーマ
│       ├── provider/
│       └── view/
└── shared/
    └── widgets/           # 複数 feature で使い回すウィジェット
```

---

## 状態管理（Riverpod）

- コード生成（`@riverpod` アノテーション）を使用する
- 非同期処理には `AsyncNotifier` を使用する
- プロバイダーは各 feature の `provider/` フォルダに配置する
- グローバルな状態は最小限にとどめる

```dart
@riverpod
class CatNotifier extends _$CatNotifier {
  @override
  Future<List<Cat>> build() async {
    return ref.read(catRepositoryProvider).findAll();
  }

  Future<void> add(Cat cat) async {
    await ref.read(catRepositoryProvider).save(cat);
    ref.invalidateSelf();
  }
}
```

---

## データ永続化（Isar）

- スキーマは各 feature の `model/` フォルダに定義する
- DB インスタンスは Riverpod プロバイダーで管理し、DI する
- Notifier から Isar を直接操作する（Repository は原則作らない）
- 処理が複雑化した場合のみ Repository の導入を検討する

```dart
@riverpod
class CatNotifier extends _$CatNotifier {
  @override
  Future<List<Cat>> build() async {
    final isar = ref.read(isarProvider);
    return isar.cats.where().statusEqualTo(CatStatus.active).findAll();
  }

  Future<void> add(Cat cat) async {
    final isar = ref.read(isarProvider);
    await isar.writeTxn(() => isar.cats.put(cat));
    ref.invalidateSelf();
  }
}
```

---

## ルーティング（go_router）

- ルート定義は `lib/router.dart` に一元管理する
- 画面遷移はすべて `context.go` / `context.push` で行う
- ルートパスは `/` 始まりのスネークケースで統一する

---

## コーディング規約

- ファイル名・変数名はスネークケース（`cat_list_page.dart`）
- クラス名はパスカルケース（`CatListPage`）
- `const` コンストラクタを積極的に使用する
- 1ファイル1クラスを基本とする
- 画面ウィジェットは `_page.dart`、再利用ウィジェットは `_widget.dart` で統一する

---

## コメント規約

- コメントは原則書かない
- 書く場合は「なぜそうしているか」が自明でない箇所のみ
- TODO は `// TODO: 内容` 形式で残す

---

## その他

- `flutter analyze` をパスした状態でコミットする
- `pubspec.yaml` のバージョン管理は `^` を使用する
- 機密情報（API キーなど）は `.env` に置き、git 管理しない
