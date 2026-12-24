# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy turi dvidešimt tris gražias temas. Jas galite pasirinkti per _Appearance > Theme > Choose_ Omarchy meniu (`Super + Space`) arba pereiti tiesiai prie temų pasirinkimo naudodami `Super + Ctrl + T`.

Kiekviena tema formuoja darbalaukio, terminalo, Neovim, Activity Monitor (btop), jūsų naršyklės (Chrome, Chromium, Edge arba Brave) ir visos Omarchy aplinkos stilių: viršutinę juostą, meniu, pranešimus, garso ir ryškumo iššokančiuosius langus bei užrakinimo ekraną. Obsidian programoje Omarchy temą turite pasirinkti rankiniu būdu per _Appearance > Themes_ pačioje programoje.

Temos turi fonų vaizdų rinkinį, iš kurio galite pasirinkti naudodami `Super + Ctrl + W`. Žr. [fonus](40-backgrounds.md), jei norite pridėti savų.

Dar daugiau temų rasite [papildomų temų puslapyje](https://omarchy.org/themes/) arba net galite [sukurti savo temą](43-making-your-own-theme.md).

### Pelės žymekliai

Atidarykite _Appearance > Cursors > Choose_, kad peržiūrėtumėte rinkinius dabartinėmis spalvomis. **Kite**, numatytasis, turi sulankstytą rodyklę ir besisukantį žiedą. **Arcade** derina laiptuotas briaunas ir pikselinį smėlio laikrodį su Arcade piktogramomis. Abu prisitaiko prie jūsų spalvų, kai keičiate temas. Pasirinkite **Adwaita**, kad grįžtumėte prie standartinio žymeklio.

Žymeklių temos, kurias įdiegiate patys, iš paketo arba į `~/.local/share/icons`, rodomos tame pačiame pasirinkimo lange su savo peržiūra. Jos išlaiko savo spalvas.

Taip pat galite paleisti `omarchy cursors list`, `omarchy cursors current` ir `omarchy cursors set Kite`. Įdiekite rinkinį iš Git saugyklos per _Appearance > Cursors > Install_ arba naudodami `omarchy cursors install <git-url>`. Norėdami jį pašalinti, naudokite _Appearance > Cursors > Remove_ arba `omarchy cursors remove <name>`. Pašalinus aktyvų rinkinį, grąžinamas Kite.

Darbalaukio rodyklė pasikeičia iš karto. Jei lange vis dar rodoma ankstesnė rodyklė, uždarykite programą ir vėl ją atidarykite iš paleidyklės. Qt, Electron, XWayland ir Flatpak programos gali išlaikyti žymeklį, kurį įkėlė paleidimo metu. Jau atidarytas terminalas gali perduoti ankstesnį pasirinkimą savo antriniams procesams.

### Programų piktogramos

Programų paleidyklėje ir doke esančios piktogramos piešiamos jūsų temos spalvomis, todėl jos keičiasi kartu su ja. Jos gaunamos iš piktogramų rinkinio, kurį pasirinkate atskirai nuo temos per _Appearance > Icons > Choose_, iš kiekvieno rinkinio peržiūrų, taip pat, kaip pasirenkate temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programos, žinomos pagal savo logotipą, pavyzdžiui, Chrome, HEY arba YouTube, išlaiko savo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programas piešia kaip 8 bitų pikselių grafiką, kaip tai darytų sena žaidimų konsolė.
- _Original_ rodo kiekvieną programą su piktograma, kurią jai suteikė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Kitų sukurtą piktogramų rinkinį galite įdiegti per _Appearance > Icons > Install_ (arba `omarchy icons install <git url>`) ir vėl jį pašalinti per _Appearance > Icons > Remove_. _Appearance > Icons > Update_ atsisiunčia naujausią jūsų įdiegtų rinkinių versiją.

Norėdami sukurti savo, įdėkite piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programai, pavadintą pagal programos `.desktop` failo (jos paleidyklės įrašo) eilutę `Icon=`:

- Failas, besibaigiantis `.svg`, rodomas toks, koks yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}` ten, kur turi būti spalva.
- Pridėkite `preview.png`, kad jūsų rinkinys būtų rodomas pasirinkimo lange. Be jo Omarchy nupiešia peržiūrą iš jūsų piktogramų.

Numatytasis rinkinys, esantis `/usr/share/omarchy/icons/papercraft/`, yra gera vieta pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įdėkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Paleidimas ir prisijungimas

Ekrane, kuriame kompiuteriui paleidžiantis prašoma disko slaptažodžio, ir prisijungimo ekrane taip pat taikoma tema. Kiekvieną kartą, kai keičiate temas, jie perima jos foną, tekstą, akcento ir raudoną spalvas, todėl nėra atskiro atrakinimo dizaino, kurį reikėtų pasirinkti. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia tema būtų pasirinkta.

### Temos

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
