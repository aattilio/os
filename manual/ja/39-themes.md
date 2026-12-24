# テーマ

テーマは、システム全体の色と背景を一度に設定する。Omarchy には美しいテーマが23種類用意されている。Omarchy メニュー（`Super + Space`）の_外観 > テーマ_から選ぶことも、`Super + Ctrl + T`でテーマセレクターに直接移動することもできる。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor（btop）、ブラウザ（Chrome、Chromium、Edge、Brave）、そして Omarchy シェル全体（トップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面）のスタイルを設定する。Obsidian については、アプリ内の_外観 > テーマ_から Omarchy テーマを手動で選択する必要がある。

テーマには背景画像のセットがあり、`Super + Ctrl + W`で切り替えることができる。自分の画像を追加する方法については、[背景](40-backgrounds.md)を参照すること。

さらに多くのテーマは[追加テーマのページ](https://omarchy.org/themes/)で見つけることも、[自分でテーマを作る](43-making-your-own-theme.md)こともできる。

### マウスカーソル

_外観 > カーソル_を開くと、現在の色でセットをプレビューできる。デフォルトの **Kite** は、折りたたまれたポインターと回転するリングが特徴だ。**Arcade** は、段差のある縁とピクセル風の砂時計を Arcade アイコンと組み合わせる。どちらも、テーマを変更すると色がそれに追従する。標準カーソルに戻すには **Adwaita** を選ぶ。

自分でインストールしたカーソルテーマは、パッケージからでも `~/.local/share/icons` に入れたものでも、同じピッカーに独自のプレビュー付きで表示される。それらは独自の色を保持する。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできる。Git リポジトリからセットをインストールするには、_インストール > スタイル > カーソル_を使うか、`omarchy cursors install <git-url>` を実行する。削除するには、_削除 > カーソル_を使うか、`omarchy cursors remove <name>` を実行する。使用中のセットを削除すると、Kite に戻る。

デスクトップのポインターはすぐに変わる。ウィンドウに以前のポインターがまだ表示される場合は、そのアプリを終了してランチャーから開き直す。Qt、Electron、XWayland、Flatpak アプリは、起動時に読み込んだカーソルを使い続けることがある。すでに開いていたターミナルは、以前の選択をその子プロセスに引き継ぐことがある。

### アプリアイコン

アプリランチャーとドックのアイコンはテーマの色で描画されるため、テーマと一緒に変わる。これらはアイコンセットに由来し、テーマとは別に_外観 > アイコン_から、テーマを選ぶのと同じように各セットのプレビューから選ぶ：

- _Papercraft_ がデフォルトだ：インストールされているすべてのものが、1つのスタイルで描かれる。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形を保ち、テーマの色を取り入れる。
- _Arcade_ は、同じアプリを昔のゲーム機のような8ビットピクセルアートで描く。
- _Original_ は、すべてのアプリをその制作者が用意したアイコンで表示する。

#### アイコンセットのインストールと作成

他の人が作ったアイコンセットは、_インストール > スタイル > アイコン_（または `omarchy icons install <git url>`）でインストールでき、_削除 > アイコン_で再び削除できる。_更新 > 追加アイコン_は、インストール済みセットの最新バージョンを取得する。

自分で作るには、アイコンを `~/.config/omarchy/icons/<name>/` に置く。アプリごとに1ファイルとし、アプリの `.desktop` ファイル（そのランチャーエントリ）の `Icon=` 行にちなんで名前を付ける：

- `.svg` で終わるファイルは、そのまま表示される。
- `.svg.tpl` で終わるファイルは、テーマの色で描画される：色が入る場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、または `{{ icon_orange }}` と書く。
- セットをピッカーに表示するには `preview.png` を追加する。ない場合、Omarchy はあなたのアイコンからプレビューを描画する。

デフォルトセットである `/usr/share/omarchy/icons/papercraft/` は、出発点として最適だ。デフォルトセットのアイコンを1つだけ変更するには、あなたのバージョンを `~/.config/omarchy/icons/papercraft/` に置く。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを求める画面と、ログイン画面もテーマに従う。テーマを切り替えるたびに、その背景、テキスト、アクセント、赤色が反映されるため、ロック解除用のデザインを別途選ぶ必要はない。Apple Silicon Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの外観を維持する。

### テーマ

- Tokyo Night — `themes/tokyo-night/colors.toml`
- Catppuccin — `themes/catppuccin/colors.toml`
- Lumon — `themes/lumon/colors.toml`
- Ethereal — `themes/ethereal/colors.toml`
- Everforest — `themes/everforest/colors.toml`
- Gruvbox — `themes/gruvbox/colors.toml`
- Miasma — `themes/miasma/colors.toml`
- Hackerman — `themes/hackerman/colors.toml`
- Jade Horse — `themes/jade-horse/colors.toml`
- Kanagawa — `themes/kanagawa/colors.toml`
- Nord — `themes/nord/colors.toml`
- Matte Black — `themes/matte-black/colors.toml`
- Vantablack — `themes/vantablack/colors.toml`
- Ristretto — `themes/ristretto/colors.toml`
- Retro 82 — `themes/retro-82/colors.toml`
- Flexoki Light — `themes/flexoki-light/colors.toml`
- Rose Pine — `themes/rose-pine/colors.toml`
- Catppuccin Latte — `themes/catppuccin-latte/colors.toml`
- White — `themes/white/colors.toml`
- Lupine — `themes/lupine/colors.toml`
- Solitude — `themes/solitude/colors.toml`
- Starship — `themes/starship/colors.toml`
