# Teme

Tema naenkrat nastavi barve in ozadje celotnega sistema. Omarchy prinaša triindvajset čudovitih tem. Med njimi lahko izbirate prek _Videz > Tema_ v meniju Omarchy (`Super + Space`) ali pa skočite naravnost v izbirnik tem s `Super + Ctrl + T`.

Vsaka tema oblikuje namizje, terminal, Neovim, Activity Monitor (btop), vaš brskalnik (Chrome, Chromium, Edge ali Brave) in celotno lupino Omarchy: zgornjo vrstico, meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Za Obsidian morate temo Omarchy ročno izbrati prek _Videz > Teme_ v aplikaciji.

Teme imajo nabor slik za ozadje, med katerimi lahko izbirate s `Super + Ctrl + W`. Za dodajanje lastnih glejte [ozadja](40-backgrounds.md).

Še več tem najdete na [strani z dodatnimi temami](https://omarchy.org/themes/) ali pa celo [ustvarite svojo temo](43-making-your-own-theme.md).

### Ikone aplikacij

Ikone v zaganjalniku aplikacij in v doku so narisane v barvah vaše teme, zato se spreminjajo skupaj z njo. Izvirajo iz nabora ikon, ki ga izberete ločeno od teme pod _Videz > Ikone_, iz predogledov posameznega nabora, na enak način, kot izberete temo:

- _Papercraft_ je privzeti: vse, kar je nameščeno, narisano v enem slogu. Aplikacije, znane po svojem logotipu, kot so Chrome, HEY ali YouTube, obdržijo svojo obliko in prevzamejo barve teme.
- _Arcade_ nariše iste aplikacije kot 8-bitno slikovno umetnost v pikah, kot bi to storila stara igralna konzola.
- _Original_ prikaže vsako aplikacijo z ikono, ki ji jo je dal njen izdelovalec.

#### Nameščanje in ustvarjanje naborov ikon

Nabor ikon, ki ga je ustvaril nekdo drug, lahko namestite z _Namesti > Slog > Ikone_ (ali `omarchy icons install <git url>`) in ga znova odstranite pod _Odstrani > Ikone_. _Posodobi > Dodatne ikone_ prenese najnovejšo različico naborov, ki jih imate nameščene.

Če želite ustvariti svojega, postavite ikone v `~/.config/omarchy/icons/<name>/`, eno datoteko za vsako aplikacijo, poimenovano po vrstici `Icon=` v datoteki `.desktop` aplikacije (njenem vnosu v zaganjalnik):

- Datoteka, ki se konča z `.svg`, je prikazana takšna, kot je.
- Datoteka, ki se konča z `.svg.tpl`, je narisana v barvah teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ali `{{ icon_orange }}`, kamor gre barva.
- Dodajte `preview.png`, da bo vaš nabor prikazan v izbirniku. Brez nje Omarchy nariše predogled iz vaših ikon.

Privzeti nabor v `/usr/share/omarchy/icons/papercraft/` je dobro izhodišče. Če želite spremeniti eno samo ikono privzetega nabora, postavite svojo različico v `~/.config/omarchy/icons/papercraft/`.

### Zagon in prijava

Zaslon, ki ob zagonu računalnika zahteva geslo vašega diska, in prijavni zaslon prav tako sledita temi. Vsakič, ko zamenjate temo, prevzameta njeno ozadje, besedilo, poudarjeno in rdečo barvo, zato ni nobenega ločenega videza za odklepanje, ki bi ga bilo treba izbrati. Na računalnikih Mac z Apple Silicon zaslon za geslo diska ohrani privzeti videz Omarchy ne glede na temo.

### Teme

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
