# Temaer

Et tema setter fargene og bakgrunnen for hele systemet på én gang. Omarchy leveres med tjuetre vakre temaer. Du kan velge mellom dem via _Appearance > Theme_ i Omarchy-menyen (`Super + Space`) eller hoppe direkte til temavelgeren med `Super + Ctrl + T`.

Hvert tema styler skrivebordet, terminalen, Neovim, Activity Monitor (btop), nettleseren din (Chrome, Chromium, Edge eller Brave) og hele Omarchy-skallet: toppbjelken, menyen, varsler, sprettoppvinduer for volum og lysstyrke og låseskjermen. For Obsidian må du manuelt velge Omarchy-temaet via _Appearance > Themes_ inne i appen.

Temaer har et sett med bakgrunnsbilder som du kan velge mellom med `Super + Ctrl + W`. Se [bakgrunner](40-backgrounds.md) for å legge til dine egne.

Du finner enda flere temaer på [siden med ekstra temaer](https://omarchy.org/themes/) eller kan til og med [lage ditt eget tema](43-making-your-own-theme.md).

### Appikoner

Ikonene i appstarteren og dokken tegnes i fargene til temaet ditt, så de endres sammen med det. De kommer fra et ikonsett, som du velger separat fra temaet under _Appearance > Icons_, fra forhåndsvisninger av hvert sett, på samme måte som du velger et tema:

- _Papercraft_ er standarden: alt som følger med installert, tegnet i én stil. Apper som er kjent for logoen sin, som Chrome, HEY eller YouTube, beholder formen og får fargene til temaet.
- _Arcade_ tegner de samme appene som 8-bit pikselkunst, slik en gammel spillkonsoll ville gjort.
- _Original_ viser hver app med ikonet skaperen ga den.

#### Installere og lage ikonsett

Du kan installere et ikonsett noen andre har laget med _Install > Style > Icons_ (eller `omarchy icons install <git url>`), og fjerne det igjen under _Remove > Icons_. _Update > Extra Icons_ henter den nyeste versjonen av settene du har installert.

For å lage ditt eget legger du ikonene dine i `~/.config/omarchy/icons/<name>/`, én fil per app, navngitt etter `Icon=`-linjen i appens `.desktop`-fil (oppstarteroppføringen dens):

- En fil som slutter på `.svg`, vises som den er.
- En fil som slutter på `.svg.tpl`, tegnes i fargene til temaet: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}` der en farge skal være.
- Legg til en `preview.png` for å vise settet ditt i velgeren. Uten en slik fil tegner Omarchy en forhåndsvisning fra ikonene dine.

Standardsettet i `/usr/share/omarchy/icons/papercraft/` er et godt sted å starte fra. For å endre ett enkelt ikon i standardsettet legger du din versjon i `~/.config/omarchy/icons/papercraft/`.

### Oppstart og innlogging

Skjermen som ber om passordet til disken din når datamaskinen starter, og innloggingsskjermen, følger også temaet. Hver gang du bytter tema, får de bakgrunnen, teksten, aksentfargen og de røde fargene fra det, så det finnes ikke noe eget opplåsingsdesign å velge. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Temaene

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
