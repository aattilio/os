# Tēmas

Tēma vienlaikus nosaka visas sistēmas krāsas un fonu. Omarchy komplektā ir divdesmit trīs skaistas tēmas. Tās var izvēlēties Omarchy izvēlnē (`Super + Space`) sadaļā _Izskats > Tēma_ vai arī pāriet tieši uz tēmu atlasītāju ar `Super + Ctrl + T`.

Katra tēma nosaka darbvirsmas, termināļa, Neovim, Activity Monitor (btop), jūsu pārlūka (Chrome, Chromium, Edge vai Brave) un visas Omarchy čaulas izskatu: augšējā josla, izvēlne, paziņojumi, skaļuma un spilgtuma uznirstošie logi un bloķēšanas ekrāns. Obsidian gadījumā Omarchy tēma ir jāizvēlas manuāli pašā lietotnē sadaļā _Izskats > Tēmas_.

Tēmām ir fona attēlu kopa, no kuras var izvēlēties ar `Super + Ctrl + W`. Kā pievienot savus, skatiet sadaļā [foni](40-backgrounds.md).

Vēl vairāk tēmu var atrast [papildu tēmu lapā](https://omarchy.org/themes/) vai pat [izveidot savu tēmu](43-making-your-own-theme.md).

### Lietotņu ikonas

Lietotņu palaidēja un doka ikonas tiek zīmētas jūsu tēmas krāsās, tāpēc tās mainās līdz ar to. Tās nāk no ikonu kopas, kuru izvēlaties atsevišķi no tēmas sadaļā _Izskats > Ikonas_, pēc katras kopas priekšskatījumiem, tāpat kā izvēlaties tēmu:

- _Papercraft_ ir noklusējuma: viss instalētais tiek zīmēts vienā stilā. Lietotnes, kas pazīstamas pēc sava logotipa, piemēram, Chrome, HEY vai YouTube, saglabā savu formu un iegūst tēmas krāsas.
- _Arcade_ tās pašas lietotnes zīmē kā 8 bitu pikseļmākslu, kā to darītu sena spēļu konsole.
- _Original_ katru lietotni rāda ar ikonu, ko tai devis tās veidotājs.

#### Ikonu kopu instalēšana un veidošana

Cita veidotu ikonu kopu var instalēt ar _Instalēt > Stils > Ikonas_ (vai `omarchy icons install <git url>`), un to atkal var noņemt sadaļā _Noņemt > Ikonas_. _Atjaunināt > Papildu ikonas_ iegūst jūsu instalēto kopu jaunāko versiju.

Lai izveidotu savu, ievietojiet ikonas mapē `~/.config/omarchy/icons/<name>/`, pa vienam failam katrai lietotnei, kas nosaukts pēc lietotnes `.desktop` faila (tās palaidēja ieraksta) rindas `Icon=`:

- Fails, kas beidzas ar `.svg`, tiek rādīts tāds, kāds tas ir.
- Fails, kas beidzas ar `.svg.tpl`, tiek zīmēts tēmas krāsās: vietā, kur jābūt krāsai, rakstiet `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vai `{{ icon_orange }}`.
- Pievienojiet `preview.png`, lai jūsu kopu rādītu atlasītājā. Ja tāda nav, Omarchy priekšskatījumu izveido no jūsu ikonām.

Noklusējuma kopa mapē `/usr/share/omarchy/icons/papercraft/` ir laba vieta, no kuras sākt. Lai mainītu vienu noklusējuma kopas ikonu, ievietojiet savu versiju mapē `~/.config/omarchy/icons/papercraft/`.

### Sāknēšana un pieteikšanās

Ekrāns, kas datora startēšanas laikā prasa jūsu diska paroli, un pieteikšanās ekrāns arī seko tēmai. Katru reizi, kad pārslēdzat tēmas, tie iegūst tās fonu, teksta, akcenta un sarkanās krāsas, tāpēc nav atsevišķa atbloķēšanas dizaina, kas būtu jāizvēlas. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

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
