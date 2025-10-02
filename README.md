# Driving-Reservation-App

Flutter 製のシンプルな「予約登録 / 確認・削除」アプリです。PostgreSQL の `reserve_date` テーブルに対して以下の操作を行います:

- 予約登録 (月 / 日 / 限 を選択し複数コマ登録)
- 登録済み一覧表示
- チェックした予約の一括削除

UI は 2 つのタブ (Reserve / Check & Delete) で構成されています。

## 主な技術スタック

- Flutter / Dart
- postgres パッケージ (直接 DB 接続)
- flutter_dotenv (環境変数管理)

## ディレクトリ構成（抜粋）

```
lib/
  main.dart                : アプリエントリ。dotenv 読み込み
  db/connection.dart       : DB 接続生成ヘルパ
  pages/reserve.dart       : 予約入力画面
  pages/check.dart         : 予約一覧 + 削除チェック
  dialog/reserve_dialog.dart : 登録確認ダイアログ
  dialog/delete_dialog.dart  : 削除確認ダイアログ
.env.example               : 環境変数サンプル
```

## 動作概要

Reserve 画面:

1. 月 / 日 を Dropdown で選択
2. 1 ～ 10 限 (時間帯リスト) をチェックボックスで複数選択
3. 右下の FAB から確認ダイアログ → DB INSERT

Check & Delete 画面:

1. 予約一覧を取得 (mount 時と Pull to Refresh)
2. 削除したい行をチェック
3. ゴミ箱 FAB → 確認ダイアログ → DB DELETE

## 環境変数 (.env)

機密情報はコードに直書きせず `.env` に記述します。`.env.example` をコピーして `.env` を作成してください。

```
DB_HOST=your_host
DB_PORT=5432
DB_NAME=your_database
DB_USER=your_username
DB_PASSWORD=your_password
DB_USE_SSL=true
```

`pubspec.yaml` に `.env` を assets として登録済み。`main.dart` で起動前に読み込みます。

## セットアップ手順 (Windows 例)

1. Flutter 環境準備 (既存想定)
2. 依存取得:
   ```
   flutter pub get
   ```
3. `.env.example` をコピーして `.env` を作成し値を設定
4. 実行:
   ```
   flutter run
   ```

## テーブル想定

`reserve_date` (最小想定カラム)

- id (PK, serial など)
- month (int)
- day (int)
- period (int) 1 ～ 10

必要に応じてユニーク制約 `(month, day, period)` を付与してください。

## セキュリティ注意

本プロジェクトはクライアントから直接 DB に接続しています。実運用では以下を推奨:

- 中間に API サーバ (認証/認可 + 入力バリデーション)
- DB ユーザを最小権限 (SELECT/INSERT/DELETE 対象テーブルのみに限定)
- 平文資格情報を公開リポジトリへコミットしない (既存履歴の資格情報はローテーション)

## エラーハンドリング

現在はダイアログに例外文字列を表示する簡易実装です。改善案:

- 独自例外クラス整備
- 接続/クエリエラーの再試行 / ログ出力
- UI 状態管理 (e.g. Riverpod / Bloc) 導入

## 今後の改善候補

- バックエンド API 化 (REST/GraphQL)
- ユーザ別認証 (Firebase Auth 等)
- 予約重複チェック / バリデーション強化
- period → 時刻レンジのマスタ化
- ダークテーマ / 多言語化
- コネクションプール (サーバ側実装へ移行時)
- 自動テスト整備 (widget / integration)

## 開発メモ

- 環境変数を追加したら再ビルドが必要な場合があります。
- `.env` は Git 管理対象外 (.gitignore に追加済)。
