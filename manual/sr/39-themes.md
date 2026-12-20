# Теме

Тема одједном поставља боје и позадину целог система. Omarchy долази са двадесет три прелепе теме. Можете да бирате између њих преко _Изглед > Тема_ у Omarchy менију (`Super + Space`) или да пређете директно на бирач тема помоћу `Super + Ctrl + T`.

Свака тема стилизује радну површину, терминал, Neovim, Activity Monitor (btop), ваш прегледач (Chrome, Chromium, Edge или Brave) и целу Omarchy љуску: горњу траку, мени, обавештења, искачуће прозоре за јачину звука и осветљеност и закључани екран. За Obsidian, морате ручно да изаберете Omarchy тему преко _Изглед > Теме_ унутар апликације.

Теме имају скуп позадинских слика између којих можете да бирате помоћу `Super + Ctrl + W`. Погледајте [позадине](40-backgrounds.md) за додавање сопствених.

Још више тема можете пронаћи на [страници са додатним темама](https://omarchy.org/themes/) или чак [направити сопствену тему](43-making-your-own-theme.md).

### Иконе апликација

Иконе у покретачу апликација и на доку нацртане су у бојама ваше теме, па се мењају заједно са њом. Оне потичу из скупа икона, који бирате одвојено од теме под _Изглед > Иконе_, из прегледа сваког скупа, на исти начин на који бирате тему:

- _Papercraft_ је подразумевани: све што долази инсталирано, нацртано у једном стилу. Апликације познате по свом логотипу, као што су Chrome, HEY или YouTube, задржавају свој облик и преузимају боје теме.
- _Arcade_ црта исте апликације као пикселску графику од 8 бита, као што би то радила стара играчка конзола.
- _Original_ приказује сваку апликацију са иконом коју јој је дао њен творац.

#### Инсталирање и прављење скупова икона

Скуп икона који је направио неко други можете да инсталирате помоћу _Инсталирање > Стил > Иконе_ (или `omarchy icons install <git url>`), а да га поново уклоните под _Уклањање > Иконе_. _Ажурирање > Додатне иконе_ преузима најновију верзију скупова које сте инсталирали.

Да бисте направили сопствени, ставите своје иконе у `~/.config/omarchy/icons/<name>/`, по једну датотеку за сваку апликацију, именовану према линији `Icon=` из `.desktop` датотеке те апликације (њеног уноса у покретачу):

- Датотека која се завршава на `.svg` приказује се онаква каква јесте.
- Датотека која се завршава на `.svg.tpl` црта се у бојама теме: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` тамо где иде боја.
- Додајте `preview.png` да бисте свој скуп приказали у бирачу. Без тога, Omarchy црта преглед на основу ваших икона.

Подразумевани скуп у `/usr/share/omarchy/icons/papercraft/` добро је место за почетак. Да бисте променили једну икону подразумеваног скупа, ставите своју верзију у `~/.config/omarchy/icons/papercraft/`.

### Покретање и пријављивање

Екран који тражи лозинку вашег диска када се рачунар покрене и екран за пријављивање такође прате тему. Сваки пут када промените тему, они преузимају њену позадину, текст, акцентну и црвену боју, тако да не постоји посебан дизајн за откључавање који треба бирати. На рачунарима Apple Silicon Mac, екран за лозинку диска задржава подразумевани изглед система Omarchy без обзира на тему.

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
