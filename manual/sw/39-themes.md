# Mandhari

Mandhari huweka rangi na mandharinyuma ya mfumo mzima kwa wakati mmoja. Omarchy huja na mandhari ishirini na tatu nzuri. Unaweza kuchagua kati yazo kupitia _Mwonekano > Mandhari_ katika menyu ya Omarchy (`Super + Space`) au kuruka moja kwa moja hadi kwenye kiteua-mandhari kwa kutumia `Super + Ctrl + T`.

Kila mandhari huweka mtindo wa eneo-kazi, terminal, Neovim, Activity Monitor (btop), kivinjari chako (Chrome, Chromium, Edge au Brave), na shell nzima ya Omarchy: upau wa juu, menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Kwa Obsidian, lazima uchague mwenyewe mandhari ya Omarchy kupitia _Mwonekano > Mandhari_ ndani ya programu.

Mandhari zina seti ya picha za mandharinyuma ambazo unaweza kuchagua kati yazo kwa kutumia `Super + Ctrl + W`. Tazama [mandharinyuma](40-backgrounds.md) kwa kuongeza zako mwenyewe.

Unaweza kupata mandhari zaidi hata kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) au hata [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

### Aikoni za programu

Aikoni zilizo katika kizindua-programu na doki huchorwa kwa rangi za mandhari yako, kwa hivyo hubadilika pamoja nayo. Hutoka kwenye seti ya aikoni, ambayo unaichagua tofauti na mandhari chini ya _Mwonekano > Aikoni_, kutoka kwenye hakikisho za kila seti, kwa njia ileile unavyochagua mandhari:

- _Papercraft_ ndiyo chaguomsingi: kila kitu kilichosakinishwa, kimechorwa kwa mtindo mmoja. Programu zinazojulikana kwa nembo zake, kama Chrome, HEY, au YouTube, huhifadhi umbo lake na kupata rangi za mandhari.
- _Arcade_ huchora programu hizo hizo kama sanaa ya pikseli ya 8-bit, kama vile konsoli ya zamani ya michezo ingefanya.
- _Original_ huonyesha kila programu na aikoni ambayo mtengenezaji wake aliipa.

#### Kusakinisha na kutengeneza seti za aikoni

Unaweza kusakinisha seti ya aikoni ambayo mtu mwingine ametengeneza kwa _Sakinisha > Mtindo > Aikoni_ (au `omarchy icons install <git url>`), na kuiondoa tena chini ya _Ondoa > Aikoni_. _Sasisha > Aikoni za Ziada_ huleta toleo jipya zaidi la seti ulizosakinisha.

Ili kutengeneza yako mwenyewe, weka aikoni zako katika `~/.config/omarchy/icons/<name>/`, faili moja kwa kila programu, iliyopewa jina kulingana na mstari wa `Icon=` wa faili ya `.desktop` ya programu (kiingizio chake cha kizindua):

- Faili inayoishia na `.svg` huonyeshwa kama ilivyo.
- Faili inayoishia na `.svg.tpl` huchorwa kwa rangi za mandhari: andika `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` au `{{ icon_orange }}` pale rangi inapoenda.
- Ongeza `preview.png` ili kuonyesha seti yako katika kiteuzi. Bila moja, Omarchy huchora hakikisho kutoka kwenye aikoni zako.

Seti chaguomsingi katika `/usr/share/omarchy/icons/papercraft/` ni mahali pazuri pa kuanzia. Ili kubadilisha aikoni moja ya seti chaguomsingi, weka toleo lako katika `~/.config/omarchy/icons/papercraft/`.

### Kuwasha na kuingia

Skrini inayokuomba nenosiri la diski yako wakati kompyuta inapoanza, na skrini ya kuingia, pia hufuata mandhari. Kila unapobadilisha mandhari, huchukua mandharinyuma yake, maandishi, rangi ya msisitizo, na rangi nyekundu, kwa hivyo hakuna muundo tofauti wa kufungua wa kuchagua. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski huhifadhi mwonekano chaguomsingi wa Omarchy bila kujali mandhari.

### Mandhari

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
