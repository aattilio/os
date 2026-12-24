# Témata

Téma nastavuje barvy a pozadí celého systému najednou. Omarchy přichází s dvaceti třemi krásnými tématy. Vybrat si mezi nimi můžete přes _Vzhled > Téma > Vybrat_ v nabídce Omarchy (`Super + Space`) nebo přejít přímo do výběru tématu pomocí `Super + Ctrl + T`.

Každé téma upravuje vzhled plochy, terminálu, aplikace Neovim, Monitoru aktivity (btop), vašeho prohlížeče (Chrome, Chromium, Edge nebo Brave) a celého prostředí Omarchy: horní lišty, nabídky, oznámení, vyskakovacích oken pro hlasitost a jas a zamykací obrazovky. V aplikaci Obsidian musíte téma Omarchy vybrat ručně přes _Vzhled > Témata_ uvnitř aplikace.

Témata mají sadu obrázků na pozadí, mezi kterými můžete vybírat pomocí `Super + Ctrl + W`. Vlastní obrázky můžete přidat podle návodu na stránce [pozadí](40-backgrounds.md).

Další témata najdete na [stránce s dalšími tématy](https://omarchy.org/themes/), případně si můžete [vytvořit téma vlastní](43-making-your-own-theme.md).

### Kurzory myši

Otevřete _Vzhled > Kurzory > Vybrat_, abyste si mohli prohlédnout sady v aktuálních barvách. **Kite**, výchozí sada, má skládaný ukazatel a točící se kroužek. **Arcade** kombinuje stupňovité hrany a pixelové přesýpací hodiny s ikonami Arcade. Obě sady se při změně tématu řídí vašimi barvami. Chcete-li se vrátit ke standardnímu kurzoru, zvolte **Adwaita**.

Témata kurzorů, která si nainstalujete sami, z balíčku nebo do `~/.local/share/icons`, se zobrazí ve stejném nástroji pro výběr i se svým vlastním náhledem. Ponechávají si své vlastní barvy.

Můžete také spustit `omarchy cursors list`, `omarchy cursors current` a `omarchy cursors set Kite`. Sadu z repozitáře Git nainstalujete přes _Vzhled > Kurzory > Instalovat_ nebo pomocí `omarchy cursors install <git-url>`. K odebrání sady použijte _Vzhled > Kurzory > Odebrat_ nebo `omarchy cursors remove <name>`. Odebráním aktivní sady se obnoví Kite.

Ukazatel na ploše se změní okamžitě. Pokud některé okno stále zobrazuje předchozí ukazatel, aplikaci ukončete a znovu ji otevřete ze spouštěče aplikací. Aplikace Qt, Electron, XWayland a Flatpak si mohou ponechat kurzor, který si načetly při spuštění. Terminál, který už máte otevřený, může předchozí volbu předat svým dceřiným procesům.

### Ikony aplikací

Ikony ve spouštěči aplikací a v doku jsou vykreslené v barvách vašeho tématu, takže se mění spolu s ním. Pocházejí ze sady ikon, kterou si vybíráte nezávisle na tématu přes _Vzhled > Ikony > Vybrat_ z náhledů jednotlivých sad, stejně jako si vybíráte téma:

- _Papercraft_ je výchozí sada: všechno, co je nainstalované, je vykreslené v jednom stylu. Aplikace známé svým logem, jako jsou Chrome, HEY nebo YouTube, si ponechávají svůj tvar a přebírají barvy tématu.
- _Arcade_ vykresluje tytéž aplikace jako 8bitový pixel art, jako by pocházely ze staré herní konzole.
- _Original_ zobrazuje každou aplikaci s ikonou, kterou jí dal její tvůrce.

#### Instalace a tvorba sad ikon

Sadu ikon vytvořenou někým jiným můžete nainstalovat přes _Vzhled > Ikony > Instalovat_ (nebo pomocí `omarchy icons install <git url>`) a opět ji odebrat přes _Vzhled > Ikony > Odebrat_. Funkce _Vzhled > Ikony > Aktualizovat_ načte nejnovější verze sad, které máte nainstalované.

Chcete-li si vytvořit vlastní sadu, umístěte své ikony do `~/.config/omarchy/icons/<name>/`, jeden soubor pro každou aplikaci, pojmenovaný podle řádku `Icon=` v souboru `.desktop` dané aplikace (její položce ve spouštěči):

- Soubor s koncovkou `.svg` se zobrazí tak, jak je.
- Soubor s koncovkou `.svg.tpl` se vykreslí v barvách tématu: tam, kam patří barva, napište `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nebo `{{ icon_orange }}`.
- Přidejte soubor `preview.png`, aby se vaše sada zobrazovala v nástroji pro výběr. Pokud ho nemáte, Omarchy vytvoří náhled z vašich ikon.

Výchozí sada v `/usr/share/omarchy/icons/papercraft/` je dobrým výchozím bodem. Chcete-li změnit jednu ikonu výchozí sady, umístěte svou verzi do `~/.config/omarchy/icons/papercraft/`.

### Spuštění a přihlášení

Obrazovka, která při spuštění počítače požaduje heslo k vašemu disku, i přihlašovací obrazovka se rovněž řídí tématem. Pokaždé, když téma změníte, převezmou jeho pozadí, barvy textu, zvýraznění a červené prvky, takže není potřeba vybírat samostatný vzhled pro odemykání. Na počítačích Mac s Apple Silicon si obrazovka pro zadání hesla k disku ponechává výchozí vzhled Omarchy bez ohledu na téma.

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
