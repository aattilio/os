# Mandhari

Mandhari huweka rangi na mandharinyuma ya mfumo mzima kwa wakati mmoja. Omarchy huja na mandhari ishirini na tatu nzuri. Unaweza kuchagua kati yao kupitia _Appearance > Theme > Choose_ katika menyu ya Omarchy (`Super + Space`) au kuruka moja kwa moja hadi kwenye kiteua mandhari kwa kutumia `Super + Ctrl + T`.

Kila mandhari huweka mtindo wa eneo-kazi, terminali, Neovim, Activity Monitor (btop), kivinjari chako (Chrome, Chromium, Edge au Brave), na shell nzima ya Omarchy: upau wa juu, menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Kwa Obsidian, lazima uchague mwenyewe mandhari ya Omarchy kupitia _Appearance > Themes_ ndani ya programu.

Mandhari zina seti ya picha za mandharinyuma ambazo unaweza kuchagua kati yao kwa kutumia `Super + Ctrl + W`. Tazama [mandharinyuma](40-backgrounds.md) kwa kuongeza zako mwenyewe.

Unaweza kupata mandhari zaidi zaidi kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) au hata [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

### Viashirio vya kipanya

Fungua _Appearance > Cursors > Choose_ ili kuhakiki seti katika rangi zako za sasa. **Kite**, chaguo-msingi, ina kiashirio kilichokunjwa na pete inayozunguka. **Arcade** huoanisha kingo zenye ngazi na saa ya mchanga ya pikseli na aikoni za Arcade. Zote hufuata rangi zako unapobadilisha mandhari. Chagua **Adwaita** ili kurudi kwenye kiashirio cha kawaida.

Mandhari za viashirio unazojisakinishia mwenyewe, kutoka kwenye kifurushi au hadi `~/.local/share/icons`, huonekana katika kiteua hicho hicho zikiwa na hakiki yake yenyewe. Huhifadhi rangi zake zenyewe.

Unaweza pia kuendesha `omarchy cursors list`, `omarchy cursors current` na `omarchy cursors set Kite`. Sakinisha seti kutoka kwenye hazina ya Git chini ya _Appearance > Cursors > Install_ au kwa `omarchy cursors install <git-url>`. Ili kuondoa moja, tumia _Appearance > Cursors > Remove_ au `omarchy cursors remove <name>`. Kuondoa seti inayotumika hurejesha Kite.

Kiashirio cha eneo-kazi hubadilika mara moja. Kama dirisha bado linaonyesha kiashirio kilichopita, funga na ufungue tena programu kutoka kwenye kizindua. Programu za Qt, Electron, XWayland na Flatpak zinaweza kuhifadhi kiashirio walichopakia wakati wa kuwasha. Terminali ambayo tayari ulikuwa umeifungua inaweza kupitisha chaguo lililopita kwa michakato yake mtoto.

### Aikoni za programu

Aikoni zilizo katika kizindua programu na doki huchorwa kwa rangi za mandhari yako, kwa hiyo hubadilika pamoja nayo. Hutoka kwenye seti ya aikoni, ambayo unaichagua tofauti na mandhari chini ya _Appearance > Icons > Choose_, kutoka kwenye hakiki za kila seti, kwa njia ile ile unavyochagua mandhari:

- _Papercraft_ ni chaguo-msingi: kila kitu kinachokuja kikiwa kimesakinishwa, kimechorwa kwa mtindo mmoja. Programu zinazojulikana kwa nembo yake, kama Chrome, HEY, au YouTube, huhifadhi umbo lake na kuchukua rangi za mandhari.
- _Arcade_ huchora programu hizo hizo kama sanaa ya pikseli ya 8-bit, kama vile kiweko cha zamani cha michezo kingefanya.
- _Original_ huonyesha kila programu ikiwa na aikoni ambayo mtengenezaji wake aliipa.

#### Kusakinisha na kutengeneza seti za aikoni

Unaweza kusakinisha seti ya aikoni ambayo mtu mwingine ametengeneza kwa _Appearance > Icons > Install_ (au `omarchy icons install <git url>`), na kuiondoa tena chini ya _Appearance > Icons > Remove_. _Appearance > Icons > Update_ huleta toleo jipya zaidi la seti ulizosakinisha.

Ili kutengeneza yako mwenyewe, weka aikoni zako katika `~/.config/omarchy/icons/<name>/`, faili moja kwa kila programu, iliyopewa jina kulingana na mstari wa `Icon=` wa faili ya `.desktop` ya programu (kiingilio chake cha kizindua):

- Faili inayoishia na `.svg` huonyeshwa kama ilivyo.
- Faili inayoishia na `.svg.tpl` huchorwa kwa rangi za mandhari: andika `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` au `{{ icon_orange }}` mahali ambapo rangi huenda.
- Ongeza `preview.png` ili kuonyesha seti yako katika kiteua. Bila moja, Omarchy huchora hakiki kutoka kwenye aikoni zako.

Seti chaguo-msingi katika `/usr/share/omarchy/icons/papercraft/` ni mahali pazuri pa kuanzia. Ili kubadilisha aikoni moja ya seti chaguo-msingi, weka toleo lako katika `~/.config/omarchy/icons/papercraft/`.

### Kuwasha na kuingia

Skrini inayokuomba nenosiri la hifadhi yako kompyuta inapowasha, na skrini ya kuingia, pia hufuata mandhari. Kila unapobadilisha mandhari, huchukua mandharinyuma yake, maandishi, rangi ya msisitizo, na rangi nyekundu, kwa hiyo hakuna muundo tofauti wa kufungua wa kuchagua. Kwenye Mac za Apple Silicon, skrini ya nenosiri la hifadhi huhifadhi mwonekano chaguo-msingi wa Omarchy vyovyote mandhari yalivyo.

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
