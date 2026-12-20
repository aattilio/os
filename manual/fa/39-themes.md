# تم‌ها

یک تم، رنگ‌ها و پس‌زمینهٔ کل سیستم را یک‌جا تعیین می‌کند. Omarchy با بیست‌وسه تم زیبا همراه است. می‌توانید از طریق _Appearance > Theme_ در منوی Omarchy (`Super + Space`) بین آن‌ها انتخاب کنید یا با `Super + Ctrl + T` مستقیم سراغ انتخاب‌گر تم بروید.

هر تم به دسکتاپ، ترمینال، Neovim، Activity Monitor (btop)، مرورگرتان (Chrome، Chromium، Edge یا Brave) و کل پوستهٔ Omarchy سبک می‌دهد: نوار بالایی، منو، اعلان‌ها، پنجره‌های بازشوی صدا و روشنایی، و صفحهٔ قفل. برای Obsidian، باید تم Omarchy را به‌صورت دستی از طریق _Appearance > Themes_ داخل برنامه انتخاب کنید.

تم‌ها مجموعه‌ای از تصاویر پس‌زمینه دارند که می‌توانید با `Super + Ctrl + W` بین آن‌ها انتخاب کنید. برای افزودن تصاویر خودتان، [پس‌زمینه‌ها](40-backgrounds.md) را ببینید.

می‌توانید تم‌های بیشتری را در [صفحهٔ تم‌های اضافی](https://omarchy.org/themes/) پیدا کنید یا حتی [تم خودتان را بسازید](43-making-your-own-theme.md).

### آیکون‌های برنامه‌ها

آیکون‌ها در لانچر برنامه و داک با رنگ‌های تم‌تان کشیده می‌شوند، پس همراه با آن تغییر می‌کنند. آن‌ها از یک مجموعه‌آیکون می‌آیند که آن را جدا از تم، در بخش _Appearance > Icons_، از پیش‌نمایش‌های هر مجموعه و درست به همان روشی که یک تم را انتخاب می‌کنید، انتخاب می‌کنید:

- _Papercraft_ پیش‌فرض است: همهٔ چیزهایی که نصب‌شده می‌آیند، با یک سبک کشیده شده‌اند. برنامه‌هایی که با لوگویشان شناخته می‌شوند، مثل Chrome، HEY یا YouTube، شکلشان را حفظ می‌کنند و رنگ‌های تم را به خود می‌گیرند.
- _Arcade_ همان برنامه‌ها را به‌صورت پیکسل‌آرت ۸ بیتی می‌کشد، همان‌طور که یک کنسول بازی قدیمی می‌کشید.
- _Original_ هر برنامه را با آیکونی نشان می‌دهد که سازنده‌اش به آن داده است.

#### نصب و ساخت مجموعه‌آیکون‌ها

می‌توانید مجموعه‌آیکونی را که شخص دیگری ساخته با _Install > Style > Icons_ (یا `omarchy icons install <git url>`) نصب کنید، و دوباره آن را در بخش _Remove > Icons_ حذف کنید. _Update > Extra Icons_ آخرین نسخهٔ مجموعه‌هایی را که نصب کرده‌اید می‌آورد.

برای ساخت مجموعهٔ خودتان، آیکون‌هایتان را در `~/.config/omarchy/icons/<name>/` بگذارید، برای هر برنامه یک فایل، که نامش از روی خط `Icon=` در فایل `.desktop` آن برنامه (ورودی لانچر آن) گرفته شده باشد:

- فایلی که به `.svg` ختم می‌شود همان‌طور که هست نشان داده می‌شود.
- فایلی که به `.svg.tpl` ختم می‌شود با رنگ‌های تم کشیده می‌شود: هرجا که یک رنگ می‌آید، `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` بنویسید.
- یک `preview.png` اضافه کنید تا مجموعه‌تان در انتخاب‌گر نشان داده شود. بدون آن، Omarchy پیش‌نمایشی از روی آیکون‌هایتان می‌کشد.

مجموعهٔ پیش‌فرض در `/usr/share/omarchy/icons/papercraft/` محل خوبی برای شروع است. برای تغییر یک آیکون منفرد از مجموعهٔ پیش‌فرض، نسخهٔ خودتان را در `~/.config/omarchy/icons/papercraft/` بگذارید.

### بوت و ورود

صفحه‌ای که هنگام روشن شدن رایانه رمز عبور درایوتان را می‌خواهد، و صفحهٔ ورود، هم از تم پیروی می‌کنند. هر بار که تم‌ها را عوض می‌کنید، آن‌ها پس‌زمینه، متن، رنگ تأکیدی و رنگ‌های قرمز آن را می‌گیرند، پس طراحی جداگانه‌ای برای بازکردن قفل وجود ندارد که انتخابش کنید. در مک‌های Apple Silicon، صفحهٔ رمز عبور درایو هر تم‌ای که باشد، ظاهر پیش‌فرض Omarchy را حفظ می‌کند.

### تم‌ها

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
