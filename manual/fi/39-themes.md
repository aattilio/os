# Teemat

Teema asettaa koko järjestelmän värit ja taustan kerralla. Omarchyssa on mukana kaksikymmentäkolme kaunista teemaa. Voit valita niiden välillä Omarchy-valikon kohdasta _Ulkoasu > Teema_ (`Super + Space`) tai siirtyä suoraan teeman valitsimeen näppäimillä `Super + Ctrl + T`.

Jokainen teema tyylittelee työpöydän, päätteen, Neovimin, Activity Monitorin (btop), selaimesi (Chrome, Chromium, Edge tai Brave) ja koko Omarchy-kuoren: yläpalkin, valikon, ilmoitukset, äänenvoimakkuuden ja kirkkauden ponnahdusikkunat sekä lukitusnäytön. Obsidianissa Omarchy-teema on valittava manuaalisesti sovelluksen sisältä kohdasta _Ulkoasu > Teemat_.

Teemoissa on joukko taustakuvia, joiden välillä voit valita näppäimillä `Super + Ctrl + W`. Katso kohdasta [taustakuvat](40-backgrounds.md), miten lisäät omiasi.

Lisää teemoja löydät [lisäteemojen sivulta](https://omarchy.org/themes/) tai voit jopa [tehdä oman teemasi](43-making-your-own-theme.md).

### Hiiren osoittimet

Avaa _Ulkoasu > Osoittimet_ esikatsellaksesi sarjoja nykyisissä väreissäsi. **Kite**, oletus, sisältää taitetun osoittimen ja pyörivän renkaan. **Arcade** yhdistää porrastetut reunat ja pikselitiimalasin Arcade-kuvakkeisiin. Molemmat seuraavat värejäsi, kun vaihdat teemoja. Valitse **Adwaita** palataksesi vakio-osoittimeen.

Itse asentamasi osoitinteemat, paketista tai kansioon `~/.local/share/icons`, näkyvät samassa valitsimessa omalla esikatselullaan. Ne säilyttävät omat värinsä.

Voit myös ajaa komennot `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Asenna sarja Git-tietovarastosta kohdasta _Asenna > Tyyli > Osoittimet_ tai komennolla `omarchy cursors install <git-url>`. Poista sarja kohdasta _Poista > Osoittimet_ tai komennolla `omarchy cursors remove <name>`. Aktiivisen sarjan poistaminen palauttaa Kiten.

Työpöydän osoitin vaihtuu heti. Jos ikkuna näyttää edelleen edellisen osoittimen, sulje sovellus ja avaa se uudelleen käynnistimestä. Qt-, Electron-, XWayland- ja Flatpak-sovellukset voivat säilyttää käynnistyksessä lataamansa osoittimen. Jo avoinna ollut pääte voi välittää edellisen valinnan aliprosesseilleen.

### Sovelluskuvakkeet

Sovelluskäynnistimen ja telakan kuvakkeet piirretään teemasi väreillä, joten ne vaihtuvat sen mukana. Ne tulevat kuvakesarjasta, jonka valitset teemasta erikseen kohdasta _Ulkoasu > Kuvakkeet_ kunkin sarjan esikatseluista samalla tavalla kuin valitset teeman:

- _Papercraft_ on oletus: kaikki asennettuna tuleva, piirrettynä yhdellä tyylillä. Logostaan tunnetut sovellukset, kuten Chrome, HEY tai YouTube, säilyttävät muotonsa ja saavat teeman värit.
- _Arcade_ piirtää samat sovellukset 8-bittisenä pikselitaiteena, kuten vanha pelikonsoli tekisi.
- _Original_ näyttää jokaisen sovelluksen sen tekijän sille antamalla kuvakkeella.

#### Kuvakesarjojen asentaminen ja tekeminen

Voit asentaa jonkun toisen tekemän kuvakesarjan kohdasta _Asenna > Tyyli > Kuvakkeet_ (tai komennolla `omarchy icons install <git url>`), ja poistaa sen taas kohdasta _Poista > Kuvakkeet_. _Päivitä > Lisäkuvakkeet_ hakee asentamiesi sarjojen uusimman version.

Tee oma sarjasi laittamalla kuvakkeesi kansioon `~/.config/omarchy/icons/<name>/`, yksi tiedosto sovellusta kohti, nimettynä sovelluksen `.desktop`-tiedoston (sen käynnistysmerkinnän) `Icon=`-rivin mukaan:

- Tiedosto, joka päättyy `.svg`, näytetään sellaisenaan.
- Tiedosto, joka päättyy `.svg.tpl`, piirretään teeman väreillä: kirjoita `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` tai `{{ icon_orange }}` kohtaan, johon väri tulee.
- Lisää `preview.png` näyttääksesi sarjasi valitsimessa. Ilman sitä Omarchy piirtää esikatselun kuvakkeistasi.

Oletussarja kansiossa `/usr/share/omarchy/icons/papercraft/` on hyvä lähtökohta. Jos haluat vaihtaa oletussarjan yksittäisen kuvakkeen, laita oma versiosi kansioon `~/.config/omarchy/icons/papercraft/`.

### Käynnistys ja kirjautuminen

Näyttö, joka kysyy aseman salasanaa tietokoneen käynnistyessä, ja kirjautumisnäyttö seuraavat myös teemaa. Aina kun vaihdat teemaa, ne saavat sen taustan, tekstin, korostusvärin ja punaiset värit, joten erillistä lukituksen avauksen ulkoasua ei tarvitse valita. Apple Silicon -Maceilla aseman salasananäyttö säilyttää Omarchyn oletusulkoasun teemasta riippumatta.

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
