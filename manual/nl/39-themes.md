# Thema's

Een thema stelt in één keer de kleuren en achtergrond van het hele systeem in. Omarchy wordt geleverd met drieëntwintig prachtige thema's. Je kunt ertussen kiezen via _Uiterlijk > Thema > Kiezen_ in het Omarchy-menu (`Super + Space`) of rechtstreeks naar de themakiezer springen met `Super + Ctrl + T`.

Elk thema stijlt het bureaublad, de terminal, Neovim, Activity Monitor (btop), je browser (Chrome, Chromium, Edge of Brave) en de volledige Omarchy-shell: de bovenbalk, het menu, meldingen, pop-ups voor volume en helderheid en het vergrendelscherm. Voor Obsidian moet je het Omarchy-thema handmatig selecteren via _Uiterlijk > Thema's_ in de app.

Thema's hebben een set achtergrondafbeeldingen waaruit je kunt kiezen met `Super + Ctrl + W`. Zie [achtergronden](40-backgrounds.md) om je eigen achtergronden toe te voegen.

Nog meer thema's vind je op [de pagina met extra thema's](https://omarchy.org/themes/) of je kunt zelfs [je eigen thema maken](43-making-your-own-theme.md).

### Muiscursors

Open _Uiterlijk > Cursors > Kiezen_ om de sets in je huidige kleuren te bekijken. **Kite**, de standaard, heeft een gevouwen aanwijzer en een draaiende ring. **Arcade** combineert getrapte randen en een pixelzandloper met de Arcade-pictogrammen. **Monolith** is de sobere: een wig zonder staart, rechte randen en harde hoeken overal, en een ring van blokken om te wachten. Alle drie volgen je kleuren wanneer je van thema wisselt. Kies **Adwaita** om terug te keren naar de standaardcursor.

Cursorthema's die je zelf installeert, uit een pakket of in `~/.local/share/icons`, verschijnen in dezelfde kiezer met hun eigen voorbeeld. Ze behouden hun eigen kleuren.

Je kunt ook `omarchy cursors list`, `omarchy cursors current` en `omarchy cursors set Kite` uitvoeren. Installeer een set uit een Git-repository via _Uiterlijk > Cursors > Installeren_ of met `omarchy cursors install <git-url>`. Om er een te verwijderen, gebruik je _Uiterlijk > Cursors > Verwijderen_ of `omarchy cursors remove <name>`. Als je de actieve set verwijdert, komt Kite terug.

De bureaubladaanwijzer verandert onmiddellijk. Als een venster nog steeds de vorige aanwijzer toont, sluit je de app en open je hem opnieuw vanuit de launcher. Qt-, Electron-, XWayland- en Flatpak-apps kunnen de cursor behouden die ze bij het opstarten hebben geladen. Een terminal die je al open had, kan de vorige keuze doorgeven aan zijn kinderen.

### App-pictogrammen

De pictogrammen in de app-launcher en het dock worden getekend in de kleuren van je thema, dus ze veranderen mee. Ze komen uit een pictogrammenset, die je los van het thema kiest via _Uiterlijk > Pictogrammen > Kiezen_, op basis van voorbeelden van elke set, op dezelfde manier als je een thema kiest:

- _Papercraft_ is de standaard: alles wat geïnstalleerd is, getekend in één stijl. Apps die bekend zijn om hun logo, zoals Chrome, HEY of YouTube, behouden zijn vorm en nemen de kleuren van het thema aan.
- _Arcade_ tekent dezelfde apps als 8-bit pixelart, zoals een oude spelconsole zou doen.
- _Original_ toont elke app met het pictogram dat zijn maker hem heeft gegeven.

#### Pictogrammensets installeren en maken

Je kunt een pictogrammenset die iemand anders heeft gemaakt installeren via _Uiterlijk > Pictogrammen > Installeren_ (of `omarchy icons install <git url>`), en hem weer verwijderen via _Uiterlijk > Pictogrammen > Verwijderen_. _Uiterlijk > Pictogrammen > Bijwerken_ haalt de nieuwste versie op van de sets die je hebt geïnstalleerd.

Om je eigen set te maken, zet je je pictogrammen in `~/.config/omarchy/icons/<name>/`, één bestand per app, genoemd naar de `Icon=`-regel van het `.desktop`-bestand van de app (zijn launcher-item):

- Een bestand dat eindigt op `.svg` wordt getoond zoals het is.
- Een bestand dat eindigt op `.svg.tpl` wordt getekend in de kleuren van het thema: schrijf `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` of `{{ icon_orange }}` waar een kleur hoort.
- Voeg een `preview.png` toe om je set in de kiezer te tonen. Zonder een voorbeeld tekent Omarchy een voorbeeld op basis van je pictogrammen.

De standaardset in `/usr/share/omarchy/icons/papercraft/` is een goede plek om mee te beginnen. Om een enkel pictogram uit de standaardset te wijzigen, zet je je versie in `~/.config/omarchy/icons/papercraft/`.

### Opstarten en inloggen

Het scherm dat bij het opstarten van de computer om je schijfwachtwoord vraagt, en het inlogscherm, volgen het thema ook. Elke keer dat je van thema wisselt, nemen ze de achtergrond-, tekst-, accent- en rode kleuren over, dus er is geen apart ontgrendelontwerp om te kiezen. Op Apple Silicon Macs behoudt het scherm voor het schijfwachtwoord de standaardweergave van Omarchy, ongeacht het thema.

### De thema's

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
