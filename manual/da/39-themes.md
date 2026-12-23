# Temaer

Et tema indstiller farverne og baggrunden for hele systemet på én gang. Omarchy leveres med treogtyve smukke temaer. Du kan vælge mellem dem via _Appearance > Theme_ i Omarchy-menuen (`Super + Space`) eller hoppe direkte til temavælgeren med `Super + Ctrl + T`.

Hvert tema styler skrivebordet, terminalen, Neovim, Activity Monitor (btop), din browser (Chrome, Chromium, Edge eller Brave) og hele Omarchy-skallen: øverste bjælke, menu, notifikationer, pop op-vinduer for lydstyrke og lysstyrke samt låseskærmen. I Obsidian skal du manuelt vælge Omarchy-temaet via _Appearance > Themes_ inde i appen.

Temaer har et sæt baggrundsbilleder, som du kan vælge mellem med `Super + Ctrl + W`. Se [baggrunde](40-backgrounds.md) for at tilføje dine egne.

Du kan finde endnu flere temaer på [siden med ekstra temaer](https://omarchy.org/themes/) eller endda [lave dit eget tema](43-making-your-own-theme.md).

### Appikoner

Ikonerne i appstarteren og docken er tegnet i dit temas farver, så de ændrer sig sammen med det. De kommer fra et ikonsæt, som du vælger adskilt fra temaet under _Appearance > Icons_, ud fra forhåndsvisninger af hvert sæt, på samme måde som du vælger et tema:

- _Papercraft_ er standarden: alt det installerede, tegnet i én stil. Apps, der kendes på deres logo, som Chrome, HEY eller YouTube, beholder sin form og får temaets farver.
- _Arcade_ tegner de samme apps som 8-bit pixel art, som en gammel spillekonsol ville gøre.
- _Original_ viser hver app med det ikon, dens skaber gav den.

#### Installation og oprettelse af ikonsæt

Du kan installere et ikonsæt, som en anden har lavet, med _Install > Style > Icons_ (eller `omarchy icons install <git url>`) og fjerne det igen under _Remove > Icons_. _Update > Extra Icons_ henter den nyeste version af de sæt, du har installeret.

Hvis du vil lave dit eget, skal du lægge dine ikoner i `~/.config/omarchy/icons/<name>/`, én fil pr. app, opkaldt efter `Icon=`-linjen i appens `.desktop`-fil (dens starterpost):

- En fil, der ender på `.svg`, vises, som den er.
- En fil, der ender på `.svg.tpl`, tegnes i temaets farver: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}`, hvor en farve skal være.
- Tilføj en `preview.png` for at vise dit sæt i vælgeren. Uden en sådan tegner Omarchy en forhåndsvisning ud fra dine ikoner.

Standardsættet i `/usr/share/omarchy/icons/papercraft/` er et godt sted at starte. Hvis du vil ændre et enkelt ikon i standardsættet, skal du lægge din version i `~/.config/omarchy/icons/papercraft/`.

### Opstart og login

Skærmen, der beder om din adgangskode til drevet, når computeren starter, og loginskærmen følger også temaet. Hver gang du skifter tema, får de dets baggrunds-, tekst-, accent- og røde farver, så der ikke er noget separat oplåsningsdesign at vælge. På Apple Silicon Macs beholder skærmen til adgangskode til drevet Omarchys standardudseende, uanset temaet.

### Temaerne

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
