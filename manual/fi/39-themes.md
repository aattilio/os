# Teemat

Teema määrittää koko järjestelmän värit ja taustan kerralla. Omarchyn mukana tulee kaksikymmentäkolme kaunista teemaa. Voit valita niiden välillä Omarchy-valikon kohdasta _Ulkoasu > Teema_ (`Super + Space`) tai siirtyä suoraan teeman valitsimeen näppäinyhdistelmällä `Super + Ctrl + T`.

Jokainen teema tyylittää työpöydän, terminaalin, Neovimin, Activity Monitorin (btop), selaimesi (Chrome, Chromium, Edge tai Brave) ja koko Omarchy-kuoren: yläpalkin, valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Obsidianissa sinun on valittava Omarchy-teema manuaalisesti sovelluksen sisältä kohdasta _Ulkoasu > Teemat_.

Teemoissa on joukko taustakuvia, joista voit valita näppäinyhdistelmällä `Super + Ctrl + W`. Katso kohdasta [taustakuvat](40-backgrounds.md), miten lisäät omiasi.

Löydät vielä enemmän teemoja [lisäteemat-sivulta](https://omarchy.org/themes/) tai voit jopa [tehdä oman teemasi](43-making-your-own-theme.md).

### Sovelluskuvakkeet

Sovelluskäynnistimen ja telakan kuvakkeet piirretään teemasi väreissä, joten ne muuttuvat sen mukana. Ne tulevat kuvakesetistä, jonka valitset erillään teemasta kohdasta _Ulkoasu > Kuvakkeet_ kunkin setin esikatselujen perusteella samalla tavalla kuin valitset teeman:

- _Papercraft_ on oletus: kaikki asennettuna tuleva, piirrettynä yhdellä tyylillä. Logostaan tunnetut sovellukset, kuten Chrome, HEY tai YouTube, säilyttävät muotonsa ja saavat teeman värit.
- _Arcade_ piirtää samat sovellukset 8-bittisenä pikselitaiteena, kuten vanha pelikonsoli tekisi.
- _Original_ näyttää jokaisen sovelluksen sen tekijän sille antamalla kuvakkeella.

#### Kuvakesettien asentaminen ja tekeminen

Voit asentaa jonkun toisen tekemän kuvakesetin kohdasta _Asenna > Tyyli > Kuvakkeet_ (tai komennolla `omarchy icons install <git url>`) ja poistaa sen taas kohdasta _Poista > Kuvakkeet_. _Päivitä > Lisäkuvakkeet_ hakee asentamiesi settien uusimman version.

Tee oma setti sijoittamalla kuvakkeesi hakemistoon `~/.config/omarchy/icons/<name>/`, yksi tiedosto sovellusta kohden, nimettyinä sovelluksen `.desktop`-tiedoston (sen käynnistysmerkinnän) `Icon=`-rivin mukaan:

- `.svg`-päätteinen tiedosto näytetään sellaisenaan.
- `.svg.tpl`-päätteinen tiedosto piirretään teeman väreissä: kirjoita `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` tai `{{ icon_orange }}` siihen kohtaan, johon väri tulee.
- Lisää `preview.png`, jotta settisi näkyy valitsimessa. Ilman sitä Omarchy piirtää esikatselun kuvakkeistasi.

Oletussetti hakemistossa `/usr/share/omarchy/icons/papercraft/` on hyvä lähtökohta. Jos haluat vaihtaa oletussetin yksittäisen kuvakkeen, sijoita oma versiosi hakemistoon `~/.config/omarchy/icons/papercraft/`.

### Käynnistys ja kirjautuminen

Näyttö, joka kysyy levysi salasanaa tietokoneen käynnistyessä, ja kirjautumisnäyttö noudattavat myös teemaa. Aina kun vaihdat teemaa, ne saavat sen tausta-, teksti-, korostus- ja punaiset värit, joten erillistä lukituksen avauksen ulkoasua ei tarvitse valita. Apple Silicon -Maceilla levyn salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

### Teemat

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
