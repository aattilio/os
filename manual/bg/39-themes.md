# Теми

Една тема задава наведнъж цветовете и фона на цялата система. Omarchy идва с двадесет и три красиви теми. Можете да избирате между тях чрез _Външен вид > Тема_ в менюто на Omarchy (`Super + Space`) или да прескочите направо към избора на тема с `Super + Ctrl + T`.

Всяка тема оформя работния плот, терминала, Neovim, Activity Monitor (btop), браузъра ви (Chrome, Chromium, Edge или Brave) и цялата обвивка на Omarchy: горната лента, менюто, известията, изскачащите прозорци за силата на звука и яркостта и заключения екран. За Obsidian трябва ръчно да изберете темата на Omarchy чрез _Външен вид > Теми_ вътре в приложението.

Темите имат набор от фонови изображения, между които можете да избирате с `Super + Ctrl + W`. Вижте [фонове](40-backgrounds.md), за да добавите свои собствени.

Можете да намерите още повече теми на [страницата с допълнителни теми](https://omarchy.org/themes/) или дори да [създадете своя собствена тема](43-making-your-own-theme.md).

### Икони на приложенията

Иконите в стартера за приложения и в дока са нарисувани в цветовете на вашата тема, така че се променят заедно с нея. Те идват от комплект икони, който избирате отделно от темата под _Външен вид > Икони_, от предварителни прегледи на всеки комплект, по същия начин, по който избирате тема:

- _Papercraft_ е по подразбиране: всичко, което идва инсталирано, нарисувано в един стил. Приложенията, познати по логото си, като Chrome, HEY или YouTube, запазват формата му и приемат цветовете на темата.
- _Arcade_ рисува същите приложения като 8-битов пиксел арт, както би направила една стара игрова конзола.
- _Original_ показва всяко приложение с иконата, която създателят му е дал.

#### Инсталиране и създаване на комплекти икони

Можете да инсталирате комплект икони, който някой друг е направил, с _Инсталиране > Стил > Икони_ (или `omarchy icons install <git url>`), и да го премахнете отново под _Премахване > Икони_. _Актуализиране > Допълнителни икони_ изтегля най-новата версия на комплектите, които сте инсталирали.

За да направите свой собствен, поставете иконите си в `~/.config/omarchy/icons/<name>/`, по един файл за приложение, кръстен на реда `Icon=` от `.desktop` файла на приложението (неговия запис в стартера):

- Файл, завършващ на `.svg`, се показва такъв, какъвто е.
- Файл, завършващ на `.svg.tpl`, се рисува в цветовете на темата: напишете `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, където отива цвят.
- Добавете `preview.png`, за да покажете комплекта си в инструмента за избор. Без такъв Omarchy рисува предварителен преглед от вашите икони.

Комплектът по подразбиране в `/usr/share/omarchy/icons/papercraft/` е добро място, от което да започнете. За да промените една икона от комплекта по подразбиране, поставете вашата версия в `~/.config/omarchy/icons/papercraft/`.

### Стартиране и влизане

Екранът, който иска паролата за диска ви, когато компютърът стартира, и екранът за влизане също следват темата. Всеки път, когато смените тема, те поемат нейния фон и цветовете ѝ за текст, акцент и червено, така че няма отделен дизайн за отключване, който да избирате. При Mac с Apple Silicon екранът за парола на диска запазва вида по подразбиране на Omarchy, каквато и да е темата.

### Темите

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
