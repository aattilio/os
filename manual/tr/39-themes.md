# Temalar

Bir tema, tüm sistemin renklerini ve arka planını tek seferde belirler. Omarchy yirmi üç güzel temayla birlikte gelir. Bunlar arasında Omarchy menüsündeki (`Super + Space`) _Görünüm > Tema_ üzerinden seçim yapabilir ya da `Super + Ctrl + T` kullanarak doğrudan tema seçicisine atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu stillendirir: üst çubuk, menü, bildirimler, ses düzeyi ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için, Omarchy temasını uygulama içindeki _Görünüm > Temalar_ üzerinden elle seçmeniz gerekir.

Temaların, `Super + Ctrl + W` kullanarak aralarında seçim yapabileceğiniz bir dizi arka plan görseli vardır. Kendinizinkileri eklemek için bkz. [arka planlar](40-backgrounds.md).

Daha da fazla temayı [ek temalar sayfasında](https://omarchy.org/themes/) bulabilir, hatta [kendi temanızı yapabilirsiniz](43-making-your-own-theme.md).

### Uygulama simgeleri

Uygulama başlatıcısındaki ve dock'taki simgeler temanızın renklerinde çizilir, bu yüzden temayla birlikte değişirler. Bunlar bir simge setinden gelir; bu seti temadan ayrı olarak _Görünüm > Simgeler_ altından, her setin önizlemelerinden, tema seçtiğinizle aynı şekilde seçersiniz:

- _Papercraft_ varsayılandır: kurulu gelen her şey, tek bir stilde çizilmiştir. Chrome, HEY veya YouTube gibi logosuyla tanınan uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları 8-bit piksel sanatı olarak, eski bir oyun konsolunun yapacağı gibi çizer.
- _Original_ her uygulamayı, yapımcısının verdiği simgeyle gösterir.

#### Simge setlerini kurma ve yapma

Başkasının yaptığı bir simge setini _Kur > Stil > Simgeler_ (veya `omarchy icons install <git url>`) ile kurabilir ve _Kaldır > Simgeler_ altında tekrar kaldırabilirsiniz. _Güncelle > Ek Simgeler_, kurduğunuz setlerin en son sürümünü getirir.

Kendi setinizi yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasının (başlatıcı girdisinin) `Icon=` satırına göre adlandırarak yerleştirin:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renklerinde çizilir: bir rengin gideceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Setinizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan, Omarchy simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan set, başlamak için iyi bir yerdir. Varsayılan setin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Önyükleme ve giriş

Bilgisayar başladığında sürücü parolanızı soran ekran ve giriş ekranı da temayı izler. Her tema değiştirdiğinizde, temanın arka planını, metnini, vurgu ve kırmızı renklerini alırlar, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Apple Silicon Mac'lerde, sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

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
