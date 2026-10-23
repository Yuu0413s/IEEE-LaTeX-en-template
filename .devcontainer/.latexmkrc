#!/usr/bin/env perl

# 基本設定、pdfLaTeXエンジンを使う(IEEEtran.cls は pdfLaTeX 前提)
$pdf_mode = 1;  # 1 = pdflatexで直接PDF生成(dvipdfmxを経由しない)
$pdflatex = 'pdflatex %O -synctex=1 -interaction=nonstopmode -file-line-error %S';
$bibtex = 'bibtex %O %B';
$makeindex = 'makeindex %O -o %D %S';

# 中間ファイルをまとめる。
$aux_dir = '.build';
