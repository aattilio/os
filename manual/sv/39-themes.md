# Teman

Ett tema ställer in färgerna och bakgrunden för hela systemet på en gång. Omarchy levereras med tjugotre vackra teman. Du kan välja mellan dem via _Utseende > Tema_ i Omarchy-menyn (`Super + Space`) eller hoppa direkt till temaväljaren med `Super + Ctrl + T`.

Varje tema stylar skrivbordet, terminalen, Neovim, Activity Monitor (btop), din webbläsare (Chrome, Chromium, Edge eller Brave) och hela Omarchy-skalet: den övre listen, menyn, aviseringar, popup-fönster för volym och ljusstyrka samt låsskärmen. För Obsidian måste du manuellt välja Omarchy-temat via _Utseende > Teman_ inne i appen.

Teman har en uppsättning bakgrundsbilder som du kan välja mellan med `Super + Ctrl + W`. Se [bakgrunder](40-backgrounds.md) för att lägga till dina egna.

Du kan hitta ännu fler teman på [sidan med extra teman](https://omarchy.org/themes/) eller till och med [skapa ditt eget tema](43-making-your-own-theme.md).

### Appikoner

Ikonerna i appstartaren och dockan ritas i ditt temas färger, så de ändras tillsammans med det. De kommer från en ikonuppsättning, som du väljer separat från temat under _Utseende > Ikoner_, från förhandsvisningar av varje uppsättning, på samma sätt som du väljer ett tema:

- _Papercraft_ är standard: allt som följer med installerat, ritat i en stil. Appar som känns igen på sin logotyp, som Chrome, HEY eller YouTube, behåller sin form och får temats färger.
- _Arcade_ ritar samma appar som 8-bitars pixelgrafik, som en gammal spelkonsol skulle göra.
- _Original_ visar varje app med den ikon som dess skapare gav den.

#### Installera och skapa ikonuppsättningar

Du kan installera en ikonuppsättning som någon annan har gjort med _Installera > Stil > Ikoner_ (eller `omarchy icons install <git url>`), och ta bort den igen under _Ta bort > Ikoner_. _Uppdatera > Extra ikoner_ hämtar den senaste versionen av de uppsättningar du har installerat.

För att skapa din egen lägger du dina ikoner i `~/.config/omarchy/icons/<name>/`, en fil per app, namngiven efter `Icon=`-raden i appens `.desktop`-fil (dess post i appstartaren):

- En fil som slutar på `.svg` visas som den är.
- En fil som slutar på `.svg.tpl` ritas i temats färger: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}` där en färg ska vara.
- Lägg till en `preview.png` för att visa din uppsättning i väljaren. Utan en sådan ritar Omarchy en förhandsvisning från dina ikoner.

Standarduppsättningen i `/usr/share/omarchy/icons/papercraft/` är en bra plats att utgå från. För att ändra en enskild ikon i standarduppsättningen lägger du din version i `~/.config/omarchy/icons/papercraft/`.

### Uppstart och inloggning

Skärmen som frågar efter lösenordet till din disk när datorn startar, och inloggningsskärmen, följer också temat. Varje gång du byter tema tar de upp dess bakgrunds-, text-, accent- och röda färger, så det finns ingen separat upplåsningsdesign att välja. På Mac-datorer med Apple Silicon behåller skärmen för disklösenord Omarchys standardutseende oavsett tema.

### Temana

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
