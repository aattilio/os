# Motivy

Motiv nastavuje barvy a pozadí celého systému najednou. Omarchy přichází s dvaceti třemi krásnými motivy. Můžete mezi nimi vybírat přes _Vzhled > Motiv_ v nabídce Omarchy (`Super + Space`) nebo skočit přímo do výběru motivu pomocí `Super + Ctrl + T`.

Každý motiv nastyluje plochu, terminál, Neovim, Sledování aktivity (btop), váš prohlížeč (Chrome, Chromium, Edge nebo Brave) a celé prostředí Omarchy: horní lištu, nabídku, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. V aplikaci Obsidian musíte motiv Omarchy vybrat ručně přes _Appearance > Themes_ uvnitř aplikace.

Motivy mají sadu obrázků na pozadí, mezi kterými můžete vybírat pomocí `Super + Ctrl + W`. Viz [pozadí](40-backgrounds.md), kde se dozvíte, jak přidat vlastní.

Ještě více motivů najdete na [stránce s dalšími motivy](https://omarchy.org/themes/) nebo si dokonce [vytvořte vlastní motiv](43-making-your-own-theme.md).

### Kurzor myši

Otevřete _Vzhled > Kurzor_, abyste si prohlédli náhled sad v aktuálních barvách. **Kite**, výchozí, má skládaný ukazatel a rotující kroužek. **Arcade** kombinuje stupňovité hrany a pixelové přesýpací hodiny s ikonami Arcade. Obě sady následují vaše barvy, když změníte motiv. Zvolte **Adwaita**, chcete-li se vrátit ke standardnímu kurzoru.

Sady kurzorů, které si nainstalujete sami, z balíčku nebo do `~/.local/share/icons`, se ve stejném výběru zobrazí s vlastním náhledem. Zachovávají si své vlastní barvy.

Můžete také spustit `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z repozitáře Git nainstalujete přes _Instalovat > Styl > Kurzor_ nebo příkazem `omarchy cursors install <git-url>`. K odstranění jedné použijte _Odebrat > Kurzor_ nebo `omarchy cursors remove <name>`. Odstranění aktivní sady vrátí Kite zpět.

Ukazatel na ploše se změní okamžitě. Pokud okno stále ukazuje předchozí ukazatel, ukončete aplikaci a znovu ji otevřete ze spouštěče. Aplikace Qt, Electron, XWayland a Flatpak si mohou ponechat kurzor, který načetly při spuštění. Terminál, který jste už měli otevřený, může předchozí volbu předat svým potomkům.

### Ikony aplikací

Ikony ve spouštěči aplikací a v doku jsou vykresleny v barvách vašeho motivu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou si vybíráte odděleně od motivu přes _Vzhled > Ikony_, z náhledů každé sady, stejným způsobem, jako si vybíráte motiv:

- _Papercraft_ je výchozí: vše, co je nainstalováno, nakreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si zachovávají svůj tvar a přebírají barvy motivu.
- _Arcade_ vykresluje tytéž aplikace jako 8bitové pixelové umění, jako by to udělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat přes _Instalovat > Styl > Ikony_ (nebo `omarchy icons install <git url>`) a opět ji odebrat přes _Odebrat > Ikony_. _Aktualizovat > Extra ikony_ stáhne nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní, umístěte své ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` aplikace (její položce spouštěče):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se vykreslí v barvách motivu: napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}` tam, kam patří barva.
- Přidejte `preview.png`, aby se vaše sada zobrazila ve výběru. Bez něj Omarchy vykreslí náhled z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým místem, odkud začít. Chcete-li změnit jednu ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spouštění a přihlášení

Obrazovka, která při spuštění počítače žádá heslo k vašemu disku, a přihlašovací obrazovka následují motiv také. Při každé změně motivů převezmou jeho barvy pozadí, textu, akcentu a červenou, takže není třeba vybírat žádný samostatný návrh odemykání. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Témata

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
