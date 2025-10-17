# TODOアプリ 設計書

## 1. 概要

このドキュメントは、Flutterで作成するTODOアプリの設計について記述します。
このアプリは、個人のタスク管理を目的とし、シンプルで直感的な操作性を提供します。

## 2. 目標と課題

### 2.1. 目標

*   タスクの追加、削除、完了、優先度設定、期限設定ができる。
*   優先度に応じてタスクが色分けされ、視覚的に分かりやすい。
*   完了したタスクと未完了のタスクが明確に区別できる。
*   シンプルで使いやすいUIを提供する。

### 2.2. 課題

*   **状態管理:** アプリ内のタスクリストの状態を効率的に管理する必要があります。
*   **データ永続化:** アプリを閉じてもタスクが消えないように、データをデバイスに保存する必要があります。
*   **UIデザイン:** シンプルさを保ちつつ、必要な機能を分かりやすく配置する必要があります。

## 3. 検討した代替案

| 項目 | 採用案 | 代替案 | 採用理由 |
| --- | --- | --- | --- |
| 状態管理 | `ChangeNotifier` + `ListenableBuilder` | `setState`, `Riverpod`, `Bloc` | Flutter標準機能でシンプルに実装でき、小規模なアプリに適しているため。 |
| データ永続化 | `shared_preferences` | `sqflite`, `Hive` | 単純なキーバリュー形式でTODOリストを保存するには十分な機能であり、導入が容易なため。 |

## 4. 詳細設計

### 4.1. 機能詳細

*   **タスク:**
    *   `id`: 一意なID (UUID)
    *   `title`: タスクのタイトル (文字列)
    *   `isCompleted`: 完了状態 (真偽値)
    *   `priority`: 優先度 (高, 中, 低)
    *   `dueDate`: 期限 (日時)
*   **優先度:**
    *   高: 赤
    *   中: 緑
    *   低: 青
*   **表示:**
    *   未完了タスク: 明るく表示
    *   完了タスク: 暗く表示 (打ち消し線)

### 4.2. 画面設計

*   **メイン画面:**
    *   TODOリストを一覧表示する。
    *   各タスクには、タイトル、チェックボックス、優先度を示す色のアイコン、期限を表示する。
    *   `FloatingActionButton` を配置し、これをタップするとタスク追加ダイアログが表示される。
*   **タスク追加/編集ダイアログ:**
    *   タスクのタイトル、優先度、期限を入力/編集できるフォーム。

### 4.3. アーキテクチャ

フィーチャーベースのクリーンアーキテクチャを採用し、以下の3層に分割します。

*   **Presentation (UI層):**
    *   `screens`: 画面全体のUIを構築するWidget。
    *   `widgets`: 画面を構成する再利用可能なUI部品。
*   **Domain (ビジネスロジック層):**
    *   `models`: アプリケーションのデータ構造を定義するクラス (例: `Todo`モデル)。
    *   `notifiers`: `ChangeNotifier` を継承し、状態管理とビジネスロジックを担当するクラス (例: `TodoNotifier`)。
*   **Data (データ層):**
    *   `repositories`: データソースへのアクセスを抽象化するクラス (例: `TodoRepository`)。
    *   `data_sources`: `shared_preferences` を利用して、実際にデータを読み書きするクラス。

### 4.4. ディレクトリ構成

```
lib/
├── main.dart
└── features/
    └── todo/
        ├── data/
        │   ├── data_sources/
        │   │   └── todo_local_data_source.dart
        │   └── repositories/
        │       └── todo_repository_impl.dart
        ├── domain/
        │   ├── models/
        │   │   └── todo.dart
        │   ├── notifiers/
        │   │   └── todo_notifier.dart
        │   └── repositories/
        │       └── todo_repository.dart
        └── presentation/
            ├── screens/
            │   └── todo_list_screen.dart
            └── widgets/
                ├── add_edit_todo_dialog.dart
                └── todo_list_item.dart
```

### 4.5. クラス図

```mermaid
classDiagram
    class Todo {
        +String id
        +String title
        +bool isCompleted
        +Priority priority
        +DateTime dueDate
    }

    class Priority {
        <<enumeration>>
        HIGH
        MEDIUM
        LOW
    }

    class TodoNotifier {
        +List<Todo> todos
        +addTodo(Todo todo)
        +updateTodo(Todo todo)
        +deleteTodo(String id)
        +toggleTodoStatus(String id)
    }

    class TodoRepository {
        <<interface>>
        +Future<List<Todo>> getTodos()
        +Future<void> saveTodos(List<Todo> todos)
    }

    class TodoRepositoryImpl {
        +Future<List<Todo>> getTodos()
        +Future<void> saveTodos(List<Todo> todos)
    }

    class TodoLocalDataSource {
        +Future<List<Todo>> getTodos()
        +Future<void> saveTodos(List<Todo> todos)
    }

    TodoNotifier --|> ChangeNotifier
    TodoNotifier o-- TodoRepository
    TodoRepositoryImpl ..|> TodoRepository
    TodoRepositoryImpl o-- TodoLocalDataSource
    TodoLocalDataSource --|> shared_preferences
```

## 5. まとめ

本設計に基づき、シンプルでメンテナンス性の高いTODOアプリを開発します。`ChangeNotifier`による状態管理と`shared_preferences`によるデータ永続化を採用し、クリーンアーキテクチャに準拠した構成で実装を進めます。

## 6. 参考資料

*   **Flutter State Management:** [https://flutter.dev/docs/development/data-and-backend/state-mgmt/simple](https://flutter.dev/docs/development/data-and-backend/state-mgmt/simple)
*   **shared_preferences | Flutter Package:** [https://pub.dev/packages/shared_preferences](https://pub.dev/packages/shared_preferences)
*   **Flutter Project Structure Best Practices:** [https://codewithandrea.com/articles/flutter-project-structure/](https://codewithandrea.com/articles/flutter-project-structure/)
