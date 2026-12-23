# Teme

Tema naenkrat določi barve in ozadje celotnega sistema. Omarchy ima triindvajset čudovitih tem. Med njimi lahko izbirate prek _Videz > Tema_ v meniju Omarchy (`Super + Space`) ali pa neposredno odprete izbirnik tem s `Super + Ctrl + T`.

Vsaka tema oblikuje namizje, terminal, Neovim, Activity Monitor (btop), vaš brskalnik (Chrome, Chromium, Edge ali Brave) ter celotno lupino Omarchy: vrhnjo vrstico, meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Za Obsidian morate temo Omarchy izbrati ročno prek _Videz > Teme_ znotraj aplikacije.

Teme imajo nabor slik za ozadje, med katerimi lahko izbirate s `Super + Ctrl + W`. Glejte [ozadja](40-backgrounds.md) za dodajanje svojih.

Še več tem lahko najdete na [strani z dodatnimi temami](https://omarchy.org/themes/) ali celo [izdelate svojo temo](43-making-your-own-theme.md).

### Ikone aplikacij

Ikone v zaganjalniku aplikacij in v doku so izrisane v barvah vaše teme, zato se spreminjajo skupaj z njo. Izhajajo iz nabora ikon, ki ga izberete ločeno od teme prek _Videz > Ikone_, iz predogledov posameznega nabora, na enak način, kot izberete temo:

- _Papercraft_ je privzeti: vse, kar je nameščeno, je izrisano v enem slogu. Aplikacije, znane po svojem logotipu, kot so Chrome, HEY ali YouTube, ohranijo svojo obliko in prevzamejo barve teme.
- _Arcade_ izriše iste aplikacije kot 8-bitno pikselsko grafiko, kot bi jo stara igralna konzola.
- _Original_ prikaže vsako aplikacijo z ikono, ki ji jo je dal njen izdelovalec.

#### Nameščanje in ustvarjanje naborov ikon

Nabor ikon, ki ga je izdelal nekdo drug, lahko namestite prek _Namesti > Slog > Ikone_ (ali `omarchy icons install <git url>`), odstranite pa ga znova prek _Odstrani > Ikone_. _Posodobi > Dodatne ikone_ pridobi najnovejšo različico naborov, ki jih imate nameščene.

Če želite izdelati svojega, svoje ikone postavite v `~/.config/omarchy/icons/<name>/`, eno datoteko na aplikacijo, poimenovano po vrstici `Icon=` v datoteki `.desktop` te aplikacije (njenem vnosu v zaganjalniku):

- Datoteka, ki se konča na `.svg`, je prikazana takšna, kot je.
- Datoteka, ki se konča na `.svg.tpl`, je izrisana v barvah teme: tam, kjer gre barva, zapišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ali `{{ icon_orange }}`.
- Dodajte `preview.png`, da bo vaš nabor prikazan v izbirniku. Brez njega Omarchy izriše predogled iz vaših ikon.

Privzeti nabor v `/usr/share/omarchy/icons/papercraft/` je dobro izhodišče. Če želite spremeniti eno samo ikono privzetega nabora, svojo različico postavite v `~/.config/omarchy/icons/papercraft/`.

### Zagon in prijava

Zaslon, ki ob zagonu računalnika zahteva geslo za disk, in prijavni zaslon prav tako sledita temi. Vsakič, ko zamenjate temo, prevzameta njeno ozadje, besedilo, poudarno in rdečo barvo, zato ni ločenega videza za odklepanje, ki bi ga morali izbirati. Na računalnikih Apple Silicon Mac zaslon za geslo za disk ohrani privzeti videz Omarchy ne glede na temo.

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
