# Теми

Тема одночасно задає кольори та фон усієї системи. Omarchy постачається з двадцятьма трьома красивими темами. Вибирати між ними можна через _Вигляд > Тема_ в меню Omarchy (`Super + Space`) або перейти безпосередньо до вибору теми за допомогою `Super + Ctrl + T`.

Кожна тема оформлює робочий стіл, термінал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge або Brave) і всю оболонку Omarchy: верхню панель, меню, сповіщення, спливні вікна гучності та яскравості й екран блокування. Для Obsidian тему Omarchy потрібно вибрати вручну через _Вигляд > Теми_ всередині застосунку.

Теми мають набір фонових зображень, між якими можна вибирати за допомогою `Super + Ctrl + W`. Див. [фони](40-backgrounds.md), щоб додати власні.

Ще більше тем можна знайти на [сторінці додаткових тем](https://omarchy.org/themes/) або навіть [створити власну тему](43-making-your-own-theme.md).

### Піктограми застосунків

Піктограми в засобі запуску застосунків і в доці намальовані в кольорах вашої теми, тож вони змінюються разом із нею. Вони походять із набору піктограм, який ви вибираєте окремо від теми в розділі _Вигляд > Піктограми_ за попередніми переглядами кожного набору, так само, як вибираєте тему:

- _Papercraft_ — стандартний варіант: усе, що встановлено, намальовано в одному стилі. Застосунки, впізнавані за своїм логотипом, як-от Chrome, HEY або YouTube, зберігають свою форму й набувають кольорів теми.
- _Arcade_ малює ті самі застосунки як 8-бітне піксельне мистецтво, як це зробила б стара ігрова консоль.
- _Original_ показує кожен застосунок із піктограмою, яку йому дав його творець.

#### Встановлення та створення наборів піктограм

Набір піктограм, створений кимось іншим, можна встановити через _Встановити > Стиль > Піктограми_ (або `omarchy icons install <git url>`), а видалити його знову в розділі _Видалити > Піктограми_. _Оновити > Додаткові піктограми_ завантажує найновішу версію встановлених вами наборів.

Щоб створити власний набір, покладіть свої піктограми до `~/.config/omarchy/icons/<name>/`, по одному файлу на застосунок, названому відповідно до рядка `Icon=` у файлі `.desktop` застосунку (його записі засобу запуску):

- Файл із закінченням `.svg` показується таким, яким він є.
- Файл із закінченням `.svg.tpl` малюється в кольорах теми: напишіть `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` або `{{ icon_orange }}` там, де має бути колір.
- Додайте `preview.png`, щоб показати свій набір у засобі вибору. Без нього Omarchy намалює попередній перегляд із ваших піктограм.

Стандартний набір у `/usr/share/omarchy/icons/papercraft/` — хороша відправна точка. Щоб змінити одну піктограму стандартного набору, покладіть свою версію до `~/.config/omarchy/icons/papercraft/`.

### Завантаження та вхід

Екран, який запитує пароль вашого диска під час запуску комп’ютера, та екран входу також слідують за темою. Щоразу, коли ви перемикаєте теми, вони переймають її фон, текст, акцентний і червоний кольори, тож окремого дизайну розблокування вибирати не потрібно. На комп’ютерах Mac з Apple Silicon екран пароля диска зберігає стандартний вигляд Omarchy незалежно від теми.

### Теми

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
