# Motywy

Motyw ustawia kolory i tło całego systemu za jednym razem. Omarchy zawiera dwadzieścia trzy piękne motywy. Możesz wybierać spośród nich przez _Wygląd > Motyw_ w menu Omarchy (`Super + Space`) albo przejść od razu do selektora motywów za pomocą `Super + Ctrl + T`.

Każdy motyw stylizuje pulpit, terminal, Neovim, Activity Monitor (btop), Twoją przeglądarkę (Chrome, Chromium, Edge lub Brave) oraz całą powłokę Omarchy: pasek górny, menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. W przypadku Obsidian musisz ręcznie wybrać motyw Omarchy przez _Wygląd > Motywy_ wewnątrz aplikacji.

Motywy mają zestaw obrazów tła, spośród których możesz wybierać za pomocą `Super + Ctrl + W`. Zobacz [obrazy tła](40-backgrounds.md), aby dodać własne.

Więcej motywów znajdziesz na [stronie z dodatkowymi motywami](https://omarchy.org/themes/) albo możesz nawet [stworzyć własny motyw](43-making-your-own-theme.md).

### Kursory myszy

Otwórz _Wygląd > Kursory_, aby podejrzeć zestawy w swoich obecnych kolorach. **Kite**, domyślny, ma złożony wskaźnik i wirujący pierścień. **Arcade** łączy postrzępione krawędzie i pikselową klepsydrę z ikonami Arcade. Oba podążają za Twoimi kolorami, gdy zmieniasz motywy. Wybierz **Adwaita**, aby wrócić do standardowego kursora.

Motywy kursorów, które instalujesz samodzielnie, z pakietu albo do `~/.local/share/icons`, pojawiają się w tym samym selektorze z własnym podglądem. Zachowują własne kolory.

Możesz też uruchomić `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Zainstaluj zestaw z repozytorium Git w _Instalacja > Styl > Kursory_ albo za pomocą `omarchy cursors install <git-url>`. Aby usunąć zestaw, użyj _Usuwanie > Kursory_ albo `omarchy cursors remove <name>`. Usunięcie aktywnego zestawu przywraca Kite.

Wskaźnik na pulpicie zmienia się natychmiast. Jeśli okno nadal pokazuje poprzedni wskaźnik, zamknij aplikację i otwórz ją ponownie z launchera. Aplikacje Qt, Electron, XWayland i Flatpak mogą zachować kursor wczytany przy starcie. Terminal, który już był otwarty, może przekazać poprzedni wybór swoim procesom potomnym.

### Ikony aplikacji

Ikony w launcherze aplikacji i w doku są rysowane w kolorach Twojego motywu, więc zmieniają się razem z nim. Pochodzą z zestawu ikon, który wybierasz niezależnie od motywu w _Wygląd > Ikony_, z podglądów każdego zestawu, w ten sam sposób, w jaki wybierasz motyw:

- _Papercraft_ jest domyślny: wszystko, co jest zainstalowane, narysowane w jednym stylu. Aplikacje znane ze swojego logo, jak Chrome, HEY czy YouTube, zachowują swój kształt i przyjmują kolory motywu.
- _Arcade_ rysuje te same aplikacje jako 8-bitową grafikę pikselową, jak na starej konsoli do gier.
- _Original_ pokazuje każdą aplikację z ikoną, jaką nadał jej twórca.

#### Instalowanie i tworzenie zestawów ikon

Zestaw ikon stworzony przez kogoś innego możesz zainstalować w _Instalacja > Styl > Ikony_ (albo `omarchy icons install <git url>`), a usunąć go ponownie w _Usuwanie > Ikony_. _Aktualizacja > Dodatkowe ikony_ pobiera najnowszą wersję zestawów, które masz zainstalowane.

Aby stworzyć własny, umieść swoje ikony w `~/.config/omarchy/icons/<name>/`, po jednym pliku dla każdej aplikacji, nazwanym zgodnie z wierszem `Icon=` w pliku `.desktop` aplikacji (jej wpisie w launcherze):

- Plik kończący się na `.svg` jest pokazywany tak, jak jest.
- Plik kończący się na `.svg.tpl` jest rysowany w kolorach motywu: wpisz `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` lub `{{ icon_orange }}` tam, gdzie ma się znaleźć kolor.
- Dodaj `preview.png`, aby pokazać swój zestaw w selektorze. Bez niego Omarchy rysuje podgląd na podstawie Twoich ikon.

Domyślny zestaw w `/usr/share/omarchy/icons/papercraft/` to dobre miejsce, od którego warto zacząć. Aby zmienić pojedynczą ikonę domyślnego zestawu, umieść swoją wersję w `~/.config/omarchy/icons/papercraft/`.

### Rozruch i logowanie

Ekran, który prosi o hasło do dysku podczas uruchamiania komputera, oraz ekran logowania również podążają za motywem. Za każdym razem, gdy zmieniasz motywy, przejmują jego tło, tekst, akcent i czerwone kolory, więc nie ma osobnego wzoru odblokowywania do wyboru. Na Macach z Apple Silicon ekran hasła do dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Motywy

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
