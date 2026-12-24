# تم‌ها

یک تم رنگ‌ها و پس‌زمینه کل سیستم را یک‌جا تعیین می‌کند. Omarchy با بیست‌وسه تم زیبا عرضه می‌شود. می‌توانید از طریق _Appearance > Theme_ در منوی Omarchy (`Super + Space`) بین آن‌ها انتخاب کنید یا با `Super + Ctrl + T` مستقیم به انتخاب‌گر تم بروید.

هر تم به دسکتاپ، ترمینال، Neovim، Activity Monitor (btop)، مرورگرتان (Chrome، Chromium، Edge یا Brave) و کل پوسته Omarchy سبک می‌دهد: نوار بالا، منو، اعلان‌ها، پنجره‌های بازشوی صدا و روشنایی و صفحه قفل. برای Obsidian، باید تم Omarchy را به‌صورت دستی از طریق _Appearance > Themes_ در داخل برنامه انتخاب کنید.

تم‌ها مجموعه‌ای از تصاویر پس‌زمینه دارند که می‌توانید با `Super + Ctrl + W` بین آن‌ها انتخاب کنید. برای افزودن تصاویر خودتان، [پس‌زمینه‌ها](40-backgrounds.md) را ببینید.

می‌توانید تم‌های بیشتری را در [صفحه تم‌های اضافی](https://omarchy.org/themes/) پیدا کنید یا حتی [تم خودتان را بسازید](43-making-your-own-theme.md).

### نشانگرهای ماوس

_Appearance > Cursors_ را باز کنید تا مجموعه‌ها را با رنگ‌های فعلی‌تان پیش‌نمایش ببینید. **Kite**، گزینه پیش‌فرض، یک اشاره‌گر تاشده و یک حلقه چرخان دارد. **Arcade** لبه‌های پلکانی و یک ساعت شنی پیکسلی را با آیکون‌های Arcade جفت می‌کند. هر دو هنگام تغییر تم، از رنگ‌های شما پیروی می‌کنند. برای بازگشت به نشانگر استاندارد، **Adwaita** را انتخاب کنید.

تم‌های نشانگری که خودتان نصب می‌کنید، از یک 패키ج یا در `~/.local/share/icons`، در همان انتخاب‌گر با پیش‌نمایش خودشان ظاهر می‌شوند. آن‌ها رنگ‌های خودشان را حفظ می‌کنند.

همچنین می‌توانید `omarchy cursors list`، `omarchy cursors current` و `omarchy cursors set Kite` را اجرا کنید. یک مجموعه را از یک مخزن Git در بخش _Install > Style > Cursors_ یا با `omarchy cursors install <git-url>` نصب کنید. برای حذف یکی، از _Remove > Cursors_ یا `omarchy cursors remove <name>` استفاده کنید. حذف مجموعه فعال، Kite را برمی‌گرداند.

اشاره‌گر دسکتاپ بلافاصله تغییر می‌کند. اگر پنجره‌ای هنوز اشاره‌گر قبلی را نشان می‌دهد، برنامه را ببندید و از لانچر دوباره باز کنید. برنامه‌های Qt، Electron، XWayland و Flatpak می‌توانند نشانگری را که هنگام راه‌اندازی بارگذاری کرده‌اند حفظ کنند. ترمینالی که از قبل باز داشته‌اید می‌تواند انتخاب قبلی را به فرزندانش منتقل کند.

### آیکون‌های برنامه

آیکون‌ها در لانچر برنامه و داک با رنگ‌های تم شما کشیده می‌شوند، پس همراه با آن تغییر می‌کنند. آن‌ها از یک مجموعه آیکون می‌آیند که جدا از تم، در بخش _Appearance > Icons_، از پیش‌نمایش هر مجموعه، به همان روشی که یک تم را انتخاب می‌کنید، انتخابش می‌کنید:

- _Papercraft_ پیش‌فرض است: هر چیزی که نصب‌شده می‌آید، با یک سبک کشیده شده است. برنامه‌هایی که با لوگويشان شناخته می‌شوند، مثل Chrome، HEY یا YouTube، شکلش را حفظ می‌کنند و رنگ‌های تم را به خود می‌گیرند.
- _Arcade_ همان برنامه‌ها را به‌صورت هنر پیکسلی 8-bit می‌کشد، همان‌طور که یک کنسول بازی قدیمی می‌کشید.
- _Original_ هر برنامه را با آیکونی که سازنده‌اش به آن داده است نشان می‌دهد.

#### نصب و ساخت مجموعه‌های آیکون

می‌توانید یک مجموعه آیکون را که شخص دیگری ساخته است با _Install > Style > Icons_ (یا `omarchy icons install <git url>`) نصب کنید و دوباره در بخش _Remove > Icons_ حذفش کنید. _Update > Extra Icons_ آخرین نسخه مجموعه‌هایی را که نصب کرده‌اید می‌آورد.

برای ساخت مجموعه خودتان، آیکون‌هایتان را در `~/.config/omarchy/icons/<name>/` بگذارید، یک فایل برای هر برنامه، با نامی برگرفته از خط `Icon=` در فایل `.desktop` برنامه (مدخل لانچر آن):

- فایلی که به `.svg` ختم می‌شود همان‌طور که هست نشان داده می‌شود.
- فایلی که به `.svg.tpl` ختم می‌شود با رنگ‌های تم کشیده می‌شود: هر جا که یک رنگ قرار می‌گیرد `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` بنویسید.
- یک `preview.png` اضافه کنید تا مجموعه‌تان در انتخاب‌گر نشان داده شود. بدون آن، Omarchy از روی آیکون‌هایتان یک پیش‌نمایش می‌کشد.

مجموعه پیش‌فرض در `/usr/share/omarchy/icons/papercraft/` جای خوبی برای شروع است. برای تغییر یک آیکون از مجموعه پیش‌فرض، نسخه خودتان را در `~/.config/omarchy/icons/papercraft/` بگذارید.

### بوت و ورود

صفحه‌ای که هنگام روشن شدن کامپیوتر رمز عبور درایوتان را می‌خواهد و صفحه ورود نیز از تم پیروی می‌کنند. هر بار که تم‌ها را عوض می‌کنید، آن‌ها پس‌زمینه، متن، رنگ تأکیدی و رنگ‌های قرمز آن را می‌گیرند، پس هیچ طرح جداگانه‌ای برای باز کردن قفل وجود ندارد که انتخاب کنید. در مک‌های Apple Silicon، صفحه رمز عبور درایو هر تمی که باشد ظاهر پیش‌فرض Omarchy را حفظ می‌کند.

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
