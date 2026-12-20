# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy pateikiama su dvidešimt trimis gražiomis temomis. Jas galite pasirinkti per _Išvaizda > Tema_ Omarchy meniu (`Super + Space`) arba pereiti tiesiai prie temų parinkiklio naudodami `Super + Ctrl + T`.

Kiekviena tema formuoja darbalaukio, terminalo, Neovim, Activity Monitor (btop), jūsų naršyklės (Chrome, Chromium, Edge arba Brave) ir visos Omarchy aplinkos stilių: viršutinę juostą, meniu, pranešimus, garso ir ryškumo iššokančius langus bei užrakinimo ekraną. Obsidian programoje Omarchy temą turite rankiniu būdu pasirinkti per _Išvaizda > Temos_ programos viduje.

Temos turi foninių vaizdų rinkinį, iš kurio galite rinktis naudodami `Super + Ctrl + W`. Žr. [fonai](40-backgrounds.md), jei norite pridėti savo.

Dar daugiau temų galite rasti [papildomų temų puslapyje](https://omarchy.org/themes/) arba net [susikurti savo temą](43-making-your-own-theme.md).

### Programėlių piktogramos

Programėlių paleidimo priemonės ir doko piktogramos piešiamos jūsų temos spalvomis, todėl keičiasi kartu su ja. Jos yra iš piktogramų rinkinio, kurį pasirenkate atskirai nuo temos skiltyje _Išvaizda > Piktogramos_, peržiūrėdami kiekvieno rinkinio peržiūras, taip pat, kaip renkantis temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programėlės, žinomos iš savo logotipo, pavyzdžiui, Chrome, HEY arba YouTube, išlaiko savo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programėles piešia kaip 8 bitų pikselių grafiką, kaip tai darytų sena žaidimų konsolė.
- _Original_ kiekvieną programėlę rodo su piktograma, kurią jai suteikė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Kito sukurta piktogramų rinkinį galite įdiegti per _Diegimas > Stilius > Piktogramos_ (arba `omarchy icons install <git url>`), o pašalinti – per _Šalinimas > Piktogramos_. _Atnaujinimas > Papildomos piktogramos_ atsiunčia naujausią jūsų įdiegtų rinkinių versiją.

Norėdami susikurti savo, įkelkite piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programėlei, pavadintą pagal programėlės `.desktop` failo (jos paleidimo įrašo) eilutę `Icon=`:

- Failas, besibaigiantis `.svg`, rodomas toks, koks yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}` ten, kur turi būti spalva.
- Pridėkite `preview.png`, kad rinkinys būtų rodomas parinkiklyje. Be jo Omarchy peržiūrą nupiešia iš jūsų piktogramų.

Numatytasis rinkinys, esantis `/usr/share/omarchy/icons/papercraft/`, yra gera vieta pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įkelkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Paleidimas ir prisijungimas

Ekranas, kuris paleidžiant kompiuterį prašo disko slaptažodžio, ir prisijungimo ekranas taip pat atitinka temą. Kiekvieną kartą keičiant temas, jie perima jos foną, tekstą, akcento ir raudoną spalvas, todėl nėra atskiro atrakinimo dizaino, kurį reikėtų rinktis. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia tema būtų pasirinkta.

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
