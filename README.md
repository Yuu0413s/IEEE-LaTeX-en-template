# bigcomp2027-LaTeX-en-template

IEEE 公式の会議論文テンプレート(IEEEtran)を、Docker + VSCode でコンパイルするためのテンプレートです。

## 動作確認環境

- Macbook Air 2022 (OS version : macOS 15.7.1)
- Visual Studio Code (version : 1.103.2) ※以降 VSCode
- Docker(version : 28.3.3)
- Dev Containers(version : 0.422.1)

## 概要

動作動画

https://github.com/user-attachments/assets/0adf94f3-63d3-4485-8cf8-b31578a29d35

これはローカルでLaTeXを用いて文書を編集するための、DockerやVSCodeの設定ファイル群です。

この設定ファイルを任意の場所に配置し、VSCode上で操作を行えば、VScodeをエディターとして、IEEE形式の英語論文(pdfLaTeX)の編集やコンパイルが行えるようにしてあります。

`paper/` には IEEE 公式の会議論文テンプレート(Template version as of 6/27/2024, IEEEtran.cls V1.8b)と、IEEE 公式の BibTeX スタイル(IEEEtran.bst V1.12)を同梱しています。

```
.
├── .devcontainer/
│   ├── Dockerfile          TeX Live(Debian bookworm)の環境
│   ├── docker-compose.yml  ★環境ごとに確認する箇所はここにコメントで記載
│   ├── devcontainer.json   VSCode(Dev Containers / LaTeX Workshop)の設定
│   └── .latexmkrc          pdfLaTeX + BibTeX でコンパイルする設定
└── paper/
    ├── main.tex            IEEE 公式会議論文テンプレート(本文はここに書く)
    ├── fig1.png            テンプレート内で使っている図
    ├── IEEEtran.cls        IEEE 公式クラスファイル
    ├── IEEEtran.bst        IEEE 公式 BibTeX スタイル(IEEEtranS.bst はソート版)
    ├── IEEEabrv.bib        IEEE 論文誌名の略称定義
    ├── IEEEfull.bib / IEEEexample.bib / README  BibTeX スタイルの付属ファイル
```

着想は korosuke613/texlive-ja-devcontainer-templateより得ています。
そちらがVSCodeのバージョンアップデートにより動作しなくなってしまったため、同等の機能を持ったものを再現するために作成したものとなっています。

このファイル群の作成に快くご許可をくださったkorosuke613様、誠にありがとうございます。

## 手順

VSCodeとDockerはbrewなどを経由してインストールしてある前提です。

0. `.devcontainer/docker-compose.yml` を開き、「★」の付いたコメントを確認する(多くの場合は変更不要)。特に `~/.gitconfig` が無い Mac では、先に `git config --global user.name` / `user.email` を設定してください。
1. VSCodeの拡張機能のDev-Containerをインストールする。
2. upLaTeX環境を作りたいディレクトリで、git cloneコマンドなどを用いてこのリポジトリをクローンする。
3. VSCode上のポップアップ(右下)が出てくるはずなので、「コンテナで再度開く」を選択する。(もしでてこなかった場合、vscodeの最も左下の><のようなマークを押せばプルダウンメニューが出てきて、「コンテナで再度開く」が選べるようになります。)
4. 十分な回線速度があれば、5分ほどでコンテナが完成する。
5. 自動的にコンテナ内部に接続された状態になるので、`paper/main.tex` を開いて保存するとコンパイルされ、`paper/main.pdf` が生成されます。中間ファイルは `paper/.build/` にまとめられます。

## BibTeX を使う場合

公式テンプレートは `thebibliography` で参考文献を直接書いています。`.bib` ファイルで管理したい場合は、`paper/references.bib` を作成し、`main.tex` の `\begin{thebibliography}` 〜 `\end{thebibliography}` を次に置き換えてください。

```latex
\bibliographystyle{IEEEtran}
\bibliography{IEEEabrv,references}
```

## 投稿前の注意

- `main.tex` 末尾の赤字の注意書きを含め、テンプレートの説明文はすべて削除してから投稿してください。
- 学会ごとの指定(ページ数・匿名化など)は、各学会の Call for Papers を確認してください。
