# Temalar

Bir tema, tüm sistemin renklerini ve arka planını aynı anda belirler. Omarchy, yirmi sekiz güzel temayla gelir. Omarchy menüsünde (`Super + Space`) _Görünüm > Tema > Seç_ yoluyla bunlar arasında seçim yapabilir veya `Super + Ctrl + T` kullanarak doğrudan tema seçicisine atlayabilirsiniz.

Her tema masaüstünü, terminali, Neovim'i, Activity Monitor'ü (btop), tarayıcınızı (Chrome, Chromium, Edge veya Brave) ve tüm Omarchy kabuğunu şekillendirir: üst çubuk, menü, bildirimler, ses ve parlaklık açılır pencereleri ve kilit ekranı. Obsidian için, uygulamanın içindeki _Görünüm > Temalar_ yoluyla Omarchy temasını elle seçmeniz gerekir.

Temaların, `Super + Ctrl + W` kullanarak aralarında seçim yapabileceğiniz bir dizi arka plan resmi vardır. Kendinizinkileri eklemek için bkz. [arka planlar](40-backgrounds.md).

_Vintage Machines_, sona yakın, kendine ait bir karttır. Açmak için `Enter` tuşuna basın ve tüm masaüstünü kendi simgeleri, işaretçileri, başlık çubukları, çubuğu, ekran koruyucusu ve kilit ekranıyla başka bir bilgisayara dönüştüren _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ve _Omac OS X_ arasından seçim yapın. `Escape` geri döner.

Son kart olan _Daha fazla tema_, topluluğun [themes.omarchy.org](https://themes.omarchy.org) üzerinde yaptığı temaları açar. Aramak için yazın ve seçtiğinizi kurup ona geçmek için `Enter` tuşuna basın. _Görünüm > Tema > Güncelle_, bunların en yeni sürümlerini alır. Ayrıca [kendi temanızı da yapabilirsiniz](43-making-your-own-theme.md).

### Fare imleçleri

Setleri geçerli renklerinizde önizlemek için _Görünüm > İmleçler > Seç_ yolunu açın. Varsayılan olan **Kite**, katlanmış bir işaretçiye ve dönen bir halkaya sahiptir. **Arcade**, basamaklı kenarları ve bir piksel kum saatini Arcade simgeleriyle eşleştirir. **Monolith** sade olandır: kuyruksuz bir kama, baştan sona düz kenarlar ve sert köşeler ve bekleme için bloklardan oluşan bir halka. Üçü de tema değiştirdiğinizde renklerinizi izler. Standart imlece dönmek için **Adwaita** seçeneğini seçin.

Bir paketten veya `~/.local/share/icons` içine kendiniz kurduğunuz imleç temaları, aynı seçicide kendi önizlemeleriyle görünür. Kendi renklerini korurlar.

Ayrıca `omarchy cursors list`, `omarchy cursors current` ve `omarchy cursors set Kite` komutlarını da çalıştırabilirsiniz. Bir seti bir Git deposundan _Görünüm > İmleçler > Kur_ altında veya `omarchy cursors install <git-url>` ile kurun. Birini kaldırmak için _Görünüm > İmleçler > Kaldır_ yolunu veya `omarchy cursors remove <name>` komutunu kullanın. Etkin seti kaldırmak Kite'ı geri getirir.

Masaüstü işaretçisi hemen değişir. Bir pencere hâlâ önceki işaretçiyi gösteriyorsa, uygulamadan çıkın ve başlatıcıdan yeniden açın. Qt, Electron, XWayland ve Flatpak uygulamaları, başlangıçta yükledikleri imleci koruyabilir. Zaten açık olan bir terminal, önceki seçimi alt süreçlerine aktarabilir.

### Uygulama simgeleri

Uygulama başlatıcısındaki ve dock'taki simgeler, temanızın renklerinde çizilir, bu yüzden temayla birlikte değişirler. Bunlar, temadan ayrı olarak _Görünüm > Simgeler > Seç_ altında, her setin önizlemelerinden, bir tema seçtiğiniz şekilde seçtiğiniz bir simge setinden gelir:

- _Papercraft_ varsayılandır: kurulu olarak gelen her şey, tek bir tarzda çizilir. Chrome, HEY veya YouTube gibi logosuyla tanınan uygulamalar şeklini korur ve temanın renklerini alır.
- _Arcade_, aynı uygulamaları eski bir oyun konsolunun yapacağı gibi 8-bit piksel sanatı olarak çizer.
- _Original_, her uygulamayı yapımcısının ona verdiği simgeyle gösterir.

#### Simge setlerini kurma ve oluşturma

Başka birinin yaptığı bir simge setini _Görünüm > Simgeler > Kur_ ile (veya `omarchy icons install <git url>` ile) kurabilir ve _Görünüm > Simgeler > Kaldır_ altında yeniden kaldırabilirsiniz. _Görünüm > Simgeler > Güncelle_, kurduğunuz setlerin en son sürümünü getirir.

Kendinizinkini yapmak için simgelerinizi `~/.config/omarchy/icons/<name>/` içine, uygulama başına bir dosya olacak şekilde, uygulamanın `.desktop` dosyasının (başlatıcı girdisi) `Icon=` satırına göre adlandırarak koyun:

- `.svg` ile biten bir dosya olduğu gibi gösterilir.
- `.svg.tpl` ile biten bir dosya temanın renklerinde çizilir: bir rengin gideceği yere `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` veya `{{ icon_orange }}` yazın.
- Setinizi seçicide göstermek için bir `preview.png` ekleyin. Biri olmadan Omarchy, simgelerinizden bir önizleme çizer.

`/usr/share/omarchy/icons/papercraft/` içindeki varsayılan set, başlamak için iyi bir yerdir. Varsayılan setin tek bir simgesini değiştirmek için kendi sürümünüzü `~/.config/omarchy/icons/papercraft/` içine koyun.

### Önyükleme ve giriş

Bilgisayar başladığında sürücü parolanızı isteyen ekran ve giriş ekranı da temayı izler. Tema her değiştirdiğinizde, bunlar temanın arka planını, metin, vurgu ve kırmızı renklerini ve varsa Omarchy logosunun yerine kendi resmini alır, bu yüzden seçilecek ayrı bir kilit açma tasarımı yoktur. Bir temanın kapatma ekranı için de bir resmi olabilir. Apple Silicon Mac'lerde, sürücü parolası ekranı tema ne olursa olsun Omarchy'nin varsayılan görünümünü korur.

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
