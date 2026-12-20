# Þemu

Þema setur liti og bakgrunn alls kerfisins í einu. Omarchy kemur með tuttugu og þrjú falleg þemu. Þú getur valið á milli þeirra í gegnum _Útlit > Þema_ í Omarchy-valmyndinni (`Super + Space`) eða hoppað beint í þemaveljarann með `Super + Ctrl + T`.

Hvert þema stílar skjáborðið, terminal, Neovim, Activity Monitor (btop), vafrann þinn (Chrome, Chromium, Edge eða Brave) og alla Omarchy-skelina: efstu stikuna, valmyndina, tilkynningar, sprettiglugga fyrir hljóðstyrk og birtustig og læsiskjáinn. Fyrir Obsidian verður þú að velja Omarchy-þemað handvirkt í gegnum _Útlit > Þemu_ inni í forritinu.

Þemu eru með safn bakgrunnsmynda sem þú getur valið á milli með `Super + Ctrl + W`. Sjá [bakgrunna](40-backgrounds.md) til að bæta við þínum eigin.

Þú getur fundið enn fleiri þemu á [síðunni með aukaþemum](https://omarchy.org/themes/) eða jafnvel [búið til þitt eigið þema](43-making-your-own-theme.md).

### Tákn forrita

Táknin í forritaræsinum og dokkunni eru teiknuð í litum þemans þíns, svo þau breytast með því. Þau koma úr táknasetti sem þú velur aðskilið frá þemanu undir _Útlit > Tákn_, úr forskoðunum á hverju setti, á sama hátt og þú velur þema:

- _Papercraft_ er sjálfgefið: allt sem fylgir uppsett, teiknað í einum stíl. Forrit sem þekkjast af merkinu sínu, eins og Chrome, HEY eða YouTube, halda lögun sinni og taka á sig liti þemans.
- _Arcade_ teiknar sömu forrit sem 8-bita pixlalist, eins og gömul leikjatölva myndi gera.
- _Original_ sýnir hvert forrit með tákninu sem framleiðandi þess gaf því.

#### Að setja upp og búa til táknasett

Þú getur sett upp táknasett sem einhver annar hefur búið til með _Setja upp > Stíll > Tákn_ (eða `omarchy icons install <git url>`), og fjarlægt það aftur undir _Fjarlægja > Tákn_. _Uppfæra > Aukatákn_ sækir nýjustu útgáfu settanna sem þú hefur sett upp.

Til að búa til þitt eigið skaltu setja táknin þín í `~/.config/omarchy/icons/<name>/`, eina skrá fyrir hvert forrit, nefnda eftir `Icon=`-línunni í `.desktop`-skrá forritsins (ræsingarfærslu þess):

- Skrá sem endar á `.svg` er sýnd eins og hún er.
- Skrá sem endar á `.svg.tpl` er teiknuð í litum þemans: skrifaðu `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eða `{{ icon_orange }}` þar sem litur á að vera.
- Bættu við `preview.png` til að sýna settið þitt í veljaranum. Án hennar teiknar Omarchy forskoðun úr táknunum þínum.

Sjálfgefna settið í `/usr/share/omarchy/icons/papercraft/` er góður staður til að byrja á. Til að breyta einu tákni í sjálfgefna settinu skaltu setja þína útgáfu í `~/.config/omarchy/icons/papercraft/`.

### Ræsing og innskráning

Skjárinn sem biður um lykilorð drifsins þegar tölvan ræsist og innskráningarskjárinn fylgja þemanu líka. Í hvert skipti sem þú skiptir um þema taka þeir upp bakgrunn þess, texta, áherslulit og rauða liti, svo það þarf ekki að velja sérstaka aflæsingarhönnun. Á Apple Silicon Mac-tölvum heldur skjárinn fyrir lykilorð drifsins sjálfgefnu útliti Omarchy, sama hvaða þema er valið.

### Þemun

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
