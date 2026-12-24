# Темы

Тема задаёт цвета и фон всей системы сразу. В Omarchy поставляется двадцать три красивых темы. Выбрать их можно через _Appearance > Theme_ в меню Omarchy (`Super + Space`) или перейти сразу к выбору темы с помощью `Super + Ctrl + T`.

Каждая тема оформляет рабочий стол, терминал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge или Brave) и всю оболочку Omarchy: верхнюю панель, меню, уведомления, всплывающие окна громкости и яркости, а также экран блокировки. Для Obsidian тему Omarchy нужно вручную выбрать через _Appearance > Themes_ внутри приложения.

У тем есть набор фоновых изображений, между которыми можно переключаться с помощью `Super + Ctrl + W`. См. [фоны](40-backgrounds.md) о том, как добавить свои.

Ещё больше тем можно найти на [странице дополнительных тем](https://omarchy.org/themes/) или даже [создать свою тему](43-making-your-own-theme.md).

### Курсоры мыши

Откройте _Appearance > Cursors_, чтобы посмотреть наборы в ваших текущих цветах. **Kite**, набор по умолчанию, имеет сложенный указатель и вращающееся кольцо. **Arcade** сочетает ступенчатые края и пиксельные песочные часы с иконками Arcade. Оба набора следуют вашим цветам при смене тем. Выберите **Adwaita**, чтобы вернуться к стандартному курсору.

Темы курсоров, которые вы устанавливаете сами, из пакета или в `~/.local/share/icons`, появятся в том же окне выбора со своим собственным предпросмотром. Они сохраняют свои собственные цвета.

Можно также выполнить `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Установить набор из Git-репозитория можно через _Install > Style > Cursors_ или с помощью `omarchy cursors install <git-url>`. Чтобы удалить набор, используйте _Remove > Cursors_ или `omarchy cursors remove <name>`. Удаление активного набора вернёт Kite.

Указатель на рабочем столе меняется сразу. Если в каком-то окне всё ещё отображается предыдущий указатель, закройте приложение и снова откройте его из лаунчера. Приложения на Qt, Electron, XWayland и Flatpak могут сохранять курсор, загруженный при запуске. Уже открытый терминал может передать предыдущий выбор своим дочерним процессам.

### Иконки приложений

Иконки в лаунчере приложений и в доке нарисованы в цветах вашей темы, поэтому они меняются вместе с ней. Они берутся из набора иконок, который выбирается отдельно от темы в _Appearance > Icons_ по предпросмотрам каждого набора, так же, как вы выбираете тему:

- _Papercraft_ — набор по умолчанию: всё, что установлено, нарисовано в одном стиле. Приложения, узнаваемые по своему логотипу, такие как Chrome, HEY или YouTube, сохраняют его форму и принимают цвета темы.
- _Arcade_ рисует те же приложения как 8-битный пиксель-арт, как это сделала бы старая игровая приставка.
- _Original_ показывает каждое приложение с иконкой, которую дал ему его создатель.

#### Установка и создание наборов иконок

Вы можете установить набор иконок, созданный кем-то другим, через _Install > Style > Icons_ (или `omarchy icons install <git url>`) и снова удалить его через _Remove > Icons_. _Update > Extra Icons_ загружает последние версии установленных у вас наборов.

Чтобы создать свой набор, поместите свои иконки в `~/.config/omarchy/icons/<name>/`, по одному файлу на приложение, с именем, соответствующим строке `Icon=` в `.desktop`-файле приложения (его записи в лаунчере):

- Файл с расширением `.svg` показывается как есть.
- Файл с расширением `.svg.tpl` рисуется в цветах темы: пишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, где должен быть цвет.
- Добавьте `preview.png`, чтобы показать ваш набор в окне выбора. Без него Omarchy нарисует предпросмотр из ваших иконок.

Набор по умолчанию в `/usr/share/omarchy/icons/papercraft/` — хорошая отправная точка. Чтобы изменить одну иконку из набора по умолчанию, поместите свою версию в `~/.config/omarchy/icons/papercraft/`.

### Загрузка и вход

Экран, который запрашивает пароль от диска при запуске компьютера, и экран входа тоже следуют теме. Каждый раз при смене темы они принимают её фон, цвета текста, акцентный и красный цвета, поэтому отдельного оформления для разблокировки выбирать не нужно. На компьютерах Mac с Apple Silicon экран пароля от диска сохраняет оформление Omarchy по умолчанию независимо от темы.

### Темы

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
