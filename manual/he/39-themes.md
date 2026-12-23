# ערכות נושא

ערכת נושא קובעת את הצבעים והרקע של המערכת כולה בבת אחת. Omarchy מגיעה עם עשרים ושלוש ערכות נושא יפות. אפשר לבחור ביניהן דרך _Appearance > Theme_ בתפריט Omarchy (`Super + Space`) או לעבור ישירות לבורר ערכות הנושא בעזרת `Super + Ctrl + T`.

כל ערכת נושא מעצבת את שולחן העבודה, המסוף, Neovim, Activity Monitor (btop), הדפדפן שלך (Chrome, Chromium, Edge או Brave), ואת כל מעטפת Omarchy: הסרגל העליון, התפריט, ההתראות, החלוניות הקופצות של עוצמת הקול והבהירות, ומסך הנעילה. עבור Obsidian, עליך לבחור ידנית את ערכת הנושא של Omarchy דרך _Appearance > Themes_ בתוך האפליקציה.

לערכות הנושא יש קבוצה של תמונות רקע שאפשר לבחור ביניהן בעזרת `Super + Ctrl + W`. ראה [רקעים](40-backgrounds.md) כדי להוסיף משלך.

אפשר למצוא עוד ערכות נושא ב[דף ערכות הנושא הנוספות](https://omarchy.org/themes/) או אפילו [ליצור ערכת נושא משלך](43-making-your-own-theme.md).

### סמלי האפליקציות

הסמלים במפעיל האפליקציות וב-Dock מצוירים בצבעי ערכת הנושא שלך, כך שהם משתנים יחד איתה. הם מגיעים מערכת סמלים, שאותה בוחרים בנפרד מערכת הנושא תחת _Appearance > Icons_, מתוך תצוגות מקדימות של כל ערכה, באותו אופן שבו בוחרים ערכת נושא:

- _Papercraft_ היא ברירת המחדל: כל מה שמגיע מותקן, מצויר בסגנון אחד. אפליקציות שמוכרות לפי הלוגו שלהן, כמו Chrome, HEY או YouTube, שומרות על הצורה שלהן ומקבלות את צבעי ערכת הנושא.
- _Arcade_ מציירת את אותן האפליקציות כפיקסל ארט של 8-bit, כמו שקונסולת משחקים ישנה הייתה מציירת.
- _Original_ מציגה כל אפליקציה עם הסמל שהיוצר שלה נתן לה.

#### התקנה ויצירה של ערכות סמלים

אפשר להתקין ערכת סמלים שמישהו אחר יצר בעזרת _Install > Style > Icons_ (או `omarchy icons install <git url>`), ולהסיר אותה שוב תחת _Remove > Icons_. האפשרות _Update > Extra Icons_ מביאה את הגרסה העדכנית ביותר של הערכות שהתקנת.

כדי ליצור ערכה משלך, שים את הסמלים שלך בתוך `~/.config/omarchy/icons/<name>/`, קובץ אחד לכל אפליקציה, על שם שורת ה-`Icon=` של קובץ ה-`.desktop` של האפליקציה (ערך המפעיל שלה):

- קובץ שמסתיים ב-`.svg` מוצג כפי שהוא.
- קובץ שמסתיים ב-`.svg.tpl` מצויר בצבעי ערכת הנושא: כתוב `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` או `{{ icon_orange }}` במקום שבו אמור להיות צבע.
- הוסף `preview.png` כדי להציג את הערכה שלך בבורר. בלעדיו, Omarchy מציירת תצוגה מקדימה מהסמלים שלך.

ערכת ברירת המחדל שנמצאת ב-`/usr/share/omarchy/icons/papercraft/` היא מקום טוב להתחיל ממנו. כדי לשנות סמל בודד בערכת ברירת המחדל, שים את הגרסה שלך בתוך `~/.config/omarchy/icons/papercraft/`.

### אתחול והתחברות

המסך שמבקש את סיסמת הכונן שלך כשהמחשב מתחיל, ומסך ההתחברות, עוקבים גם הם אחרי ערכת הנושא. בכל פעם שמחליפים ערכת נושא, הם מקבלים את הרקע, הטקסט, צבע ההדגשה והצבע האדום שלה, כך שאין עיצוב נפרד לפתיחה שצריך לבחור. במחשבי Mac עם Apple Silicon, מסך סיסמת הכונן שומר על המראה המוגדר כברירת מחדל של Omarchy, תהיה ערכת הנושא אשר תהיה.

### ערכות הנושא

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
