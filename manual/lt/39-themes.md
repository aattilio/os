# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy turi dvidešimt tris gražias temas. Galite rinktis jas per _Išvaizda > Tema_ Omarchy meniu (`Super + Space`) arba pereiti tiesiai prie temų pasirinkimo naudodami `Super + Ctrl + T`.

Kiekviena tema formuoja darbalaukį, terminalą, Neovim, Activity Monitor (btop), jūsų naršyklę (Chrome, Chromium, Edge arba Brave) ir visą Omarchy apvalkalą: viršutinę juostą, meniu, pranešimus, garso ir ryškumo iššokančius langus bei užrakinimo ekraną. Obsidian programoje Omarchy temą turite rankiniu būdu pasirinkti per _Išvaizda > Temos_ programos viduje.

Temos turi foninių paveikslėlių rinkinį, iš kurio galite rinktis naudodami `Super + Ctrl + W`. Kaip pridėti savų, žr. [fonai](40-backgrounds.md).

Dar daugiau temų rasite [papildomų temų puslapyje](https://omarchy.org/themes/) arba galite net [susikurti savo temą](43-making-your-own-theme.md).

### Pelės žymekliai

Atidarykite _Išvaizda > Žymekliai_, kad peržiūrėtumėte rinkinius dabartinėmis savo spalvomis. **Kite**, numatytasis, turi sulenktą rodyklę ir besisukantį žiedą. **Arcade** derina laiptuotus kraštus ir pikseliuotą smėlio laikrodį su Arcade piktogramomis. Abi seka jūsų spalvas, kai keičiate temas. Pasirinkite **Adwaita**, kad grįžtumėte prie standartinio žymeklio.

Žymeklių temos, kurias įdiegiate patys, iš paketo arba į `~/.local/share/icons`, rodomos tame pačiame pasirinkime su savo peržiūra. Jos išlaiko savo spalvas.

Taip pat galite paleisti `omarchy cursors list`, `omarchy cursors current` ir `omarchy cursors set Kite`. Įdiekite rinkinį iš Git saugyklos per _Įdiegti > Stilius > Žymekliai_ arba su `omarchy cursors install <git-url>`. Norėdami vieną pašalinti, naudokite _Pašalinti > Žymekliai_ arba `omarchy cursors remove <name>`. Pašalinus aktyvų rinkinį grąžinamas Kite.

Darbalaukio rodyklė pasikeičia iš karto. Jei langas vis dar rodo ankstesnę rodyklę, užverkite programą ir vėl atidarykite ją iš paleidyklės. Qt, Electron, XWayland ir Flatpak programos gali išlaikyti žymeklį, kurį įkėlė paleidimo metu. Jau atidarytas terminalas gali perduoti ankstesnį pasirinkimą savo antriniams procesams.

### Programų piktogramos

Programų piktogramos paleidyklėje ir doke nupieštos jūsų temos spalvomis, todėl keičiasi kartu su ja. Jos gaunamos iš piktogramų rinkinio, kurį renkatės atskirai nuo temos per _Išvaizda > Piktogramos_, iš kiekvieno rinkinio peržiūrų, taip pat, kaip renkatės temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programos, atpažįstamos iš jų logotipo, pvz., Chrome, HEY arba YouTube, išlaiko jo formą ir įgauna temos spalvas.
- _Arcade_ piešia tas pačias programas kaip 8-bit pikselių grafiką, kaip darytų sena žaidimų konsolė.
- _Original_ rodo kiekvieną programą su piktograma, kurią jai davė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Galite įdiegti kieno nors kito sukurtą piktogramų rinkinį per _Įdiegti > Stilius > Piktogramos_ (arba `omarchy icons install <git url>`) ir vėl jį pašalinti per _Pašalinti > Piktogramos_. _Atnaujinti > Papildomos piktogramos_ atsiunčia naujausią įdiegtų rinkinių versiją.

Norėdami susikurti savo, sudėkite savo piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programai, pavadintą pagal programos `.desktop` failo (jos paleidyklės įrašo) `Icon=` eilutę:

- Failas, besibaigiantis `.svg`, rodomas toks, koks yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: ten, kur turi būti spalva, rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}`.
- Pridėkite `preview.png`, kad jūsų rinkinys būtų rodomas pasirinkime. Be jo Omarchy peržiūrą nupiešia iš jūsų piktogramų.

Numatytasis rinkinys `/usr/share/omarchy/icons/papercraft/` yra gera vieta, nuo kurios pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įdėkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Paleidimas ir prisijungimas

Ekranas, kuris paleidžiant kompiuterį prašo jūsų disko slaptažodžio, ir prisijungimo ekranas taip pat seka temą. Kiekvieną kartą, kai perjungiate temas, jie perima jos fono, teksto, akcento ir raudoną spalvas, todėl nėra atskiro atrakinimo dizaino, kurį reikėtų rinktis. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia tema būtų.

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
