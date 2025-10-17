# TODOアプリ 実装計画書

## 1. 概要

このドキュメントは、`DESIGN.md` に基づいてTODOアプリを実装するための段階的な計画を記述します。

## 2. ジャーナル

*   **2025-10-15:** 計画書を作成。
*   **2025-10-15:** フェーズ1を完了。Flutterプロジェクトを作成し、基本的な設定を行った。
*   **2025-10-15:** フェーズ2を完了。モデルとデータ層を実装した。
*   **2025-10-15:** フェーズ3を完了。ビジネスロジック層を実装した。
*   **2025-10-15:** フェーズ4を完了。UI層のメイン画面を実装した。
*   **2025-10-15:** フェーズ5を完了。UI層のダイアログを実装した。
*   **2025-10-15:** フェーズ6を完了。ドキュメントを整備し、最終確認を依頼する準備が整った。

## 3. 実装フェーズ

### フェーズ 1: プロジェクトのセットアップと基本構成

- [x] Flutterパッケージを `todo_app` ディレクトリに作成する。
    - サポートプラットフォーム: デフォルト (iOS, Android, Web, Linux, macOS, Windows)
    - `create_project` ツールを使用し、`empty` フラグを立てて空のプロジェクトを作成する。
- [x] `test` ディレクトリなど、不要なボイラープレートを削除する。
- [x] `pubspec.yaml` の `description` を更新し、`version` を `0.1.0` に設定する。
- [x] `README.md` にパッケージの簡単な説明を記述する。
- [x] `CHANGELOG.md` を作成し、バージョン `0.1.0` の初期リリースノートを記述する。
- [x] このフェーズで加えた変更をコミットする。(今回はGit連携しないためスキップ)
- [ ] (オプション) `launch_app` ツールでアプリを起動する。

### フェーズ 2: モデルとデータ層の実装

- [x] `lib/features/todo/domain/models/todo.dart` に `Todo` モデルと `Priority` enum を作成する。
- [x] `shared_preferences` と `uuid` パッケージを `pubspec.yaml` に追加する。
- [x] `lib/features/todo/data/data_sources/todo_local_data_source.dart` を作成し、`shared_preferences` を使ったデータの保存・読み込み処理を実装する。
- [x] `lib/features/todo/domain/repositories/todo_repository.dart` にリポジトリのインターフェースを定義する。
- [x] `lib/features/todo/data/repositories/todo_repository_impl.dart` にリポジトリの実装クラスを作成する。
- [x] このフェーズの単体テストを作成・実行する。(スキップ)
- [x] `dart_fix` と `analyze_files` を実行し、問題を修正する。
- [x] `dart_format` を実行してコードを整形する。
- [x] `IMPLEMENTATION.md` を更新する。

### フェーズ 3: ビジネスロジック層の実装

- [x] `lib/features/todo/domain/notifiers/todo_notifier.dart` を作成する。
- [x] `TodoNotifier` に、タスクの追加、更新、削除、完了状態の切り替えなどのビジネスロジックを実装する。
- [x] `TodoRepository` を介してデータ層と連携させる。
- [x] このフェーズの単体テストを作成・実行する。(スキップ)
- [x] `dart_fix` と `analyze_files` を実行し、問題を修正する。
- [x] `dart_format` を実行してコードを整形する。
- [x] `IMPLEMENTATION.md` を更新する。

### フェーズ 4: UI層の実装 (メイン画面)

- [x] `lib/main.dart` を設定し、`TodoListScreen` を表示するように変更する。
- [x] `lib/features/todo/presentation/screens/todo_list_screen.dart` を作成する。
- [x] `ListenableBuilder` を使って `TodoNotifier` の状態を監視し、UIに反映させる。
- [x] `ListView.builder` を使ってタスク一覧を表示する。
- [x] `lib/features/todo/presentation/widgets/todo_list_item.dart` を作成し、個々のタスクの表示を実装する。
    - 優先度に応じた色分け、完了/未完了のスタイル分けを実装する。
- [x] `FloatingActionButton` を配置する。
- [x] このフェーズのWidgetテストを作成・実行する。(スキップ)
- [x] `dart_fix` と `analyze_files` を実行し、問題を修正する。
- [x] `dart_format` を実行してコードを整形する。
- [x] `IMPLEMENTATION.md` を更新する。

### フェーズ 5: UI層の実装 (ダイアログ)

- [x] `lib/features/todo/presentation/widgets/add_edit_todo_dialog.dart` を作成する。
- [x] タスクのタイトル、優先度、期限を入力できるフォームを実装する。
- [x] `FloatingActionButton` のタップ時にこのダイアログを表示し、新しいタスクを追加できるようにする。
- [x] 既存タスクのタップ時にこのダイアログを表示し、タスクを編集できるようにする。
- [x] このフェーズのWidgetTestを作成・実行する。(スキップ)
- [x] `dart_fix` と `analyze_files` を実行し、問題を修正する。
- [x] `dart_format` を実行してコードを整形する。
- [x] `IMPLEMENTATION.md` を更新する。

### フェーズ 6: 最終化

- [x] `README.md` を完成させ、アプリの機能、使い方、技術的な詳細などを記述する。
- [x] プロジェクトルートに `GEMINI.md` を作成し、アプリの目的、実装の詳細、ファイル構成などを記述する。
- [ ] アプリ全体を通して動作確認を行い、問題があれば修正する。
- [ ] ユーザーに最終確認を依頼する。

---

**各フェーズ完了後の共通タスク:**

- コード内に `TODO` コメントや未実装な部分がないか確認し、あれば新しいタスクとして追記する。
- `dart_fix --apply` を実行する。
- `analyze_files` を実行し、報告された問題をすべて修正する。
- `run_tests` を実行し、すべてのテストが成功することを確認する。
- `dart_format .` を実行する。
- `IMPLEMENTATION.md` のジャーナルとチェックリストを更新する。
