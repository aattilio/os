# Téamaí

Socraíonn téama dathanna agus cúlra an chórais ar fad in éineacht. Tagann Omarchy le trí théama is fiche álainne. Is féidir leat roghnú eatarthu trí _Dealramh > Téama_ sa roghchlár Omarchy (`Super + Space`) nó léim díreach chuig an roghnóir téamaí le `Super + Ctrl + T`.

Stílíonn gach téama an deasc, an teirminéal, Neovim, an Monatóir Gníomhaíochta (btop), do bhrabhsálaí (Chrome, Chromium, Edge nó Brave), agus sliogán iomlán Omarchy: an barra uachtarach, an roghchlár, fógraí, preabfhuinneoga na fuaime agus na gile, agus an scáileán glais. Maidir le Obsidian, ní mór duit téama Omarchy a roghnú de láimh trí _Dealramh > Téamaí_ laistigh den aip.

Tá tacar íomhánna cúlra ag téamaí ar féidir leat roghnú eatarthu le `Super + Ctrl + W`. Féach [cúlraí](40-backgrounds.md) chun do chuid féin a chur leis.

Is féidir leat níos mó téamaí fós a aimsiú ar [an leathanach téamaí breise](https://omarchy.org/themes/) nó fiú [do théama féin a dhéanamh](43-making-your-own-theme.md).

### Deilbhíní aipeanna

Tarraingítear na deilbhíní sa tosaitheoir aipeanna agus sa doca i ndathanna do théama, mar sin athraíonn siad in éineacht leis. Tagann siad ó thacar deilbhíní, a roghnaíonn tú ar leithligh ón téama faoi _Dealramh > Deilbhíní_, ó réamhamhairc ar gach tacar, ar an mbealach céanna a roghnaíonn tú téama:

- _Papercraft_ an réamhshocrú: gach rud a thagann suiteáilte, tarraingthe in aon stíl amháin. Coinníonn aipeanna a aithnítear as a lógó, cosúil le Chrome, HEY, nó YouTube, a gcruth agus glacann siad dathanna an téama chucu.
- _Arcade_ tarraingíonn sé na haipeanna céanna mar ealaín picteilíní 8-giotán, mar a dhéanfadh sean-chonsól cluichí.
- _Original_ taispeánann sé gach aip leis an deilbhín a thug a dhéantóir di.

#### Tacair deilbhíní a shuiteáil agus a dhéanamh

Is féidir leat tacar deilbhíní a rinne duine eile a shuiteáil le _Suiteáil > Stíl > Deilbhíní_ (nó `omarchy icons install <git url>`), agus é a bhaint arís faoi _Bain > Deilbhíní_. Faigheann _Nuashonraigh > Deilbhíní Breise_ an leagan is déanaí de na tacair atá suiteáilte agat.

Chun do thacar féin a dhéanamh, cuir do dheilbhíní i `~/.config/omarchy/icons/<name>/`, comhad amháin in aghaidh na haipe, ainmnithe i ndiaidh líne `Icon=` de chomhad `.desktop` na haipe (a hiontráil tosaitheora):

- Taispeántar comhad dar críoch `.svg` mar atá sé.
- Tarraingítear comhad dar críoch `.svg.tpl` i ndathanna an téama: scríobh `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nó `{{ icon_orange }}` san áit a dtéann dath.
- Cuir `preview.png` leis chun do thacar a thaispeáint sa roghnóir. Gan ceann, tarraingíonn Omarchy réamhamharc ó do dheilbhíní.

Is áit mhaith le tosú é an tacar réamhshocraithe i `/usr/share/omarchy/icons/papercraft/`. Chun deilbhín aonair den tacar réamhshocraithe a athrú, cuir do leagan i `~/.config/omarchy/icons/papercraft/`.

### Tosú agus logáil isteach

Leanann an scáileán a iarrann pasfhocal do thiomántáin nuair a thosaíonn an ríomhaire, agus an scáileán logála isteach, an téama freisin. Gach uair a athraíonn tú téamaí, glacann siad a chúlra, a théacs, a dhath béime, agus a dhathanna dearga chucu, mar sin níl aon dearadh díghlasála ar leith le roghnú. Ar Macanna Apple Silicon, coinníonn scáileán pasfhocail an tiomántáin cuma réamhshocraithe Omarchy is cuma cén téama atá ann.

### Na téamaí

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
