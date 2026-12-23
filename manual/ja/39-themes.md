# テーマ

テーマは、システム全体の色と背景を一度に設定する。Omarchy には二十三の美しいテーマが付属している。Omarchy メニュー（`Super + Space`）の _Appearance > Theme_ から切り替えられるほか、`Super + Ctrl + T` でテーマセレクターに直接移動することもできる。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor（btop）、ブラウザ（Chrome、Chromium、Edge、Brave）、そしてトップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面を含む Omarchy シェル全体のスタイルを決める。Obsidian については、アプリ内の _Appearance > Themes_ から Omarchy テーマを手動で選択しなければならない。

テーマには背景画像のセットが用意されており、`Super + Ctrl + W` でその中から選べる。独自のものを追加する方法については[背景](40-backgrounds.md)を参照のこと。

[追加テーマのページ](https://omarchy.org/themes/)でさらに多くのテーマを見つけたり、[独自のテーマを作成](43-making-your-own-theme.md)したりすることもできる。

### アプリアイコン

アプリランチャーとドックのアイコンはテーマの色で描画されるため、テーマと一緒に変わる。これらはアイコンセットから来ており、テーマとは別に _Appearance > Icons_ から、各セットのプレビューを見ながら、テーマを選ぶのと同じ方法で選ぶ：

- _Papercraft_ がデフォルトだ：インストールされているすべてのものが、1つのスタイルで描かれる。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形を保ち、テーマの色を取り入れる。
- _Arcade_ は同じアプリを、昔のゲーム機のような8ビットのピクセルアートで描く。
- _Original_ はすべてのアプリを、その製作者が用意したアイコンで表示する。

#### アイコンセットのインストールと作成

誰かが作ったアイコンセットは _Install > Style > Icons_（または `omarchy icons install <git url>`）でインストールでき、_Remove > Icons_ から再び削除できる。_Update > Extra Icons_ は、インストールしたセットの最新バージョンを取得する。

独自のものを作るには、アイコンを `~/.config/omarchy/icons/<name>/` に入れ、アプリごとに1ファイルとし、アプリの `.desktop` ファイル（そのランチャーエントリー）の `Icon=` 行にちなんで名前を付ける：

- `.svg` で終わるファイルは、そのまま表示される。
- `.svg.tpl` で終わるファイルは、テーマの色で描画される：色が入る場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` または `{{ icon_orange }}` と書く。
- セットをピッカーに表示するには `preview.png` を追加する。それがない場合、Omarchy はアイコンからプレビューを描画する。

デフォルトのセットである `/usr/share/omarchy/icons/papercraft/` は、始めるのに良い場所だ。デフォルトセットの1つのアイコンを変更するには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に置く。

### 起動とログイン

コンピュータの起動時にドライブのパスワードを求める画面とログイン画面も、テーマに従う。テーマを切り替えるたびに、それらはテーマの背景、テキスト、アクセント、赤の色を取り入れるため、別途選ぶべきロック解除のデザインはない。Apple Silicon Mac では、ドライブパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目を保つ。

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
