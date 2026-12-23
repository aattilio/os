# Темы

Тема задаёт цвета и фон всей системы сразу. Omarchy поставляется с двадцатью тремя красивыми темами. Выбрать между ними можно через _Appearance > Theme_ в меню Omarchy (`Super + Space`) или перейти напрямую к выбору темы с помощью `Super + Ctrl + T`.

Каждая тема оформляет рабочий стол, терминал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge или Brave) и всю оболочку Omarchy: верхнюю панель, меню, уведомления, всплывающие окна громкости и яркости и экран блокировки. Для Obsidian тему Omarchy нужно вручную выбрать через _Appearance > Themes_ внутри приложения.

У тем есть набор фоновых изображений, между которыми можно выбирать с помощью `Super + Ctrl + W`. См. [фоновые изображения](40-backgrounds.md) о том, как добавить свои.

Ещё больше тем можно найти на [странице дополнительных тем](https://omarchy.org/themes/) или даже [создать свою тему](43-making-your-own-theme.md).

### Значки приложений

Значки в панели запуска приложений и в доке нарисованы в цветах вашей темы, поэтому они меняются вместе с ней. Они берутся из набора значков, который вы выбираете отдельно от темы в разделе _Appearance > Icons_ по предпросмотрам каждого набора, точно так же, как выбираете тему:

- _Papercraft_ — вариант по умолчанию: всё, что установлено, нарисовано в одном стиле. Приложения, известные по своему логотипу, такие как Chrome, HEY или YouTube, сохраняют свою форму и принимают цвета темы.
- _Arcade_ рисует те же приложения как 8-битный пиксель-арт, как это сделала бы старая игровая консоль.
- _Original_ показывает каждое приложение со значком, который ему дал его создатель.

#### Установка и создание наборов значков

Установить набор значков, созданный кем-то другим, можно с помощью _Install > Style > Icons_ (или `omarchy icons install <git url>`), а снова удалить его — в разделе _Remove > Icons_. _Update > Extra Icons_ загружает последнюю версию установленных у вас наборов.

Чтобы создать свой набор, поместите свои значки в `~/.config/omarchy/icons/<name>/`, по одному файлу на приложение, с именем по строке `Icon=` из `.desktop`-файла приложения (его записи в панели запуска):

- Файл с расширением `.svg` показывается как есть.
- Файл с расширением `.svg.tpl` рисуется в цветах темы: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, где должен быть цвет.
- Добавьте `preview.png`, чтобы показать свой набор в окне выбора. Без него Omarchy нарисует предпросмотр из ваших значков.

Набор по умолчанию в `/usr/share/omarchy/icons/papercraft/` — хорошее место, с которого можно начать. Чтобы изменить один значок из набора по умолчанию, поместите свою версию в `~/.config/omarchy/icons/papercraft/`.

### Загрузка и вход

Экран, который запрашивает пароль от диска при запуске компьютера, и экран входа тоже следуют теме. Каждый раз при переключении тем они перенимают её фон, текст, акцентный и красный цвета, поэтому отдельного оформления для разблокировки выбирать не нужно. На Mac с Apple Silicon экран пароля от диска сохраняет внешний вид Omarchy по умолчанию, какой бы ни была тема.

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
