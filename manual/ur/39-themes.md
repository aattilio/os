# تھیمز

ایک تھیم پورے سسٹم کے رنگ اور پس منظر ایک ساتھ سیٹ کر دیتی ہے۔ Omarchy تئیس خوبصورت تھیمز کے ساتھ آتا ہے۔ آپ Omarchy مینو (`Super + Space`) میں _Appearance > Theme_ کے ذریعے ان میں سے انتخاب کر سکتے ہیں یا `Super + Ctrl + T` استعمال کر کے براہ راست تھیم سلیکٹر پر جا سکتے ہیں۔

ہر تھیم ڈیسک ٹاپ، ٹرمینل، Neovim، Activity Monitor (btop)، آپ کے براؤزر (Chrome، Chromium، Edge یا Brave)، اور پوری Omarchy شیل کو اسٹائل کرتی ہے: ٹاپ بار، مینو، اطلاعات، والیوم اور چمک کے پاپ اپس، اور لاک اسکرین۔ Obsidian کے لیے، آپ کو ایپ کے اندر _Appearance > Themes_ کے ذریعے دستی طور پر Omarchy تھیم منتخب کرنی ہوگی۔

تھیمز کے پاس پس منظر کی تصاویر کا ایک سیٹ ہوتا ہے جن میں سے آپ `Super + Ctrl + W` استعمال کر کے انتخاب کر سکتے ہیں۔ اپنی تصاویر شامل کرنے کے لیے [پس منظر](40-backgrounds.md) دیکھیں۔

آپ [اضافی تھیمز کے صفحے](https://omarchy.org/themes/) پر مزید تھیمز تلاش کر سکتے ہیں یا حتیٰ کہ [اپنی تھیم خود بنائیں](43-making-your-own-theme.md) بھی بنا سکتے ہیں۔

### ایپ آئیکنز

ایپ لانچر اور ڈاک میں آئیکنز آپ کی تھیم کے رنگوں میں بنے ہوتے ہیں، اس لیے وہ اس کے ساتھ بدل جاتے ہیں۔ وہ ایک آئیکن سیٹ سے آتے ہیں، جسے آپ تھیم سے الگ _Appearance > Icons_ کے تحت منتخب کرتے ہیں، ہر سیٹ کے پیش نظاروں سے، اسی طرح جیسے آپ تھیم منتخب کرتے ہیں:

- _Papercraft_ ڈیفالٹ ہے: جو کچھ بھی انسٹال شدہ آتا ہے، ایک ہی انداز میں بنا ہوا۔ اپنے لوگو سے پہچانی جانے والی ایپس، جیسے Chrome، HEY، یا YouTube، اپنی شکل برقرار رکھتی ہیں اور تھیم کے رنگ اپنا لیتی ہیں۔
- _Arcade_ انہی ایپس کو 8-bit پکسل آرٹ کے طور پر بناتا ہے، جیسے کوئی پرانا گیم کنسول بناتا۔
- _Original_ ہر ایپ کو وہ آئیکن دکھاتا ہے جو اس کے بنانے والے نے اسے دیا تھا۔

#### آئیکن سیٹس انسٹال کرنا اور بنانا

آپ کسی اور کا بنایا ہوا آئیکن سیٹ _Install > Style > Icons_ کے ساتھ انسٹال کر سکتے ہیں (یا `omarchy icons install <git url>`)، اور اسے _Remove > Icons_ کے تحت دوبارہ ہٹا سکتے ہیں۔ _Update > Extra Icons_ آپ کے انسٹال کردہ سیٹس کا تازہ ترین ورژن حاصل کرتا ہے۔

اپنا سیٹ بنانے کے لیے، اپنے آئیکنز `~/.config/omarchy/icons/<name>/` میں رکھیں، ہر ایپ کے لیے ایک فائل، جس کا نام ایپ کی `.desktop` فائل (اس کے لانچر اندراج) کی `Icon=` لائن کے نام پر رکھا گیا ہو:

- `.svg` پر ختم ہونے والی فائل جیسی ہے ویسی ہی دکھائی جاتی ہے۔
- `.svg.tpl` پر ختم ہونے والی فائل تھیم کے رنگوں میں بنائی جاتی ہے: جہاں رنگ آتا ہے وہاں `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` لکھیں۔
- اپنے سیٹ کو پکر میں دکھانے کے لیے ایک `preview.png` شامل کریں۔ اس کے بغیر، Omarchy آپ کے آئیکنز سے ایک پیش نظارہ بناتا ہے۔

`/usr/share/omarchy/icons/papercraft/` میں ڈیفالٹ سیٹ شروع کرنے کے لیے ایک اچھی جگہ ہے۔ ڈیفالٹ سیٹ کا کوئی ایک آئیکن تبدیل کرنے کے لیے، اپنا ورژن `~/.config/omarchy/icons/papercraft/` میں رکھیں۔

### بوٹ اور لاگ ان

وہ اسکرین جو کمپیوٹر شروع ہونے پر آپ سے آپ کی ڈرائیو کا پاس ورڈ مانگتی ہے، اور لاگ ان اسکرین، بھی تھیم کی پیروی کرتی ہیں۔ ہر بار جب آپ تھیمز تبدیل کرتے ہیں، وہ اس کا پس منظر، متن، ایکسنٹ، اور سرخ رنگ اپنا لیتی ہیں، اس لیے منتخب کرنے کے لیے کوئی الگ ان لاک ڈیزائن نہیں ہے۔ Apple Silicon Macs پر، ڈرائیو پاس ورڈ اسکرین تھیم کچھ بھی ہو Omarchy کی ڈیفالٹ شکل برقرار رکھتی ہے۔

### تھیمز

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
