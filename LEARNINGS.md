# LEARNINGS

このリポジトリ固有の知見。

- アプリはゲーム本編（lainTSX）を `https://3d.laingame.net/game.html` から WKWebView で読み込み、画面上のコントローラで操作するだけのもの。ゲームの絵・音・文章は第三者の作品なので、アプリ内の著作権表示や説明文で権利を主張するのは、このアプリ自身のプログラムと操作画面に限る
- 設定やアプリ情報の画面は無い。著作権表示は右上の「i」ボタンから開く「このアプリについて」のシート（`AboutView`）に出している
- Unit テストのターゲット `LainTSXAppTests` は #32 で足した。共有 scheme は無く、Xcode が自動で作る `LainTSXApp` の scheme で `xcodebuild test` が流れる。CI（GitHub Actions）はビルドだけで、テストは流していない
