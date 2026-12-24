# Þemu

Þema stillir liti og bakgrunn alls kerfisins í einu. Omarchy fylgja tuttugu og þrjú falleg þemu. Þú getur valið á milli þeirra í gegnum _Útlit > Þema_ í Omarchy-valmyndinni (`Super + Space`) eða stokkið beint í þemavalið með `Super + Ctrl + T`.

Hvert þema stílar skjáborðið, útstöðina, Neovim, Activity Monitor (btop), vafrann þinn (Chrome, Chromium, Edge eða Brave) og alla Omarchy-skelina: efstu stikuna, valmyndina, tilkynningar, sprettglugga fyrir hljóðstyrk og birtustig og læsiskjáinn. Fyrir Obsidian þarftu að velja Omarchy-þemað handvirkt í gegnum _Útlit > Þemu_ inni í forritinu.

Þemu eru með safn af bakgrunnsmyndum sem þú getur valið á milli með `Super + Ctrl + W`. Sjá [bakgrunna](40-backgrounds.md) til að bæta við þínum eigin.

Þú getur fundið enn fleiri þemu á [síðunni með aukaþemum](https://omarchy.org/themes/) eða jafnvel [búið til þitt eigið þema](43-making-your-own-theme.md).

### Músarbendlar

Opnaðu _Útlit > Bendlar_ til að forskoða settin í núverandi litum þínum. **Kite**, sjálfgefni bendillinn, er með samanbrotinn bendil og hring sem snýst. **Arcade** parar þrepótta kanta og pixlað stundaglas við Arcade-táknin. Báðir fylgja litunum þínum þegar þú skiptir um þemu. Veldu **Adwaita** til að fara aftur í staðlaða bendilinn.

Bendlaþemu sem þú setur upp sjálfur, úr pakka eða í `~/.local/share/icons`, birtast í sama vali með eigin forskoðun. Þau halda sínum eigin litum.

Þú getur líka keyrt `omarchy cursors list`, `omarchy cursors current` og `omarchy cursors set Kite`. Settu upp sett úr Git-safni í _Setja upp > Stíll > Bendlar_ eða með `omarchy cursors install <git-url>`. Til að fjarlægja eitt skaltu nota _Fjarlægja > Bendlar_ eða `omarchy cursors remove <name>`. Þegar virka settið er fjarlægt kemur Kite aftur.

Bendill skjáborðsins breytist strax. Ef gluggi sýnir enn fyrri bendilinn skaltu hætta í forritinu og opna það aftur úr ræsinum. Qt, Electron, XWayland og Flatpak forrit geta haldið bendlinum sem þau hlóðu við ræsingu. Útstöð sem þú áttir þegar opin getur látið fyrra valið ganga áfram til barna sinna.

### Tákn forrita

Táknin í forritaræsinum og bryggjunni eru teiknuð í litum þemans þíns, svo þau breytast með því. Þau koma úr táknasetti, sem þú velur aðskilið frá þemanu í _Útlit > Tákn_, úr forskoðunum hvers setts, á sama hátt og þú velur þema:

- _Papercraft_ er sjálfgefið: allt sem fylgir uppsett, teiknað í einum stíl. Forrit sem þekkjast á merkinu sínu, eins og Chrome, HEY eða YouTube, halda lögun sinni og taka upp liti þemans.
- _Arcade_ teiknar sömu forrit sem 8-bita pixellist, eins og gömul leikjatölva myndi gera.
- _Original_ sýnir hvert forrit með tákninu sem höfundur þess gaf því.

#### Að setja upp og búa til táknasett

Þú getur sett upp táknasett sem einhver annar hefur búið til með _Setja upp > Stíll > Tákn_ (eða `omarchy icons install <git url>`), og fjarlægt það aftur í _Fjarlægja > Tákn_. _Uppfæra > Aukatákn_ sækir nýjustu útgáfuna af settunum sem þú hefur sett upp.

Til að búa til þitt eigið skaltu setja táknin þín í `~/.config/omarchy/icons/<name>/`, eina skrá fyrir hvert forrit, nefnda eftir `Icon=` línunni í `.desktop` skrá forritsins (færslu þess í ræsinum):

- Skrá sem endar á `.svg` er sýnd eins og hún er.
- Skrá sem endar á `.svg.tpl` er teiknuð í litum þemans: skrifaðu `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eða `{{ icon_orange }}` þar sem litur á að vera.
- Bættu við `preview.png` til að sýna settið þitt í valinu. Án hennar teiknar Omarchy forskoðun úr táknunum þínum.

Sjálfgefna settið í `/usr/share/omarchy/icons/papercraft/` er góður staður til að byrja á. Til að breyta einu tákni úr sjálfgefna settinu skaltu setja útgáfuna þína í `~/.config/omarchy/icons/papercraft/`.

### Ræsing og innskráning

Skjárinn sem biður um lykilorð drifsins þegar tölvan ræsir, og innskráningarskjárinn, fylgja þemanu líka. Í hvert skipti sem þú skiptir um þema taka þeir upp bakgrunn þess, texta, áherslulit og rauða liti, svo það er engin sérstök aflæsingarhönnun til að velja. Á Apple Silicon Mac-tölvum heldur skjárinn fyrir lykilorð drifsins sjálfgefnu útliti Omarchy, sama hvert þemað er.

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
