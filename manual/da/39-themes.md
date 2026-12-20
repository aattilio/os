# Temaer

Et tema indstiller farverne og baggrunden for hele systemet på én gang. Omarchy leveres med treogtyve smukke temaer. Du kan vælge mellem dem via _Udseende > Tema_ i Omarchy-menuen (`Super + Space`) eller hoppe direkte til temavælgeren med `Super + Ctrl + T`.

Hvert tema styler skrivebordet, terminalen, Neovim, Activity Monitor (btop), din browser (Chrome, Chromium, Edge eller Brave) og hele Omarchy-skallen: øverste bjælke, menu, notifikationer, popups for lydstyrke og lysstyrke samt låseskærmen. Til Obsidian skal du manuelt vælge Omarchy-temaet via _Udseende > Temaer_ inde i appen.

Temaer har et sæt baggrundsbilleder, som du kan vælge mellem med `Super + Ctrl + W`. Se [baggrunde](40-backgrounds.md) for at tilføje dine egne.

Du kan finde endnu flere temaer på [siden med ekstra temaer](https://omarchy.org/themes/) eller endda [lave dit eget tema](43-making-your-own-theme.md).

### Appikoner

Ikonerne i appstarteren og docken er tegnet i dit temas farver, så de skifter sammen med det. De kommer fra et ikonsæt, som du vælger adskilt fra temaet under _Udseende > Ikoner_, ud fra eksempler på hvert sæt, på samme måde som du vælger et tema:

- _Papercraft_ er standarden: alt, hvad der kommer installeret, tegnet i én stil. Apps, der kendes på deres logo, som Chrome, HEY eller YouTube, beholder sin form og får temaets farver.
- _Arcade_ tegner de samme apps som 8-bit pixel art, som en gammel spillekonsol ville gøre det.
- _Original_ viser hver app med det ikon, dens skaber gav den.

#### Installering og oprettelse af ikonsæt

Du kan installere et ikonsæt, som en anden har lavet, med _Installér > Stil > Ikoner_ (eller `omarchy icons install <git url>`), og fjerne det igen under _Fjern > Ikoner_. _Opdater > Ekstra ikoner_ henter den nyeste version af de sæt, du har installeret.

For at lave dit eget skal du lægge dine ikoner i `~/.config/omarchy/icons/<name>/`, én fil pr. app, opkaldt efter `Icon=`-linjen i appens `.desktop`-fil (dens starterpost):

- En fil, der ender på `.svg`, vises, som den er.
- En fil, der ender på `.svg.tpl`, tegnes i temaets farver: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}`, hvor der skal være en farve.
- Tilføj en `preview.png` for at vise dit sæt i vælgeren. Uden en sådan tegner Omarchy et eksempel ud fra dine ikoner.

Standardsættet i `/usr/share/omarchy/icons/papercraft/` er et godt sted at starte fra. For at ændre et enkelt ikon i standardsættet skal du lægge din version i `~/.config/omarchy/icons/papercraft/`.

### Opstart og login

Skærmen, der beder om adgangskoden til dit drev, når computeren starter, og loginskærmen følger også temaet. Hver gang du skifter tema, overtager de dets baggrunds-, tekst-, accent- og røde farver, så der ikke er et separat oplåsningsdesign at vælge. På Apple Silicon Macs beholder skærmen til drevadgangskode Omarchys standardudseende, uanset temaet.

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
