# Temaer

Et tema angir fargene og bakgrunnen for hele systemet på én gang. Omarchy leveres med tjuetre vakre temaer. Du kan velge mellom dem via _Utseende > Tema > Velg_ i Omarchy-menyen (`Super + Space`) eller hoppe direkte til temavelgeren med `Super + Ctrl + T`.

Hvert tema styler skrivebordet, terminalen, Neovim, Activity Monitor (btop), nettleseren din (Chrome, Chromium, Edge eller Brave) og hele Omarchy-skallet: topplinjen, menyen, varsler, popup-vinduer for volum og lysstyrke og låseskjermen. For Obsidian må du velge Omarchy-temaet manuelt via _Utseende > Temaer_ inne i appen.

Temaer har et sett med bakgrunnsbilder som du kan velge mellom med `Super + Ctrl + W`. Se [bakgrunner](40-backgrounds.md) for å legge til dine egne.

Du finner enda flere temaer på [siden med ekstra temaer](https://omarchy.org/themes/) eller kan til og med [lage ditt eget tema](43-making-your-own-theme.md).

### Musepekere

Åpne _Utseende > Pekere > Velg_ for å forhåndsvise settene i dine nåværende farger. **Kite**, standarden, har en brettet peker og en roterende ring. **Arcade** kombinerer trappekanter og et piksel-timeglass med Arcade-ikonene. **Monolith** er den nøkterne: en haleløs kile, rette kanter og skarpe hjørner hele veien, og en ring av blokker for venting. Alle tre følger fargene dine når du bytter tema. Velg **Adwaita** for å gå tilbake til standardpekeren.

Pekertemaer du installerer selv, fra en pakke eller til `~/.local/share/icons`, dukker opp i samme velger med sin egen forhåndsvisning. De beholder sine egne farger.

Du kan også kjøre `omarchy cursors list`, `omarchy cursors current` og `omarchy cursors set Kite`. Installer et sett fra et Git-repositorium under _Utseende > Pekere > Installer_ eller med `omarchy cursors install <git-url>`. For å fjerne et, bruker du _Utseende > Pekere > Fjern_ eller `omarchy cursors remove <name>`. Hvis du fjerner det aktive settet, kommer Kite tilbake.

Skrivebordspekeren endres umiddelbart. Hvis et vindu fortsatt viser den forrige pekeren, avslutter du appen og åpner den igjen fra starteren. Qt-, Electron-, XWayland- og Flatpak-apper kan beholde pekeren de lastet ved oppstart. En terminal du allerede hadde åpen, kan sende det forrige valget videre til sine underprosesser.

### Appikoner

Ikonene i appstarteren og dokken tegnes i fargene til temaet ditt, så de endres sammen med det. De kommer fra et ikonsett, som du velger atskilt fra temaet under _Utseende > Ikoner > Velg_, fra forhåndsvisninger av hvert sett, på samme måte som du velger et tema:

- _Papercraft_ er standarden: alt som følger med installert, tegnet i én stil. Apper som er kjent for logoen sin, som Chrome, HEY eller YouTube, beholder formen sin og får temaets farger.
- _Arcade_ tegner de samme appene som 8-bit pikselkunst, slik en gammel spillkonsoll ville gjort det.
- _Original_ viser hver app med ikonet skaperen ga den.

#### Installere og lage ikonsett

Du kan installere et ikonsett noen andre har laget med _Utseende > Ikoner > Installer_ (eller `omarchy icons install <git url>`), og fjerne det igjen under _Utseende > Ikoner > Fjern_. _Utseende > Ikoner > Oppdater_ henter den nyeste versjonen av settene du har installert.

For å lage ditt eget legger du ikonene dine i `~/.config/omarchy/icons/<name>/`, én fil per app, oppkalt etter `Icon=`-linjen i appens `.desktop`-fil (oppføringen i starteren):

- En fil som slutter på `.svg`, vises som den er.
- En fil som slutter på `.svg.tpl`, tegnes i temaets farger: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}` der en farge skal være.
- Legg til en `preview.png` for å vise settet ditt i velgeren. Uten en slik tegner Omarchy en forhåndsvisning fra ikonene dine.

Standardsettet i `/usr/share/omarchy/icons/papercraft/` er et godt sted å starte fra. For å endre et enkelt ikon i standardsettet legger du din versjon i `~/.config/omarchy/icons/papercraft/`.

### Oppstart og innlogging

Skjermen som ber om diskpassordet ditt når datamaskinen starter, og innloggingsskjermen, følger også temaet. Hver gang du bytter tema, får de bakgrunnen, teksten, aksentfargen og de røde fargene derfra, så det finnes ikke noe eget opplåsingsdesign å velge. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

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
