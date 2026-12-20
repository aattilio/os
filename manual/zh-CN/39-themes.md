# 主题

主题会一次性设定整个系统的颜色和背景。Omarchy 自带二十三个精美的主题。你可以通过 Omarchy 菜单（`Super + Space`）中的 _外观 > 主题_ 在它们之间选择，或者使用 `Super + Ctrl + T` 直接跳转到主题选择器。

每个主题都会为桌面、终端、Neovim、活动监视器（btop）、你的浏览器（Chrome、Chromium、Edge 或 Brave）以及整个 Omarchy shell 设置样式：顶栏、菜单、通知、音量和亮度弹窗，以及锁屏。对于 Obsidian，你必须在应用内通过 _外观 > 主题_ 手动选择 Omarchy 主题。

主题带有一组背景图片，你可以使用 `Super + Ctrl + W` 在它们之间挑选。有关添加你自己的背景，请参阅[背景](40-backgrounds.md)。

你可以在[额外主题页面](https://omarchy.org/themes/)上找到更多主题，甚至可以[制作你自己的主题](43-making-your-own-theme.md)。

### 应用图标

应用启动器和坞中的图标会以你的主题的颜色绘制，因此它们会随主题一起变化。它们来自图标集，你可以在 _外观 > 图标_ 下与主题分开挑选，挑选方式与挑选主题相同，都是从每个图标集的预览中选择：

- _Papercraft_ 是默认选项：所有已安装的应用，都以同一种风格绘制。像 Chrome、HEY 或 YouTube 这样以其标志为人所知的应用，会保留其形状，并采用主题的颜色。
- _Arcade_ 将相同的应用绘制为 8 位像素艺术，就像老式游戏机那样。
- _Original_ 以应用制造商赋予它的图标显示每个应用。

#### 安装和制作图标集

你可以通过 _安装 > 样式 > 图标_（或 `omarchy icons install <git url>`）安装别人制作的图标集，并通过 _移除 > 图标_ 再次将其移除。_更新 > 额外图标_ 会获取你已安装的图标集的最新版本。

要制作你自己的图标集，请将你的图标放在 `~/.config/omarchy/icons/<name>/` 中，每个应用一个文件，文件名取自该应用的 `.desktop` 文件（其启动器条目）中的 `Icon=` 行：

- 以 `.svg` 结尾的文件会按原样显示。
- 以 `.svg.tpl` 结尾的文件会以主题的颜色绘制：在需要颜色的地方写 `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` 或 `{{ icon_orange }}`。
- 添加一个 `preview.png`，以便在选择器中显示你的图标集。如果没有，Omarchy 会根据你的图标绘制一个预览。

位于 `/usr/share/omarchy/icons/papercraft/` 的默认图标集是一个很好的起点。要更改默认图标集中的单个图标，请将你的版本放在 `~/.config/omarchy/icons/papercraft/` 中。

### 启动和登录

计算机启动时要求你输入驱动器密码的屏幕，以及登录屏幕，也会跟随主题。每次你切换主题时，它们都会采用其背景、文本、强调色和红色，因此没有单独的解锁设计需要挑选。在 Apple Silicon Mac 上，无论主题是什么，驱动器密码屏幕都会保持 Omarchy 的默认外观。

### 这些主题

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
