# Tema

Tema menetapkan warna dan latar belakang keseluruhan sistem sekali gus. Omarchy dilengkapi dengan dua puluh tiga tema yang cantik. Anda boleh memilih antara tema-tema tersebut melalui _Penampilan > Tema_ dalam menu Omarchy (`Super + Space`) atau terus melompat ke pemilih tema menggunakan `Super + Ctrl + T`.

Setiap tema menggayakan desktop, terminal, Neovim, Activity Monitor (btop), pelayar anda (Chrome, Chromium, Edge atau Brave), dan keseluruhan shell Omarchy: bar atas, menu, pemberitahuan, popup kelantangan dan kecerahan, serta skrin kunci. Untuk Obsidian, anda mesti memilih tema Omarchy secara manual melalui _Penampilan > Tema_ di dalam aplikasi itu.

Tema mempunyai set imej latar belakang yang boleh anda pilih menggunakan `Super + Ctrl + W`. Lihat [latar belakang](40-backgrounds.md) untuk menambah latar belakang anda sendiri.

Anda boleh menemui lebih banyak lagi tema di [halaman tema tambahan](https://omarchy.org/themes/) atau bahkan [buat tema anda sendiri](43-making-your-own-theme.md).

### Ikon aplikasi

Ikon dalam pelancar aplikasi dan dok dilukis dalam warna tema anda, jadi ia berubah mengikut tema itu. Ia datang daripada set ikon, yang anda pilih secara berasingan daripada tema di bawah _Penampilan > Ikon_, daripada pratonton setiap set, dengan cara yang sama seperti anda memilih tema:

- _Papercraft_ ialah tetapan lalai: semua yang dipasang, dilukis dalam satu gaya. Aplikasi yang dikenali melalui logonya, seperti Chrome, HEY atau YouTube, mengekalkan bentuknya dan mengambil warna tema.
- _Arcade_ melukis aplikasi yang sama sebagai seni piksel 8-bit, seperti yang dilakukan oleh konsol permainan lama.
- _Original_ menunjukkan setiap aplikasi dengan ikon yang diberikan oleh pembuatnya.

#### Memasang dan membuat set ikon

Anda boleh memasang set ikon yang telah dibuat oleh orang lain dengan _Pasang > Gaya > Ikon_ (atau `omarchy icons install <git url>`), dan mengalih keluarnya semula di bawah _Buang > Ikon_. _Kemas Kini > Ikon Tambahan_ mendapatkan versi terkini bagi set yang telah anda pasang.

Untuk membuat set ikon anda sendiri, letakkan ikon anda dalam `~/.config/omarchy/icons/<name>/`, satu fail bagi setiap aplikasi, dinamakan mengikut baris `Icon=` pada fail `.desktop` aplikasi itu (entri pelancarnya):

- Fail yang berakhir dengan `.svg` ditunjukkan sebagaimana adanya.
- Fail yang berakhir dengan `.svg.tpl` dilukis dalam warna tema: tulis `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` atau `{{ icon_orange }}` di tempat warna sepatutnya diletakkan.
- Tambahkan `preview.png` untuk menunjukkan set anda dalam pemilih. Tanpa fail itu, Omarchy melukis pratonton daripada ikon anda.

Set lalai dalam `/usr/share/omarchy/icons/papercraft/` ialah tempat yang baik untuk bermula. Untuk menukar satu ikon daripada set lalai, letakkan versi anda dalam `~/.config/omarchy/icons/papercraft/`.

### But dan log masuk

Skrin yang meminta kata laluan pemacu anda apabila komputer dimulakan, dan skrin log masuk, turut mengikut tema. Setiap kali anda bertukar tema, skrin-skrin itu mengambil latar belakang, teks, aksen dan warna merahnya, jadi tiada reka bentuk buka kunci berasingan untuk dipilih. Pada Mac Apple Silicon, skrin kata laluan pemacu mengekalkan rupa lalai Omarchy walau apa pun temanya.

### Tema-tema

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
