# Temalar

Bir tema, tüm sistemin renklerini ve arka planını tek seferde ayarlar. Omarchy, yirmi üç güzel temayla birlikte gelir. Bunlar arasında Omarchy menüsündeki (`Super + Space`) _Görünüm > Tema > Seç_ yoluyla seçim yapabilir veya `Super + Ctrl + T` kullanarak doğrudan tema seçicisine atlayabilirsiniz.

Her tema masaüstüne, terminale, Neovim'e, Activity Monitor'a (btop), tarayıcınıza (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğuna stil verir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için Omarchy temasını uygulama içindeki _Görünüm > Temalar_ yolundan elle seçmeniz gerekir.

Temaların, `Super + Ctrl + W` kullanarak aralarında seçim yapabileceğiniz bir arka plan görselleri seti vardır. Kendi görsellerinizi eklemek için [arka planlar](40-backgrounds.md) sayfasına bakın.

Daha da fazla temayı [ekstra temalar sayfasında](https://omarchy.org/themes/) bulabilir, hatta [kendi temanızı yapabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Setleri mevcut renklerinizle önizlemek için _Görünüm > İmleçler > Seç_ yolunu açın. **Kite**, varsayılan olan, katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, basamaklı kenarları ve bir piksel kum saatini Arcade simgeleriyle eşleştirir. **Monolith** ağırbaşlı olandır: kuyruksuz bir kama, baştan sona düz kenarlar ve sert köşeler ve bekleme için bloklardan oluşan bir halka. Üçü de siz tema değiştirdiğinizde renklerinizi takip eder. Standart imlece dönmek için **Adwaita**'yı seçin.

Bir paketten veya `~/.local/share/icons` içine kendiniz kurduğunuz imleç temaları, aynı seçicide kendi önizlemeleriyle görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını çalıştırabilirsiniz. Bir seti bir Git deposundan _Görünüm > İmleçler > Kur_ altından veya `omarchy cursors install <git-url>` ile kurun. Birini kaldırmak için _Görünüm > İmleçler > Kaldır_ yolunu veya `omarchy cursors remove <name>` komutunu kullanın. Etkin seti kaldırmak Kite'ı geri getirir.

Masaüstü işaretçisi anında değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa uygulamadan çıkın ve onu başlatıcıdan yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları, başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal, önceki seçimi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcısındaki ve dock'taki simgeler temanızın renkleriyle çizilir, bu yüzden temayla birlikte değişirler. Bunlar bir simge setinden gelir; bu seti temadan ayrı olarak, _Görünüm > Simgeler > Seç_ altından, her setin önizlemelerinden, tema seçtiğiniz gibi seçersiniz:

- _Papercraft_ varsayılan olandır: kurulu gelen her şey, tek bir stilde çizilmiştir. Chrome, HEY veya YouTube gibi logosuyla tanınan uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_ aynı uygulamaları, eski bir oyun konsolunun yapacağı gibi 8-bit piksel sanatı olarak çizer.
- _Original_ her uygulamayı, yapımcısının ona verdiği simgeyle gösterir.

#### Simge setlerini kurma ve yapma

Başkasının yaptığı bir simge setini _Görünüm > Simgeler > Kur_ ile (veya `omarchy icons install <git url>`) kurabilir ve _Görünüm > Simgeler > Kaldır_ altından tekrar kaldırabilirsiniz. _Görünüm > Simgeler > Güncelle_, kurduğunuz setlerin en son sürümünü getirir.

Kendi setinizi yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine koyun; her uygulama için bir dosya, adını uygulamanın `.desktop` dosyasının (başlatıcı girdisinin) `Icon=` satırından alacak şekilde:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renkleriyle çizilir: bir rengin gideceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Setinizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan Omarchy, simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan set, başlamak için iyi bir yerdir. Varsayılan setin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Açılış ve giriş

Bilgisayar başladığında sürücü parolanızı soran ekran ve giriş ekranı da temayı takip eder. Her tema değiştirdiğinizde bunlar temanın arka plan, metin, vurgu ve kırmızı renklerini alır, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Apple Silicon Mac'lerde sürücü parolası ekranı, tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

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
