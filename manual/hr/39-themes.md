# Teme

Tema istovremeno postavlja boje i pozadinu cijelog sustava. Omarchy dolazi s dvadeset tri prekrasne teme. Među njima možete birati putem _Izgled > Tema_ u izborniku Omarchy (`Super + Space`) ili izravno otići na birač tema pomoću `Super + Ctrl + T`.

Svaka tema oblikuje radnu površinu, terminal, Neovim, Activity Monitor (btop), vaš preglednik (Chrome, Chromium, Edge ili Brave) i cijelu ljusku Omarchy: gornju traku, izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Za Obsidian morate ručno odabrati temu Omarchy putem _Izgled > Teme_ unutar aplikacije.

Teme imaju skup pozadinskih slika između kojih možete birati pomoću `Super + Ctrl + W`. Pogledajte [pozadine](40-backgrounds.md) za dodavanje vlastitih.

Još više tema možete pronaći na [stranici s dodatnim temama](https://omarchy.org/themes/) ili čak [izraditi vlastitu temu](43-making-your-own-theme.md).

### Ikone aplikacija

Ikone u pokretaču aplikacija i na docku nacrtane su u bojama vaše teme, pa se mijenjaju zajedno s njom. Dolaze iz skupa ikona, koji birate odvojeno od teme pod _Izgled > Ikone_, iz pregleda svakog skupa, na isti način na koji birate temu:

- _Papercraft_ je zadani: sve što dolazi instalirano, nacrtano u jednom stilu. Aplikacije poznate po svom logotipu, poput Chrome, HEY ili YouTube, zadržavaju njegov oblik i preuzimaju boje teme.
- _Arcade_ iste aplikacije crta kao 8-bitnu piksel grafiku, kao što bi to činila stara igraća konzola.
- _Original_ svaku aplikaciju prikazuje s ikonom koju joj je dao njezin tvorac.

#### Instaliranje i izrada skupova ikona

Skup ikona koji je izradio netko drugi možete instalirati pomoću _Instaliraj > Stil > Ikone_ (ili `omarchy icons install <git url>`), a zatim ga ponovno ukloniti pod _Ukloni > Ikone_. _Ažuriraj > Dodatne ikone_ dohvaća najnoviju verziju skupova koje ste instalirali.

Da biste izradili vlastiti, stavite svoje ikone u `~/.config/omarchy/icons/<name>/`, jednu datoteku po aplikaciji, nazvanu prema retku `Icon=` u `.desktop` datoteci aplikacije (njezinoj stavci pokretača):

- Datoteka koja završava na `.svg` prikazuje se takva kakva jest.
- Datoteka koja završava na `.svg.tpl` crta se u bojama teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ili `{{ icon_orange }}` tamo gdje ide boja.
- Dodajte `preview.png` da biste svoj skup prikazali u biraču. Bez njega Omarchy crta pregled iz vaših ikona.

Zadani skup u `/usr/share/omarchy/icons/papercraft/` dobro je mjesto za početak. Da biste promijenili jednu ikonu zadanog skupa, stavite svoju verziju u `~/.config/omarchy/icons/papercraft/`.

### Pokretanje i prijava

Zaslon koji traži lozinku vašeg diska kada se računalo pokrene i zaslon za prijavu također prate temu. Svaki put kada promijenite temu, oni preuzimaju njezinu pozadinu, tekst, naglasnu i crvenu boju, pa ne postoji zaseban dizajn otključavanja koji biste morali odabrati. Na Macovima s Apple Silicon zaslon za lozinku diska zadržava zadani izgled Omarchyja bez obzira na temu.

### Teme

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
