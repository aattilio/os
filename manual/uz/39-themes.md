# Mavzular

Mavzu butun tizimning ranglari va fonini bir vaqtning o‘zida belgilaydi. Omarchy yigirma uchta go‘zal mavzu bilan birga keladi. Ular orasidan Omarchy menyusidagi _Tashqi ko‘rinish > Mavzu_ orqali tanlashingiz (`Super + Space`) yoki `Super + Ctrl + T` yordamida to‘g‘ridan-to‘g‘ri mavzu tanlagichga o‘tishingiz mumkin.

Har bir mavzu ish stolini, terminalni, Neovim, Activity Monitor (btop), brauzeringizni (Chrome, Chromium, Edge yoki Brave) va butun Omarchy qobig‘ini uslublaydi: yuqori panel, menyu, bildirishnomalar, ovoz va yorqinlik qalqib chiquvchi oynalari hamda bloklash ekrani. Obsidian uchun ilova ichidagi _Tashqi ko‘rinish > Mavzular_ orqali Omarchy mavzusini qo‘lda tanlashingiz kerak.

Mavzularda fon rasmlari to‘plami bor, ular orasidan `Super + Ctrl + W` yordamida tanlashingiz mumkin. O‘zingiznikini qo‘shish uchun [fon rasmlari](40-backgrounds.md) ga qarang.

Yanada ko‘proq mavzularni [qo‘shimcha mavzular sahifasi](https://omarchy.org/themes/) da topishingiz yoki hatto [o‘zingizning mavzuingizni yaratishingiz](43-making-your-own-theme.md) mumkin.

### Ilova belgilari

Ilova ishga tushirgichi va dokdagi belgilar mavzuingiz ranglarida chiziladi, shuning uchun ular ham u bilan birga o‘zgaradi. Ular belgilar to‘plamidan olinadi, uni mavzudan alohida, _Tashqi ko‘rinish > Belgilar_ ostida, har bir to‘plamning oldindan ko‘rishlaridan, xuddi mavzu tanlaganingizdek tanlaysiz:

- _Papercraft_ standart hisoblanadi: o‘rnatilgan hamma narsa bitta uslubda chizilgan. Chrome, HEY yoki YouTube kabi logotipi bilan tanilgan ilovalar o‘z shaklini saqlaydi va mavzu ranglarini oladi.
- _Arcade_ o‘sha ilovalarni 8-bit piksel san’ati sifatida, eski o‘yin konsoli chizgandek chizadi.
- _Original_ har bir ilovani uning yaratuvchisi bergan belgi bilan ko‘rsatadi.

#### Belgilar to‘plamlarini o‘rnatish va yaratish

Boshqa birov yaratgan belgilar to‘plamini _O‘rnatish > Uslub > Belgilar_ bilan (yoki `omarchy icons install <git url>`) o‘rnatishingiz va uni _Olib tashlash > Belgilar_ ostida yana olib tashlashingiz mumkin. _Yangilash > Qo‘shimcha belgilar_ siz o‘rnatgan to‘plamlarning eng so‘nggi versiyasini olib keladi.

O‘zingiznikini yaratish uchun belgilaringizni `~/.config/omarchy/icons/<name>/` ichiga joylashtiring, har bir ilova uchun bitta fayldan, ilovaning `.desktop` faylining (uning ishga tushirgich yozuvi) `Icon=` qatori nomi bilan nomlang:

- `.svg` bilan tugaydigan fayl qanday bo‘lsa, shunday ko‘rsatiladi.
- `.svg.tpl` bilan tugaydigan fayl mavzu ranglarida chiziladi: rang ketadigan joyga `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` yoki `{{ icon_orange }}` deb yozing.
- To‘plamingizni tanlagichda ko‘rsatish uchun `preview.png` qo‘shing. Usiz Omarchy belgilaringizdan oldindan ko‘rish chizadi.

`/usr/share/omarchy/icons/papercraft/` dagi standart to‘plam boshlash uchun yaxshi joy. Standart to‘plamning bitta belgisini o‘zgartirish uchun o‘z versiyangizni `~/.config/omarchy/icons/papercraft/` ichiga joylashtiring.

### Yuklanish va tizimga kirish

Kompyuter ishga tushganda disk parolingizni so‘raydigan ekran va tizimga kirish ekrani ham mavzuga ergashadi. Har safar mavzuni almashtirganingizda, ular uning fonini, matnini, urg‘u va qizil ranglarini oladi, shuning uchun alohida qulfdan chiqarish dizaynini tanlash shart emas. Apple Silicon Mac larda disk paroli ekrani mavzu qanday bo‘lishidan qat’i nazar Omarchy ning standart ko‘rinishini saqlaydi.

### Mavzular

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
