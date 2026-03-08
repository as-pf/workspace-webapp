# workspace-webapp

## 概要

このプロジェクトは、PHPウェブアプリケーション開発のための、一貫性と再現性を重視したコンテナ化されたローカル開発環境を提供します。Nix、Docker、Node.jsを活用することで、開発者間の環境差異をなくし、クリーンで効率的な開発体験を実現します。

また、`.env`ファイルの変数を変更するだけで、`src/`ディレクトリ内に配置した複数のプロジェクトを簡単に切り替えることができます。

- **Nix**: `flake.nix`を通じて`Node.js`や`mkcert`などのツールバージョンを固定し、全開発者で完全に同一なツールセットを保証します。
- **Docker**: Webサーバー（Apache on Amazon Linux 2023）とPHPアプリケーションをコンテナ化し、ホストOSをクリーンに保ちます。
- **Node.js/Browser-Sync**: ファイル変更を検知して自動でブラウザをリロードする、モダンな開発体験を提供します。
- **Dependabot**: プロジェクトの依存関係（npm, Docker, Nix）を自動で最新の状態に保ちます。

## セットアップと実行方法

1. **`.env`ファイルの準備**

プロジェクトのルートに`.env`ファイルを作成し、アクティブにしたいプロジェクトを指定します。

- `PROJECT_NAME`: `src/`ディレクトリ以下にある、対象プロジェクトのディレクトリ名。
- `PROJECT_ROOT`: `src/<PROJECT_NAME>/src/`からの相対パスで、Webからアクセス可能なドキュメントルート。

*例: `src/my-project`にあり、ドキュメントルートが`src/my-project/src/public`の場合*

```.env
PROJECT_NAME=my-project
PROJECT_ROOT=/public
```

2. **アプリケーションコードの配置**

`.env`の設定に従い、`src/<PROJECT_NAME>/src/`ディレクトリにPHPアプリケーションのコードを配置してください。

3. **Nixシェルの起動**

プロジェクトで定義されたツール群を有効化します。

```shell
nix develop -c $SHELL
```

4. **Node.js依存パッケージのインストール**

```shell
npm install
```

5. **初期セットアップ**

ローカル開発用のSSL証明書を生成し、ファイルのパーミッションを設定します。

```shell
make setup
```

6. **開発環境の起動**

Dockerコンテナと`browser-sync`サーバーを起動します。

```shell
npm run dev
```

`browser-sync`の出力に表示されるURL（通常 `https://localhost:3000`）にアクセスしてください。

7. **開発環境の停止**

`npm run dev`を実行しているターミナルで`Ctrl+C`を押すと、コンテナが安全に停止・クリーンアップされます。

## 開発規約

- **プロジェクトコード**: 全てのPHPプロジェクトは`src/`ディレクトリ以下のサブディレクトリに配置します。
- **プロジェクト切り替え**: `.env`ファイル内の`PROJECT_NAME`と`PROJECT_ROOT`変数によって、アクティブなプロジェクトを制御します。
- **ボリュームマウント**: `compose.yaml`にて、ホストの`src/${PROJECT_NAME}/src/`がコンテナ内の`/var/www/html/localhost/`にマウントされます。
- **ファイル監視**: `browser-sync`は、現在アクティブな`src/${PROJECT_NAME}`ディレクトリの変更のみを監視します。
