# Теме

Тема одједном поставља боје и позадину целог система. Omarchy долази са двадесет три лепе теме. Можете да бирате између њих преко _Appearance > Theme > Choose_ у Omarchy менију (`Super + Space`) или да пређете директно на бирач тема помоћу `Super + Ctrl + T`.

Свака тема стилизује радну површину, терминал, Neovim, Activity Monitor (btop), ваш прегледач (Chrome, Chromium, Edge или Brave) и целу Omarchy љуску: горњу траку, мени, обавештења, искачуће прозоре за јачину звука и осветљеност и закључани екран. За Obsidian морате ручно да изаберете Omarchy тему преко _Appearance > Themes_ унутар апликације.

Теме имају скуп слика позадине између којих можете да бирате помоћу `Super + Ctrl + W`. Погледајте [позадине](40-backgrounds.md) за додавање сопствених.

Још више тема можете пронаћи на [страници са додатним темама](https://omarchy.org/themes/) или чак [направити сопствену тему](43-making-your-own-theme.md).

### Курсор миша

Отворите _Appearance > Cursors > Choose_ да бисте прегледали скупове у вашим тренутним бојама. **Kite**, подразумевани, има пресавијени показивач и прстен који се окреће. **Arcade** спаја степенасте ивице и пиксел пешчани сат са Arcade иконама. Оба прате ваше боје када мењате теме. Изаберите **Adwaita** да бисте се вратили на стандардни курсор.

Теме курсора које сами инсталирате, из пакета или у `~/.local/share/icons`, појављују се у истом бирачу са сопственим прегледом. Оне задржавају сопствене боје.

Можете и да покренете `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Инсталирајте скуп из Git репозиторијума под _Appearance > Cursors > Install_ или помоћу `omarchy cursors install <git-url>`. Да бисте уклонили један, користите _Appearance > Cursors > Remove_ или `omarchy cursors remove <name>`. Уклањање активног скупа враћа Kite.

Показивач на радној површини се мења одмах. Ако прозор и даље приказује претходни показивач, затворите апликацију и поново је отворите из покретача. Qt, Electron, XWayland и Flatpak апликације могу да задрже курсор који су учитале при покретању. Терминал који сте већ имали отворен може да пренесе претходни избор на своје подређене процесе.

### Иконе апликација

Иконе у покретачу апликација и на доку нацртане су у бојама ваше теме, па се мењају заједно са њом. Оне долазе из скупа икона, који бирате одвојено од теме под _Appearance > Icons > Choose_, из прегледа сваког скупа, на исти начин на који бирате тему:

- _Papercraft_ је подразумевани: све што долази инсталирано, нацртано у једном стилу. Апликације познате по свом логотипу, као што су Chrome, HEY или YouTube, задржавају његов облик и преузимају боје теме.
- _Arcade_ црта исте апликације као 8-битну пиксел уметност, као што би то радила стара играчка конзола.
- _Original_ приказује сваку апликацију са иконом коју јој је дао њен творац.

#### Инсталирање и прављење скупова икона

Можете да инсталирате скуп икона који је неко други направио помоћу _Appearance > Icons > Install_ (или `omarchy icons install <git url>`) и поново га уклоните под _Appearance > Icons > Remove_. _Appearance > Icons > Update_ преузима најновију верзију скупова које сте инсталирали.

Да бисте направили сопствени, ставите своје иконе у `~/.config/omarchy/icons/<name>/`, једну датотеку по апликацији, названу према линији `Icon=` у `.desktop` датотеци апликације (њеној ставци у покретачу):

- Датотека која се завршава на `.svg` приказује се таква каква јесте.
- Датотека која се завршава на `.svg.tpl` црта се у бојама теме: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` тамо где иде боја.
- Додајте `preview.png` да бисте приказали свој скуп у бирачу. Без њега, Omarchy црта преглед од ваших икона.

Подразумевани скуп у `/usr/share/omarchy/icons/papercraft/` је добро место за почетак. Да бисте променили једну икону подразумеваног скупа, ставите своју верзију у `~/.config/omarchy/icons/papercraft/`.

### Покретање и пријављивање

Екран који тражи лозинку вашег диска када се рачунар покреће, као и екран за пријављивање, такође прате тему. Сваки пут када промените тему, оне преузимају њену позадину, текст, акцентну и црвену боју, па нема посебног дизајна за откључавање који треба бирати. На Apple Silicon Mac рачунарима, екран за лозинку диска задржава подразумевани Omarchy изглед без обзира на тему.

### Теме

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
