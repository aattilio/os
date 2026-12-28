# Temalar

Bir tema, tüm sistemin renklerini ve arka planını tek seferde belirler. Omarchy yirmi üç güzel temayla birlikte gelir. Bunlar arasında Omarchy menüsündeki _Appearance > Theme > Choose_ üzerinden seçim yapabilirsiniz (`Super + Space`) ya da `Super + Ctrl + T` kullanarak doğrudan tema seçicisine atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu biçimlendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için Omarchy temasını uygulama içindeki _Appearance > Themes_ üzerinden elle seçmeniz gerekir.

Temaların bir dizi arka plan resmi vardır ve `Super + Ctrl + W` kullanarak bunlar arasında seçim yapabilirsiniz. Kendinizinkileri eklemek için bkz. [arka planlar](40-backgrounds.md).

Daha da fazla temayı [ek temalar sayfasında](https://omarchy.org/themes/) bulabilir, hatta [kendi temanızı yapabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Mevcut renklerinizdeki setleri önizlemek için _Appearance > Cursors > Choose_ seçeneğini açın. Varsayılan olan **Kite**, katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, basamaklı kenarları ve piksel bir kum saatini Arcade simgeleriyle eşleştirir. **Monolith** sade olandır: kuyruksuz bir kama, baştan sona düz kenarlar ve sert köşeler ve bekleme için bir blok halkası. Üçü de tema değiştirdiğinizde renklerinizi takip eder. Standart imlece dönmek için **Adwaita** seçeneğini seçin.

Bir paketten veya `~/.local/share/icons` içine kendiniz kurduğunuz imleç temaları, aynı seçicide kendi önizlemeleriyle görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını da çalıştırabilirsiniz. Bir seti bir Git deposundan _Appearance > Cursors > Install_ altında veya `omarchy cursors install <git-url>` ile kurun. Birini kaldırmak için _Appearance > Cursors > Remove_ seçeneğini veya `omarchy cursors remove <name>` komutunu kullanın. Etkin seti kaldırmak Kite'ı geri getirir.

Masaüstü işaretçisi hemen değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa uygulamayı kapatın ve başlatıcıdan yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal önceki seçimi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcısındaki ve dock'taki simgeler temanızın renklerinde çizilir, bu yüzden temayla birlikte değişirler. Bunlar bir simge setinden gelir ve bu seti temadan ayrı olarak _Appearance > Icons > Choose_ altında, her setin önizlemelerinden, tema seçtiğiniz şekilde seçersiniz:

- _Papercraft_ varsayılandır: kurulu gelen her şey tek bir tarzda çizilir. Chrome, HEY veya YouTube gibi logosuyla tanınan uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları eski bir oyun konsolunun yapacağı gibi 8-bit piksel sanatı olarak çizer.
- _Original_ her uygulamayı yapımcısının verdiği simgeyle gösterir.

#### Simge setlerini kurma ve yapma

Başka birinin yaptığı bir simge setini _Appearance > Icons > Install_ ile (veya `omarchy icons install <git url>` ile) kurabilir ve _Appearance > Icons > Remove_ altında tekrar kaldırabilirsiniz. _Appearance > Icons > Update_ kurduğunuz setlerin en son sürümünü getirir.

Kendi setinizi yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasındaki (başlatıcı girdisindeki) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renklerinde çizilir: bir rengin geleceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Setinizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan Omarchy simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan set başlamak için iyi bir yerdir. Varsayılan setin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Açılış ve giriş

Bilgisayar başladığında sürücü parolanızı isteyen ekran ve giriş ekranı da temayı takip eder. Temayı her değiştirdiğinizde bunlar temanın arka planını, metin, vurgu ve kırmızı renklerini ve varsa Omarchy logosu yerine kendi resmini alır, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Bir temanın kapatma ekranı için de bir resmi olabilir. Apple Silicon Mac'lerde sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

### Temalar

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
