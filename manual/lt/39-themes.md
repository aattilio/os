# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy pateikiama su dvidešimt trimis gražiomis temomis. Jas galite pasirinkti per _Išvaizda > Tema > Pasirinkti_ Omarchy meniu (`Super + Space`) arba tiesiai pereiti prie temų parinkiklio naudodami `Super + Ctrl + T`.

Kiekviena tema sukuria darbalaukio, terminalo, Neovim, Activity Monitor (btop), jūsų naršyklės (Chrome, Chromium, Edge arba Brave) ir visos Omarchy aplinkos stilių: viršutinės juostos, meniu, pranešimų, garsumo ir ryškumo iššokančių langų bei užrakinimo ekrano. Naudojant Obsidian, Omarchy temą turite rankiniu būdu pasirinkti per _Išvaizda > Temos_ programoje.

Temos turi foninių paveikslėlių rinkinį, iš kurio galite rinktis naudodami `Super + Ctrl + W`. Kaip pridėti savų, žr. [fonai](40-backgrounds.md).

Dar daugiau temų rasite [papildomų temų puslapyje](https://omarchy.org/themes/) arba netgi galite [sukurti savo temą](43-making-your-own-theme.md).

### Pelės žymekliai

Atidarykite _Išvaizda > Žymekliai > Pasirinkti_, kad peržiūrėtumėte rinkinius dabartinėmis spalvomis. **Kite**, numatytasis, turi sulankstytą rodyklę ir besisukantį žiedą. **Arcade** derina laiptuotas briaunas ir pikseliuotą smėlio laikrodį su Arcade piktogramomis. **Monolith** yra santūrusis: pleištas be uodegėlės, tiesios briaunos ir aštrūs kampai visur, o laukimui – blokelių žiedas. Visos trys prisitaiko prie jūsų spalvų keičiant temas. Pasirinkite **Adwaita**, kad grįžtumėte prie standartinio žymeklio.

Žymeklių temos, kurias įdiegiate patys, iš paketo arba į `~/.local/share/icons`, rodomos tame pačiame parinkiklyje su savo peržiūra. Jos išlaiko savas spalvas.

Taip pat galite paleisti `omarchy cursors list`, `omarchy cursors current` ir `omarchy cursors set Kite`. Įdiekite rinkinį iš Git saugyklos per _Išvaizda > Žymekliai > Įdiegti_ arba su `omarchy cursors install <git-url>`. Norėdami jį pašalinti, naudokite _Išvaizda > Žymekliai > Pašalinti_ arba `omarchy cursors remove <name>`. Pašalinus aktyvų rinkinį, grįžta Kite.

Darbalaukio rodyklė pasikeičia iš karto. Jei lange vis dar rodoma ankstesnė rodyklė, uždarykite programą ir vėl atidarykite ją iš paleidyklės. Qt, Electron, XWayland ir Flatpak programos gali išlaikyti žymeklį, kurį įkėlė paleidimo metu. Jau atidarytas terminalas gali perduoti ankstesnį pasirinkimą savo antriniams procesams.

### Programų piktogramos

Piktogramos programų paleidyklėje ir doke piešiamos jūsų temos spalvomis, todėl keičiasi kartu su ja. Jos gaunamos iš piktogramų rinkinio, kurį pasirenkate atskirai nuo temos per _Išvaizda > Piktogramos > Pasirinkti_, iš kiekvieno rinkinio peržiūrų, taip pat, kaip renkate temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programos, atpažįstamos iš logotipo, pvz., Chrome, HEY ar YouTube, išlaiko jo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programas piešia kaip 8 bitų pikseliuotą grafiką, kaip senoje žaidimų konsolėje.
- _Original_ kiekvieną programą rodo su piktograma, kurią jai suteikė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Kito sukurtą piktogramų rinkinį galite įdiegti per _Išvaizda > Piktogramos > Įdiegti_ (arba `omarchy icons install <git url>`), o pašalinti – per _Išvaizda > Piktogramos > Pašalinti_. _Išvaizda > Piktogramos > Atnaujinti_ atsisiunčia naujausią įdiegtų rinkinių versiją.

Norėdami sukurti savo rinkinį, įdėkite piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programai, pavadintą pagal programos `.desktop` failo (jos paleidyklės įrašo) eilutę `Icon=`:

- Failas, besibaigiantis `.svg`, rodomas toks, koks yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: ten, kur turi būti spalva, rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}`.
- Pridėkite `preview.png`, kad jūsų rinkinys būtų rodomas parinkiklyje. Be jo Omarchy nupiešia peržiūrą iš jūsų piktogramų.

Numatytasis rinkinys `/usr/share/omarchy/icons/papercraft/` yra gera vieta pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įdėkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Paleidimas ir prisijungimas

Ekranas, kuriame paleidžiant kompiuterį prašoma disko slaptažodžio, ir prisijungimo ekranas taip pat paklūsta temai. Kiekvieną kartą pakeitus temas, jie perima jos fono, teksto, akcento ir raudoną spalvas, todėl nėra atskiro atrakinimo dizaino, kurį reikėtų rinktis. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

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
