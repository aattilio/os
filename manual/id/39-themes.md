# Tema

Sebuah tema mengatur warna dan latar belakang seluruh sistem sekaligus. Omarchy hadir dengan dua puluh tiga tema yang indah. Anda dapat memilih di antaranya melalui _Appearance > Theme > Choose_ di menu Omarchy (`Super + Space`) atau langsung membuka pemilih tema menggunakan `Super + Ctrl + T`.

Setiap tema mengatur gaya desktop, terminal, Neovim, Activity Monitor (btop), browser Anda (Chrome, Chromium, Edge atau Brave), dan seluruh shell Omarchy: bar atas, menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Untuk Obsidian, Anda harus memilih tema Omarchy secara manual melalui _Appearance > Themes_ di dalam aplikasi.

Tema memiliki kumpulan gambar latar belakang yang dapat Anda pilih menggunakan `Super + Ctrl + W`. Lihat [latar belakang](40-backgrounds.md) untuk menambahkan milik Anda sendiri.

Anda dapat menemukan lebih banyak tema lagi di [halaman tema tambahan](https://omarchy.org/themes/) atau bahkan [membuat tema Anda sendiri](43-making-your-own-theme.md).

### Kursor mouse

Buka _Appearance > Cursors > Choose_ untuk melihat pratinjau set dalam warna Anda saat ini. **Kite**, yang merupakan bawaan, memiliki penunjuk terlipat dan cincin yang berputar. **Arcade** memadukan tepi berjenjang dan jam pasir piksel dengan ikon Arcade. **Monolith** adalah yang kalem: baji tanpa ekor, tepi lurus dan sudut tegas di seluruhnya, serta cincin balok untuk menunggu. Ketiganya mengikuti warna Anda saat Anda berganti tema. Pilih **Adwaita** untuk kembali ke kursor standar.

Tema kursor yang Anda pasang sendiri, dari sebuah paket atau ke `~/.local/share/icons`, akan muncul di pemilih yang sama dengan pratinjaunya sendiri. Tema tersebut mempertahankan warnanya sendiri.

Anda juga dapat menjalankan `omarchy cursors list`, `omarchy cursors current` dan `omarchy cursors set Kite`. Pasang sebuah set dari repositori Git melalui _Appearance > Cursors > Install_ atau dengan `omarchy cursors install <git-url>`. Untuk menghapusnya, gunakan _Appearance > Cursors > Remove_ atau `omarchy cursors remove <name>`. Menghapus set yang aktif akan mengembalikan Kite.

Penunjuk desktop berubah seketika. Jika sebuah jendela masih menampilkan penunjuk sebelumnya, keluar dan buka kembali aplikasi dari peluncur. Aplikasi Qt, Electron, XWayland dan Flatpak dapat mempertahankan kursor yang dimuatnya saat memulai. Terminal yang sudah terbuka dapat meneruskan pilihan sebelumnya ke proses turunannya.

### Ikon aplikasi

Ikon-ikon di peluncur aplikasi dan dock digambar dalam warna tema Anda, sehingga ikut berubah bersama tema. Ikon-ikon tersebut berasal dari sebuah set ikon, yang Anda pilih secara terpisah dari tema melalui _Appearance > Icons > Choose_, dari pratinjau setiap set, dengan cara yang sama seperti Anda memilih tema:

- _Papercraft_ adalah bawaannya: semua yang terpasang, digambar dalam satu gaya. Aplikasi yang dikenal dari logonya, seperti Chrome, HEY, atau YouTube, mempertahankan bentuknya dan mengambil warna tema.
- _Arcade_ menggambar aplikasi yang sama sebagai seni piksel 8-bit, seperti yang dilakukan konsol game lama.
- _Original_ menampilkan setiap aplikasi dengan ikon yang diberikan oleh pembuatnya.

#### Memasang dan membuat set ikon

Anda dapat memasang set ikon buatan orang lain dengan _Appearance > Icons > Install_ (atau `omarchy icons install <git url>`), dan menghapusnya lagi melalui _Appearance > Icons > Remove_. _Appearance > Icons > Update_ mengambil versi terbaru dari set yang telah Anda pasang.

Untuk membuat milik Anda sendiri, letakkan ikon Anda di `~/.config/omarchy/icons/<name>/`, satu file per aplikasi, dinamai sesuai baris `Icon=` pada file `.desktop` aplikasi tersebut (entri peluncurnya):

- File yang berakhiran `.svg` ditampilkan apa adanya.
- File yang berakhiran `.svg.tpl` digambar dalam warna tema: tulis `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` atau `{{ icon_orange }}` di tempat sebuah warna ditempatkan.
- Tambahkan `preview.png` untuk menampilkan set Anda di pemilih. Tanpa file tersebut, Omarchy akan menggambar pratinjau dari ikon-ikon Anda.

Set bawaan di `/usr/share/omarchy/icons/papercraft/` adalah tempat yang baik untuk memulai. Untuk mengubah satu ikon dari set bawaan, letakkan versi Anda di `~/.config/omarchy/icons/papercraft/`.

### Boot dan login

Layar yang meminta kata sandi drive Anda saat komputer menyala, dan layar login, juga mengikuti tema. Setiap kali Anda berganti tema, keduanya mengambil warna latar belakang, teks, aksen, dan merah dari tema tersebut, sehingga tidak ada desain buka kunci terpisah yang perlu dipilih. Di Mac Apple Silicon, layar kata sandi drive mempertahankan tampilan bawaan Omarchy apa pun temanya.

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
