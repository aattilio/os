# Motívy

Motív nastaví farby a pozadie celého systému naraz. Omarchy prichádza s dvadsiatimi tromi krásnymi motívmi. Môžete si medzi nimi vybrať cez _Vzhľad > Motív_ v menu Omarchy (`Super + Space`) alebo skočiť priamo do výberu motívu pomocou `Super + Ctrl + T`.

Každý motív upraví vzhľad pracovnej plochy, terminálu, Neovim, Activity Monitor (btop), vášho prehliadača (Chrome, Chromium, Edge alebo Brave) a celého shellu Omarchy: horného panela, menu, oznámení, vyskakovacích okien hlasitosti a jasu a uzamknutej obrazovky. V Obsidian si musíte motív Omarchy vybrať ručne cez _Vzhľad > Motívy_ priamo v aplikácii.

Motívy majú sadu obrázkov pozadia, medzi ktorými si môžete vyberať pomocou `Super + Ctrl + W`. Pozrite si [pozadia](40-backgrounds.md), kde nájdete, ako pridať vlastné.

Ešte viac motívov nájdete na [stránke s ďalšími motívmi](https://omarchy.org/themes/) alebo si dokonca [vytvorte vlastný motív](43-making-your-own-theme.md).

### Ikony aplikácií

Ikony v spúšťači aplikácií a v docku sú vykreslené vo farbách vášho motívu, takže sa menia spolu s ním. Pochádzajú zo sady ikon, ktorú si vyberáte oddelene od motívu v časti _Vzhľad > Ikony_, z ukážok jednotlivých sád, rovnakým spôsobom, ako si vyberáte motív:

- _Papercraft_ je predvolená: všetko, čo je nainštalované, vykreslené v jednom štýle. Aplikácie známe svojím logom, ako Chrome, HEY alebo YouTube, si zachovajú jeho tvar a prevezmú farby motívu.
- _Arcade_ vykresľuje tie isté aplikácie ako 8-bitovú pixelovú grafiku, ako by to urobila stará herná konzola.
- _Original_ zobrazuje každú aplikáciu s ikonou, ktorú jej dal jej tvorca.

#### Inštalácia a tvorba sád ikon

Sadu ikon, ktorú vytvoril niekto iný, môžete nainštalovať cez _Inštalácia > Štýl > Ikony_ (alebo `omarchy icons install <git url>`) a znova ju odstrániť v časti _Odstrániť > Ikony_. _Aktualizácia > Extra ikony_ stiahne najnovšiu verziu sád, ktoré máte nainštalované.

Ak si chcete vytvoriť vlastnú, umiestnite svoje ikony do `~/.config/omarchy/icons/<name>/`, jeden súbor pre každú aplikáciu, pomenovaný podľa riadku `Icon=` v súbore `.desktop` danej aplikácie (jej položke spúšťača):

- Súbor končiaci na `.svg` sa zobrazí tak, ako je.
- Súbor končiaci na `.svg.tpl` sa vykreslí vo farbách motívu: napíšte `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` alebo `{{ icon_orange }}` tam, kam patrí farba.
- Pridajte `preview.png`, aby sa vaša sada zobrazila vo výbere. Bez neho Omarchy vykreslí ukážku z vašich ikon.

Predvolená sada v `/usr/share/omarchy/icons/papercraft/` je dobrým miestom, odkiaľ začať. Ak chcete zmeniť jednu ikonu predvolenej sady, umiestnite svoju verziu do `~/.config/omarchy/icons/papercraft/`.

### Zavádzanie systému a prihlásenie

Obrazovka, ktorá pri spustení počítača žiada heslo k disku, a prihlasovacia obrazovka tiež sledujú motív. Vždy, keď prepnete motívy, prevezmú jeho pozadie, text, akcentové a červené farby, takže netreba vyberať samostatný dizajn odomykania. Na Macoch s Apple Silicon si obrazovka hesla k disku zachováva predvolený vzhľad Omarchy bez ohľadu na motív.

### Motívy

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
