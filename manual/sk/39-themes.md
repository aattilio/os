# Témy

Téma nastaví farby a pozadie celého systému naraz. Omarchy prichádza s dvadsiatimi tromi krásnymi témami. Môžete si medzi nimi vybrať cez _Vzhľad > Téma_ v menu Omarchy (`Super + Space`) alebo skočiť priamo do výberu témy pomocou `Super + Ctrl + T`.

Každá téma upravuje štýl pracovnej plochy, terminálu, Neovim, Activity Monitor (btop), vášho prehliadača (Chrome, Chromium, Edge alebo Brave) a celého prostredia Omarchy: horný panel, menu, oznámenia, vyskakovacie okná hlasitosti a jasu a zamykaciu obrazovku. Pri Obsidian musíte tému Omarchy vybrať ručne cez _Vzhľad > Témy_ vnútri aplikácie.

Témy majú sadu obrázkov pozadia, medzi ktorými môžete vyberať pomocou `Super + Ctrl + W`. Pozrite si [pozadia](40-backgrounds.md), ak chcete pridať vlastné.

Ešte viac tém nájdete na [stránke s ďalšími témami](https://omarchy.org/themes/) alebo si dokonca môžete [vytvoriť vlastnú tému](43-making-your-own-theme.md).

### Ikony aplikácií

Ikony v spúšťači aplikácií a v doku sú kreslené vo farbách vašej témy, takže sa menia spolu s ňou. Pochádzajú zo sady ikon, ktorú si vyberáte oddelene od témy pod _Vzhľad > Ikony_, z ukážok jednotlivých sád, rovnakým spôsobom, ako si vyberáte tému:

- _Papercraft_ je predvolená: všetko, čo je nainštalované, nakreslené v jednom štýle. Aplikácie známe svojím logom, ako Chrome, HEY alebo YouTube, si zachovávajú svoj tvar a preberajú farby témy.
- _Arcade_ kreslí tie isté aplikácie ako 8-bitový pixel art, ako by to urobila stará herná konzola.
- _Original_ zobrazuje každú aplikáciu s ikonou, ktorú jej dal jej tvorca.

#### Inštalácia a tvorba sád ikon

Sadu ikon, ktorú vytvoril niekto iný, môžete nainštalovať pomocou _Inštalovať > Štýl > Ikony_ (alebo `omarchy icons install <git url>`) a znova ju odstrániť pod _Odstrániť > Ikony_. _Aktualizovať > Extra ikony_ stiahne najnovšiu verziu sád, ktoré máte nainštalované.

Ak chcete vytvoriť vlastnú, umiestnite svoje ikony do `~/.config/omarchy/icons/<name>/`, jeden súbor pre každú aplikáciu, pomenovaný podľa riadka `Icon=` v súbore `.desktop` aplikácie (jej záznam v spúšťači):

- Súbor končiaci na `.svg` sa zobrazí tak, ako je.
- Súbor končiaci na `.svg.tpl` sa kreslí vo farbách témy: napíšte `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` alebo `{{ icon_orange }}` tam, kde má byť farba.
- Pridajte `preview.png`, aby sa vaša sada zobrazila vo výbere. Bez neho Omarchy nakreslí ukážku z vašich ikon.

Predvolená sada v `/usr/share/omarchy/icons/papercraft/` je dobré miesto, odkiaľ začať. Ak chcete zmeniť jedinú ikonu predvolenej sady, umiestnite svoju verziu do `~/.config/omarchy/icons/papercraft/`.

### Zavádzanie a prihlásenie

Obrazovka, ktorá pri spustení počítača pýta heslo k disku, a prihlasovacia obrazovka tiež sledujú tému. Zakaždým, keď prepnete témy, preberú jej pozadie, text, akcentové a červené farby, takže si netreba vyberať samostatný dizajn odomykania. Na Macoch s Apple Silicon si obrazovka s heslom k disku zachováva predvolený vzhľad Omarchy bez ohľadu na tému.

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
