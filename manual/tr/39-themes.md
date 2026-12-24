# Temalar

Bir tema, tüm sistemin renklerini ve arka planını aynı anda ayarlar. Omarchy, yirmi üç güzel temayla birlikte gelir. Bunlar arasında Omarchy menüsünde (`Super + Space`) _Appearance > Theme_ üzerinden seçim yapabilir veya `Super + Ctrl + T` ile doğrudan tema seçiciye atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu şekillendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için, uygulama içindeki _Appearance > Themes_ üzerinden Omarchy temasını manuel olarak seçmeniz gerekir.

Temaların, `Super + Ctrl + W` kullanarak aralarında seçim yapabileceğiniz bir dizi arka plan görseli vardır. Kendinizinkileri eklemek için [arka planlara](40-backgrounds.md) bakın.

Daha da fazla temayı [ekstra temalar sayfasında](https://omarchy.org/themes/) bulabilir, hatta [kendi temanızı yapabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Setleri mevcut renklerinizle önizlemek için _Appearance > Cursors_ bölümünü açın. Varsayılan olan **Kite**, katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, kademeli kenarları ve bir piksel kum saatini Arcade simgeleriyle eşleştirir. İkisi de tema değiştirdiğinizde renklerinizi takip eder. Standart imlece dönmek için **Adwaita**'yı seçin.

Kendiniz kurduğunuz imleç temaları, bir paketten veya `~/.local/share/icons` içine, aynı seçicide kendi önizlemeleriyle görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını da çalıştırabilirsiniz. Bir seti _Install > Style > Cursors_ altında bir Git deposundan veya `omarchy cursors install <git-url>` ile kurun. Birini kaldırmak için _Remove > Cursors_ veya `omarchy cursors remove <name>` kullanın. Etkin seti kaldırmak Kite'ı geri getirir.

Masaüstü işaretçisi hemen değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa, uygulamadan çıkın ve başlatıcıdan yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları, başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal, önceki seçimi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcıdaki ve dock'taki simgeler temanızın renklerinde çizilir, bu yüzden temayla birlikte değişirler. Bunlar, temadan ayrı olarak _Appearance > Icons_ altında, her setin önizlemelerinden, tema seçtiğiniz gibi seçtiğiniz bir simge setinden gelir:

- _Papercraft_ varsayılan olandır: kurulu gelen her şey, tek bir tarzda çizilmiştir. Chrome, HEY veya YouTube gibi logosuyla bilinen uygulamalar, şeklini korur ve temanın renklerini alır.
- _Arcade_, aynı uygulamaları eski bir oyun konsolunun yapacağı gibi 8-bit piksel sanatı olarak çizer.
- _Original_, her uygulamayı yapımcısının verdiği simgeyle gösterir.

#### Simge setlerini kurma ve yapma

Başkasının yaptığı bir simge setini _Install > Style > Icons_ ile (veya `omarchy icons install <git url>`) kurabilir ve _Remove > Icons_ altında tekrar kaldırabilirsiniz. _Update > Extra Icons_, kurduğunuz setlerin en son sürümünü getirir.

Kendinizinkini yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasının (başlatıcı girdisinin) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renklerinde çizilir: bir rengin geleceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Setinizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan, Omarchy simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan set, başlamak için iyi bir yerdir. Varsayılan setin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Önyükleme ve giriş

Bilgisayar başlatılırken sürücü parolanızı soran ekran ve giriş ekranı da temayı takip eder. Her tema değiştirdiğinizde, onun arka planını, metnini, vurgu ve kırmızı renklerini alırlar, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Apple Silicon Mac'lerde, sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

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
