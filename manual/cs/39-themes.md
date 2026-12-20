# Témata

Téma nastaví barvy a pozadí celého systému naráz. Omarchy obsahuje dvacet tři krásných témat. Mezi nimi můžete vybírat přes _Vzhled > Téma_ v nabídce Omarchy (`Super + Space`) nebo skočit rovnou do výběru témat pomocí `Super + Ctrl + T`.

Každé téma upraví vzhled plochy, terminálu, Neovimu, Activity Monitoru (btop), vašeho prohlížeče (Chrome, Chromium, Edge nebo Brave) a celého shellu Omarchy: horní lišty, nabídky, oznámení, vyskakovacích oken hlasitosti a jasu i zamykací obrazovky. V Obsidianu musíte téma Omarchy vybrat ručně přes _Vzhled > Témata_ přímo v aplikaci.

Témata mají sadu obrázků na pozadí, mezi kterými můžete přepínat pomocí `Super + Ctrl + W`. Přidání vlastních popisují [pozadí](40-backgrounds.md).

Ještě více témat najdete na [stránce s dalšími tématy](https://omarchy.org/themes/) nebo si dokonce [vytvořte vlastní téma](43-making-your-own-theme.md).

### Ikony aplikací

Ikony ve spouštěči aplikací a v doku jsou vykreslené v barvách vašeho tématu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou si vybíráte samostatně, odděleně od tématu, v části _Vzhled > Ikony_ z náhledů jednotlivých sad, stejně jako si vybíráte téma:

- _Papercraft_ je výchozí: vše, co je nainstalované, vykreslené v jednom stylu. Aplikace známé svým logem, jako Chrome, HEY nebo YouTube, si zachovají jeho tvar a převezmou barvy tématu.
- _Arcade_ vykresluje stejné aplikace jako 8bitový pixel art, jako by to dělala stará herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon, kterou vytvořil někdo jiný, můžete nainstalovat přes _Instalace > Styl > Ikony_ (nebo příkazem `omarchy icons install <git url>`) a opět ji odebrat v části _Odebrat > Ikony_. _Aktualizace > Extra ikony_ stáhne nejnovější verzi sad, které máte nainstalované.

Chcete-li vytvořit vlastní, umístěte své ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` dané aplikace (její položce spouštěče):

- Soubor končící na `.svg` se zobrazí tak, jak je.
- Soubor končící na `.svg.tpl` se vykreslí v barvách tématu: tam, kam patří barva, napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}`.
- Přidejte `preview.png`, aby se vaše sada zobrazovala ve výběru. Bez něj Omarchy náhled vykreslí z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým místem, odkud začít. Chcete-li změnit jednu ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spouštění a přihlášení

Obrazovka, která při startu počítače žádá heslo k disku, i přihlašovací obrazovka se řídí tématem také. Při každé změně tématu převezmou jeho pozadí, text, akcentní a červené barvy, takže není potřeba vybírat žádný samostatný vzhled odemykání. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku zachová výchozí vzhled Omarchy bez ohledu na téma.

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
