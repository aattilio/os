# Temalar

Bir tema, tüm sistemin renklerini ve arka planını aynı anda belirler. Omarchy yirmi üç güzel temayla gelir. Bunlar arasında Omarchy menüsündeki (`Super + Space`) _Appearance > Theme_ üzerinden seçim yapabilir veya `Super + Ctrl + T` ile doğrudan tema seçiciye atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve Omarchy kabuğunun tamamını biçimlendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için Omarchy temasını uygulama içindeki _Appearance > Themes_ üzerinden elle seçmeniz gerekir.

Temaların, `Super + Ctrl + W` ile aralarında seçim yapabileceğiniz bir dizi arka plan görseli vardır. Kendinizinkileri eklemek için bkz. [arka planlar](40-backgrounds.md).

Daha da fazla temayı [ek temalar sayfasında](https://omarchy.org/themes/) bulabilir, hatta [kendi temanızı yapabilirsiniz](43-making-your-own-theme.md).

### Uygulama simgeleri

Uygulama başlatıcıdaki ve dock'taki simgeler temanızın renkleriyle çizilir, bu yüzden temayla birlikte değişirler. Bunlar, temadan ayrı olarak _Appearance > Icons_ altında, her kümenin önizlemelerinden, tema seçtiğiniz gibi seçtiğiniz bir simge kümesinden gelir:

- _Papercraft_ varsayılandır: kurulu gelen her şey, tek bir üslupla çizilmiştir. Chrome, HEY veya YouTube gibi logosuyla tanınan uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları eski bir oyun konsolunun yapacağı gibi 8-bit piksel sanatı olarak çizer.
- _Original_ her uygulamayı yapımcısının verdiği simgeyle gösterir.

#### Simge kümelerini kurma ve yapma

Başkasının yaptığı bir simge kümesini _Install > Style > Icons_ ile (veya `omarchy icons install <git url>`) kurabilir ve _Remove > Icons_ altında tekrar kaldırabilirsiniz. _Update > Extra Icons_, kurduğunuz kümelerin en son sürümünü getirir.

Kendinizinkini yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasındaki (başlatıcı girdisindeki) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renkleriyle çizilir: bir rengin gideceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Kümenizi seçicide göstermek için bir `preview.png` ekleyin. Bir tane yoksa, Omarchy simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan küme, başlamak için iyi bir yerdir. Varsayılan kümenin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Açılış ve giriş

Bilgisayar başladığında sürücü parolanızı isteyen ekran ve giriş ekranı da temayı takip eder. Temayı her değiştirdiğinizde, onun arka planını, metin, vurgu ve kırmızı renklerini alırlar, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Apple Silicon Mac'lerde sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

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
