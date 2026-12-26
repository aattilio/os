# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga tuleb kaasa kakskümmend kolm ilusat teemat. Neid saad valida Omarchy menüüs (`Super + Space`) jaotuses _Välimus > Teema > Vali_ või hüpata otse teemavalijasse klahvidega `Super + Ctrl + T`.

Iga teema kujundab töölauda, terminali, Neovimi, Activity Monitori (btop), sinu brauserit (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemist riba, menüüd, teatisi, helitugevuse ja heleduse hüpikaknaid ning lukustuskuva. Obsidianis pead Omarchy teema käsitsi valima rakenduse jaotuses _Välimus > Teemad_.

Teemadel on hulk taustapilte, mille vahel saad valida klahvidega `Super + Ctrl + W`. Oma piltide lisamise kohta vaata [taustapildid](40-backgrounds.md).

Veel teemasid leiad [lisateemade lehelt](https://omarchy.org/themes/) või saad isegi [oma teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Välimus > Kursorid > Vali_, et komplekte oma praegustes värvides eelvaadata. Vaikekomplektil **Kite** on volditud osuti ja pöörlev rõngas. **Arcade** ühendab astmelised servad ja pikslitest liivakella Arcade'i ikoonidega. **Monolith** on see kainem: sabata kiil, sirged servad ja teravad nurgad läbivalt ning ootamiseks klotsidest rõngas. Kõik kolm järgivad sinu värve, kui teemat vahetad. Standardkursori juurde naasmiseks vali **Adwaita**.

Kursoriteemad, mille installid ise paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need hoiavad oma värve.

Samuti saad käivitada käsud `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Installi komplekt Giti hoidlast jaotuses _Välimus > Kursorid > Installi_ või käsuga `omarchy cursors install <git-url>`. Komplekti eemaldamiseks kasuta jaotust _Välimus > Kursorid > Eemalda_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob Kite tagasi.

Töölauaosuti muutub kohe. Kui aken näitab endiselt eelmist osutit, sulge rakendus ja ava see käivitajast uuesti. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad hoida kursorit, mille nad käivitamisel laadisid. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitaja ja doki ikoonid on joonistatud sinu teema värvides, seega muutuvad need koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi jaotuses _Välimus > Ikoonid > Vali_ iga komplekti eelvaadete seast samamoodi, nagu valid teemat:

- _Papercraft_ on vaikekomplekt: kõik, mis tuleb installituna kaasa, on joonistatud ühes stiilis. Rakendused, mida tuntakse nende logo järgi, nagu Chrome, HEY või YouTube, hoiavad oma kuju ja võtavad teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikslikunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust ikooniga, mille selle tegija talle andis.

#### Ikoonikomplektide installimine ja tegemine

Kellegi teise tehtud ikoonikomplekti saad installida jaotuses _Välimus > Ikoonid > Installi_ (või käsuga `omarchy icons install <git url>`) ja selle jaotuses _Välimus > Ikoonid > Eemalda_ jälle eemaldada. _Välimus > Ikoonid > Värskenda_ toob sinu installitud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitajakirje) rea `Icon=` järgi:

- `.svg` lõpuga faili näidatakse sellisena, nagu see on.
- `.svg.tpl` lõpuga fail joonistatakse teema värvides: kirjuta värvi kohale `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}`.
- Lisa `preview.png`, et oma komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea koht alustamiseks. Vaikekomplekti ühe ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Kuva, mis küsib arvuti käivitamisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta-, teksti-, aktsendi- ja punased värvid, seega pole vaja eraldi avamiskujundust valida. Apple Siliconiga Macidel hoiab ketta parooli kuva Omarchy vaikekujundust, mis tahes teema puhul.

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
