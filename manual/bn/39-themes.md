# থিম

একটি থিম পুরো সিস্টেমের রং ও পটভূমি একবারে সেট করে। Omarchy-র সাথে তেইশটি সুন্দর থিম আসে। আপনি Omarchy মেনুতে (`Super + Space`) _Appearance > Theme_ এর মাধ্যমে এগুলোর মধ্যে থেকে বেছে নিতে পারেন অথবা `Super + Ctrl + T` ব্যবহার করে সরাসরি থিম নির্বাচকে চলে যেতে পারেন।

প্রতিটি থিম ডেস্কটপ, টার্মিনাল, Neovim, Activity Monitor (btop), আপনার ব্রাউজার (Chrome, Chromium, Edge অথবা Brave) এবং পুরো Omarchy শেলকে স্টাইল করে: টপ বার, মেনু, বিজ্ঞপ্তি, ভলিউম ও উজ্জ্বলতার পপআপ এবং লক স্ক্রিন। Obsidian-এর জন্য, আপনাকে অ্যাপের ভিতরে _Appearance > Themes_ এর মাধ্যমে নিজে হাতে Omarchy থিমটি বেছে নিতে হবে।

থিমগুলোর সাথে একগুচ্ছ পটভূমির ছবি থাকে, যেগুলোর মধ্যে থেকে আপনি `Super + Ctrl + W` ব্যবহার করে বেছে নিতে পারেন। নিজের ছবি যোগ করার জন্য [পটভূমি](40-backgrounds.md) দেখুন।

আপনি [অতিরিক্ত থিমের পৃষ্ঠায়](https://omarchy.org/themes/) আরও অনেক থিম পেতে পারেন অথবা এমনকি [নিজের থিম তৈরি করতেও পারেন](43-making-your-own-theme.md)।

### অ্যাপ আইকন

অ্যাপ লঞ্চার ও ডকের আইকনগুলো আপনার থিমের রঙে আঁকা হয়, তাই থিমের সাথে সাথে সেগুলোও বদলে যায়। এগুলো আসে একটি আইকন সেট থেকে, যা আপনি থিম থেকে আলাদাভাবে _Appearance > Icons_ এর অধীনে প্রতিটি সেটের প্রিভিউ থেকে বেছে নেন, ঠিক যেভাবে আপনি একটি থিম বেছে নেন:

- _Papercraft_ হলো ডিফল্ট: ইনস্টল হয়ে আসা সবকিছু, একই স্টাইলে আঁকা। Chrome, HEY অথবা YouTube-এর মতো যেসব অ্যাপ তাদের লোগো দিয়ে চেনা যায়, সেগুলো তাদের আকার ধরে রাখে এবং থিমের রং ধারণ করে।
- _Arcade_ একই অ্যাপগুলোকে 8-bit পিক্সেল আর্ট হিসেবে আঁকে, যেমনটা একটি পুরোনো গেম কনসোল করত।
- _Original_ প্রতিটি অ্যাপকে তার নির্মাতার দেওয়া আইকন দিয়েই দেখায়।

#### আইকন সেট ইনস্টল করা ও তৈরি করা

অন্য কারও তৈরি করা একটি আইকন সেট আপনি _Install > Style > Icons_ দিয়ে (অথবা `omarchy icons install <git url>` দিয়ে) ইনস্টল করতে পারেন, এবং _Remove > Icons_ এর অধীনে তা আবার সরিয়েও ফেলতে পারেন। _Update > Extra Icons_ আপনার ইনস্টল করা সেটগুলোর সর্বশেষ সংস্করণ নিয়ে আসে।

নিজের সেট তৈরি করতে, আপনার আইকনগুলো `~/.config/omarchy/icons/<name>/` এ রাখুন, প্রতিটি অ্যাপের জন্য একটি করে ফাইল, যার নামকরণ করা হবে অ্যাপের `.desktop` ফাইলের (এর লঞ্চার এন্ট্রি) `Icon=` লাইন অনুসারে:

- `.svg` দিয়ে শেষ হওয়া একটি ফাইল যেমন আছে তেমনই দেখানো হয়।
- `.svg.tpl` দিয়ে শেষ হওয়া একটি ফাইল থিমের রঙে আঁকা হয়: যেখানে একটি রং যাবে সেখানে `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` অথবা `{{ icon_orange }}` লিখুন।
- আপনার সেটটি পিকারে দেখানোর জন্য একটি `preview.png` যোগ করুন। এটি না থাকলে, Omarchy আপনার আইকনগুলো থেকে একটি প্রিভিউ আঁকে।

`/usr/share/omarchy/icons/papercraft/` এ থাকা ডিফল্ট সেটটি শুরু করার জন্য একটি ভালো জায়গা। ডিফল্ট সেটের একটি মাত্র আইকন বদলাতে, আপনার সংস্করণটি `~/.config/omarchy/icons/papercraft/` এ রাখুন।

### বুট ও লগইন

কম্পিউটার চালু হওয়ার সময় যে স্ক্রিনটি আপনার ড্রাইভের পাসওয়ার্ড চায়, এবং লগইন স্ক্রিন, সেগুলোও থিম অনুসরণ করে। প্রতিবার আপনি থিম বদলালে, সেগুলো তার পটভূমি, টেক্সট, অ্যাকসেন্ট এবং লাল রং গ্রহণ করে, তাই আলাদা করে বেছে নেওয়ার মতো কোনো আনলক ডিজাইন নেই। Apple Silicon Mac-গুলোতে, ড্রাইভ পাসওয়ার্ডের স্ক্রিনটি থিম যাই হোক না কেন Omarchy-র ডিফল্ট চেহারাই ধরে রাখে।

### থিমগুলো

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
