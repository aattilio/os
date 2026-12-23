# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kakskümmend kolm kaunist teemat. Nende vahel saad valida Omarchy menüüs _Välimus > Teema_ (`Super + Space`) või hüpata otse teemavalijasse klahvidega `Super + Ctrl + T`.

Iga teema kujundab töölauda, terminali, Neovimi, Activity Monitori (btop), sinu brauserit (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemist riba, menüüd, teateid, helitugevuse ja heleduse hüpikaknaid ning lukustuskuva. Obsidianis pead Omarchy teema valima käsitsi rakendusesiseselt valiku _Välimus > Teemad_ kaudu.

Teemadel on hulk taustapilte, mille vahel saad valida klahvidega `Super + Ctrl + W`. Oma piltide lisamise kohta vaata [taustapilte](40-backgrounds.md).

Veel teemasid leiad [lisateemade lehelt](https://omarchy.org/themes/) või saad isegi [oma teema teha](43-making-your-own-theme.md).

### Rakenduste ikoonid

Rakenduste käivitaja ja doki ikoonid on joonistatud sinu teema värvides, seega muutuvad need koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi jaotises _Välimus > Ikoonid_, iga komplekti eelvaadete seast, samamoodi nagu valid teemat:

- _Papercraft_ on vaikekomplekt: kõik, mis tuleb paigaldatuna kaasa, on joonistatud ühes stiilis. Logoga tuntud rakendused, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad omaks teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikselkunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust ikooniga, mille selle looja sellele andis.

#### Ikoonikomplektide paigaldamine ja tegemine

Kellegi teise tehtud ikoonikomplekti saad paigaldada valiku _Paigalda > Stiil > Ikoonid_ kaudu (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada jaotises _Eemalda > Ikoonid_. _Värskenda > Lisaikoonid_ toob sinu paigaldatud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitaja kirje) `Icon=` rea järgi:

- `.svg` lõpuga faili näidatakse sellisena, nagu see on.
- `.svg.tpl` lõpuga fail joonistatakse teema värvides: kirjuta `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}` sinna, kuhu värv kuulub.
- Lisa `preview.png`, et sinu komplekti valijas näidataks. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea koht, kust alustada. Vaikekomplekti ühe ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Ekraan, mis küsib arvuti käivitumisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta-, teksti-, aktsent- ja punased värvid, nii et eraldi avamiskujundust pole vaja valida. Apple Silicon Macidel säilitab ketta parooli kuva Omarchy vaikeilme olenemata teemast.

### Teemad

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
