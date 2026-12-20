# Tēmas

Tēma vienlaikus iestata visas sistēmas krāsas un fonu. Omarchy ir divdesmit trīs skaistas tēmas. Tās var izvēlēties Omarchy izvēlnē (`Super + Space`) sadaļā _Izskats > Tēma_ vai doties tieši uz tēmu izvēlni ar `Super + Ctrl + T`.

Katra tēma veido darbvirsmas, termināļa, Neovim, Activity Monitor (btop), pārlūka (Chrome, Chromium, Edge vai Brave) un visas Omarchy čaulas izskatu: augšējo joslu, izvēlni, paziņojumus, skaļuma un spilgtuma uznirstošos logus un bloķēšanas ekrānu. Obsidian gadījumā Omarchy tēma lietotnē jāizvēlas manuāli sadaļā _Izskats > Tēmas_.

Tēmām ir fonu attēlu kopa, starp kuriem var izvēlēties ar `Super + Ctrl + W`. Skatiet [fonus](40-backgrounds.md), lai pievienotu savus.

Vēl vairāk tēmu atradīsiet [papildu tēmu lapā](https://omarchy.org/themes/) vai pat [izveidojiet savu tēmu](43-making-your-own-theme.md).

### Lietotņu ikonas

Lietotņu palaišanas programmas un doka ikonas ir zīmētas jūsu tēmas krāsās, tāpēc tās mainās līdz ar tēmu. Tās nāk no ikonu kopas, kuru izvēlaties atsevišķi no tēmas sadaļā _Izskats > Ikonas_, pēc katras kopas priekšskatījumiem, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējums: viss instalētais, zīmēts vienā stilā. Lietotnes, kas pazīstamas pēc logotipa, piemēram, Chrome, HEY vai YouTube, saglabā savu formu un iegūst tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļu mākslu, kā to darītu veca spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Cita veidotu ikonu kopu var instalēt sadaļā _Instalēt > Stils > Ikonas_ (vai ar `omarchy icons install <git url>`), un noņemt to sadaļā _Noņemt > Ikonas_. _Atjaunināt > Papildu ikonas_ iegūst jaunāko instalēto kopu versiju.

Lai izveidotu savu, ievietojiet ikonas `~/.config/omarchy/icons/<name>/`, vienu failu katrai lietotnei, nosauktu pēc lietotnes `.desktop` faila (tās palaišanas ieraksta) rindas `Icon=`:

- Fails ar paplašinājumu `.svg` tiek rādīts tāds, kāds tas ir.
- Fails ar paplašinājumu `.svg.tpl` tiek zīmēts tēmas krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet `preview.png`, lai jūsu kopa tiktu rādīta izvēlnē. Bez tā Omarchy izveido priekšskatījumu no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, ievietojiet savu versiju `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa diska paroli, un pieteikšanās ekrāns arī seko tēmai. Ikreiz, kad pārslēdzat tēmas, tie iegūst tās fonu, teksta, akcenta un sarkanās krāsas, tāpēc nav atsevišķa atbloķēšanas dizaina, kas jāizvēlas. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Tēmas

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
