# bigcomp2027-LaTeX-en-template

IEEE 公式の会議論文テンプレート（IEEEtran）を、**Docker + VSCode** でコンパイルするためのテンプレートです。
自分の PC に TeX Live をインストールしなくても、コンテナ（PC の中に作る使い捨ての Linux 環境）の中で英語論文の PDF を作れます。

- エンジン: pdfLaTeX + BibTeX（latexmk で自動実行）
- テンプレート: IEEE 公式 会議論文テンプレート（Template version as of 6/27/2024, IEEEtran.cls V1.8b）
- 参考文献スタイル: IEEE 公式 IEEEtran.bst（V1.12）

---

## 目次

1. [必要なもの](#1-必要なもの)
2. [git clone した後の操作](#2-git-clone-した後の操作)
3. [論文を書く・コンパイルする](#3-論文を書くコンパイルする)
4. [2回目以降の起動](#4-2回目以降の起動)
5. [BibTeX で参考文献を管理する](#5-bibtex-で参考文献を管理する)
6. [VSCode を使わずにコンパイルする](#6-vscode-を使わずにコンパイルする)
7. [フォルダ構成](#7-フォルダ構成)
8. [困ったとき](#8-困ったとき)
9. [投稿前の注意](#9-投稿前の注意)

---

## 1. 必要なもの

あらかじめ以下をインストールしておいてください（Homebrew などで入れて構いません）。

| ソフト | 用途 |
|---|---|
| [Docker Desktop](https://www.docker.com/products/docker-desktop/) | コンテナを動かす |
| [Visual Studio Code](https://code.visualstudio.com/)（以降 VSCode） | エディター |
| VSCode 拡張機能 **Dev Containers**（`ms-vscode-remote.remote-containers`） | VSCode からコンテナに接続する |
| Git | リポジトリを clone する |

> LaTeX Workshop（LaTeX 用の拡張機能）はコンテナ内に自動でインストールされるので、手元に入れる必要はありません。

### 動作確認環境

- macOS 27.0.1（Apple Silicon）
- Docker 29.9.2
- VSCode 1.143.1
- Dev Containers 0.469.0

Intel Mac は未確認です。ベースイメージ（`debian:bookworm-slim`）は Intel 版も公式に用意されているので、動くはずです。

---

## 2. git clone した後の操作

### 2-1. リポジトリを clone する

論文ごとにフォルダを分けたいので、clone 先のフォルダ名を指定するのがおすすめです。

```bash
git clone https://github.com/Yuu0413s/bigcomp2027-LaTeX-en-template.git my-paper
cd my-paper
```

### 2-2. （任意）自分のリポジトリで管理する

論文を自分の GitHub リポジトリで管理したい場合は、GitHub で空のリポジトリを作ってから、push 先を付け替えます。

```bash
git remote set-url origin https://github.com/<自分のユーザー名>/<リポジトリ名>.git
git push -u origin main
```

### 2-3. Git のユーザー設定があるか確認する ★重要

このテンプレートは、手元の `~/.gitconfig`（Git の名前・メールアドレスの設定ファイル）をコンテナ内でも使います。
**このファイルが無いままコンテナを作ると、コンテナ内の git が正しく動きません。** 先に確認してください。

```bash
ls ~/.gitconfig
```

`No such file or directory` と出た場合は、次のコマンドで作成します。

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

> コンテナ内で git を使わない場合は、代わりに `.devcontainer/docker-compose.yml` の `${HOME}/.gitconfig` の行をコメントアウトしても構いません。

### 2-4. `docker-compose.yml` の ★ を確認する

`.devcontainer/docker-compose.yml` の中で、**PC ごとに確認・変更する箇所に「★」を付けてコメントを書いています。**
多くの場合はそのままで動きますが、次に当てはまる人は変更してください。

| 当てはまる場合 | 変更する箇所 |
|---|---|
| 同じ Mac で、このテンプレートを複数の論文用に clone している | `name:` を論文ごとに別の名前にする（例: `bigcomp2027-paper-a`） |
| ビルドに失敗する・極端に遅い | `platform:` のコメントを外し、Apple Silicon なら `linux/arm64`、Intel なら `linux/amd64` にする（`uname -m` で確認でき、`arm64` なら Apple Silicon、`x86_64` なら Intel） |
| コンテナ名を固定したい | `container_name:` のコメントを外す（同じ名前のコンテナがあると起動に失敗するので注意） |

### 2-5. Docker Desktop を起動する

アプリケーションから Docker Desktop を起動し、画面上部のメニューバーのクジラのアイコンが動き終わる（起動完了する）まで待ちます。

### 2-6. VSCode で開いて、コンテナで開き直す

1. clone したフォルダを VSCode で開きます。

   ```bash
   code .
   ```

   （`code` コマンドが使えない場合は、VSCode の「ファイル」→「フォルダーを開く」から開いてください）

2. 右下に「**コンテナーで再度開く**（Reopen in Container）」というポップアップが出るので、それを押します。
   - 出てこない場合は、VSCode の **左下の `><` のようなアイコン** を押し、「コンテナーで再度開く」を選んでください。
   - または `Cmd + Shift + P` でコマンドパレットを開き、`Dev Containers: Reopen in Container` を実行しても同じです。

3. **初回だけ** コンテナのビルドが始まります。TeX Live をダウンロードするので、回線速度によりますが **5〜10分ほど** かかります。

4. 左下に `Dev Container: BigComp2027 LaTeX (IEEE)` と表示されたら、コンテナ内に接続できています。

---

## 3. 論文を書く・コンパイルする

1. `paper/main.tex` を開きます。これが IEEE 公式の会議論文テンプレートです。
2. 編集して **保存（`Cmd + S`）すると、自動でコンパイル** されます。
3. `paper/main.pdf` が生成されます。VSCode 上で PDF を見るには、エディター右上の **プレビューアイコン**（虫眼鏡付きのページのアイコン）を押してください。PDF は保存のたびに自動で更新されます。

中間ファイル（`.aux` や `.log` など）は `paper/.build/` にまとめて出力されます。
PDF と中間ファイルは `.gitignore` で Git の管理対象外にしているので、コミットされません。

### ファイル名を変えたい場合

`main.tex` は好きな名前に変えて構いません（例: `yourname_bigcomp2027.tex`）。PDF もその名前で生成されます。

### 図を追加する場合

`paper/` の中に `images/` フォルダを作って画像を入れ、次のように読み込みます。

```latex
\includegraphics[width=\linewidth]{images/figure.pdf}
```

> `.gitignore` の設定で、`images/` フォルダ内の PDF だけは Git で管理されます（図を PDF で作った場合も消えません）。

---

## 4. 2回目以降の起動

1. Docker Desktop を起動する
2. VSCode でフォルダを開く
3. 「コンテナーで再度開く」を押す

2回目以降はビルド済みのものを使うので、数秒〜数十秒で起動します。

> `.devcontainer/` 内のファイル（`Dockerfile` など）を変更したときは、コマンドパレットから `Dev Containers: Rebuild Container` を実行して作り直してください。

---

## 5. BibTeX で参考文献を管理する

公式テンプレートでは、参考文献を `main.tex` の中に `thebibliography` で直接書いています。
`.bib` ファイルで管理したい場合は、次の手順で切り替えます。

1. `paper/references.bib` を作成し、参考文献を書きます。

   ```bibtex
   @inproceedings{sample2026,
     author    = {Taro Yamada and Hanako Suzuki},
     title     = {A Sample Paper Title},
     booktitle = {Proc. IEEE Int. Conf. Big Data and Smart Computing (BigComp)},
     year      = {2026},
     pages     = {1--8}
   }
   ```

2. `main.tex` の `\begin{thebibliography}{00}` 〜 `\end{thebibliography}` を、次の2行に置き換えます。

   ```latex
   \bibliographystyle{IEEEtran}
   \bibliography{IEEEabrv,references}
   ```

   - `IEEEabrv` は、IEEE の論文誌名を略称で表示するための定義ファイルです（同梱済み）。
   - 参考文献をアルファベット順に並べたい場合は、`IEEEtran` の代わりに `IEEEtranS` を指定します（学会の指定に従ってください）。

3. 保存すると、latexmk が BibTeX も含めて必要な回数だけ自動でコンパイルします。

---

## 6. VSCode を使わずにコンパイルする

ターミナルからコンパイルすることもできます（Docker Desktop の起動は必要です）。

```bash
cd .devcontainer
docker compose run --rm texlive-ja bash -c "cd /workdir/paper && latexmk main.tex"
```

`paper/main.pdf` が生成されます。

---

## 7. フォルダ構成

```
.
├── .devcontainer/
│   ├── Dockerfile          コンテナの中身（Debian + TeX Live）
│   ├── docker-compose.yml  ★ PC ごとに確認する箇所はここにコメントで記載
│   ├── devcontainer.json   VSCode（Dev Containers / LaTeX Workshop）の設定
│   └── .latexmkrc          pdfLaTeX + BibTeX でコンパイルする設定
├── paper/
│   ├── main.tex            IEEE 公式 会議論文テンプレート（本文はここに書く）
│   ├── fig1.png            テンプレート内で使っている図（不要になったら削除してOK）
│   ├── IEEEtran.cls        IEEE 公式クラスファイル（編集しないこと）
│   ├── IEEEtran.bst        IEEE 公式 BibTeX スタイル
│   ├── IEEEtranS.bst       IEEEtran.bst のソート版
│   ├── IEEEabrv.bib        IEEE 論文誌名の略称定義
│   ├── IEEEfull.bib        IEEE 論文誌名の正式名定義（IEEE への投稿では使わない）
│   ├── IEEEexample.bib     BibTeX の書き方の例
│   └── README              IEEEtran.bst の付属説明（英語）
├── .gitignore
└── README.md
```

---

## 8. 困ったとき

### コンテナのビルドが失敗する

TeX Live のダウンロード中に、ネットワークの一時的なエラーで失敗することがあります。
まずは **もう一度「コンテナーで再度開く」（または `Dev Containers: Rebuild Container`）を実行** してください。
それでも失敗する場合は、`docker-compose.yml` の `platform:` を自分の Mac に合わせて指定してみてください（[2-4](#2-4-docker-composeyml-の--を確認する) 参照）。

### コンテナ内で `git` がエラーになる

コンテナを作るときに `~/.gitconfig` が無かったため、Docker が同じ名前の **空のフォルダ** を作ってしまった可能性があります。

```bash
ls -ld ~/.gitconfig   # 先頭が d ならフォルダになっている
```

フォルダになっていた場合は、その空のフォルダを削除してから [2-3](#2-3-git-のユーザー設定があるか確認する-重要) の手順で設定し、`Dev Containers: Rebuild Container` を実行してください。

### 別の論文のコンテナと混ざる・`is already in use` というエラーで起動しない

同じ Mac で、このテンプレートを複数の論文用に clone していると、次のことが起こります。

- `name:` が同じだと、別の論文のコンテナが同じものとして扱われ、作り直されてしまう
- `container_name:` を有効にしていると、`The container name ... is already in use` というエラーで起動しない

`docker-compose.yml` の `name:`（`container_name:` を有効にしている場合はそちらも）を論文ごとに別の名前に変更し、`Dev Containers: Rebuild Container` を実行してください。

### PDF が更新されない・おかしな表示になる

中間ファイルが壊れている可能性があります。コンテナ内のターミナルで次を実行してから、もう一度保存してください。

```bash
cd /workdir/paper
latexmk -C
```

エラーの詳細は `paper/.build/main.log` で確認できます。

---

## 9. 投稿前の注意

- `main.tex` 末尾の **赤字の注意書きを含め、テンプレートの説明文はすべて削除** してから投稿してください（IEEE の公式な注意事項です）。
- `IEEEtran.cls` の余白・フォント・行間などは変更しないでください。
- ページ数の上限・匿名化（double-blind）の有無などは学会ごとに異なります。必ず各学会の Call for Papers を確認してください。
- IEEE の投稿システムでは、PDF にフォントが埋め込まれている必要があります。このテンプレートの設定（pdfLaTeX）では、すべてのフォントが埋め込まれることを確認しています。

---

## 謝辞・ライセンス

- Docker / VSCode の設定は korosuke613/texlive-ja-devcontainer-template から着想を得ています。作成に快くご許可をくださった korosuke613 様、誠にありがとうございます。
- `paper/` 内の IEEEtran 関連ファイルは IEEE が配布しているもので、LaTeX Project Public License（LPPL）v1.3 で配布されています。
