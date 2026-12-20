# ธีม

ธีมชุดหนึ่งกำหนดสีและพื้นหลังของทั้งระบบในคราวเดียว Omarchy มาพร้อมธีมที่สวยงามถึงยี่สิบสามธีม คุณสามารถเลือกสลับระหว่างธีมเหล่านี้ได้ผ่าน _ลักษณะที่ปรากฏ > ธีม_ ในเมนู Omarchy (`Super + Space`) หรือกระโดดตรงไปยังตัวเลือกธีมได้เลยโดยใช้ `Super + Ctrl + T`

แต่ละธีมจะจัดแต่งสไตล์ให้กับเดสก์ท็อป เทอร์มินัล Neovim, Activity Monitor (btop) เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และ Omarchy shell ทั้งหมด ได้แก่ แถบด้านบน เมนู การแจ้งเตือน ป๊อปอัประดับเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตนเองผ่าน _ลักษณะที่ปรากฏ > ธีม_ ภายในแอป

ธีมต่าง ๆ มีชุดภาพพื้นหลังที่คุณสามารถเลือกสลับระหว่างกันได้โดยใช้ `Super + Ctrl + W` ดู [พื้นหลัง](40-backgrounds.md) สำหรับการเพิ่มภาพของคุณเอง

คุณสามารถค้นหาธีมเพิ่มเติมได้อีกที่ [หน้าธีมพิเศษ](https://omarchy.org/themes/) หรือแม้แต่ [สร้างธีมของคุณเอง](43-making-your-own-theme.md)

### ไอคอนแอป

ไอคอนในตัวเปิดแอปและด็อกจะถูกวาดด้วยสีของธีมของคุณ จึงเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านี้มาจากชุดไอคอน ซึ่งคุณเลือกแยกต่างหากจากธีมภายใต้ _ลักษณะที่ปรากฏ > ไอคอน_ จากภาพตัวอย่างของแต่ละชุด ในแบบเดียวกับที่คุณเลือกธีมนั่นแหละ:

- _Papercraft_ เป็นค่าเริ่มต้น: ทุกอย่างที่ติดตั้งมาจะถูกวาดในสไตล์เดียวกัน แอปที่เป็นที่รู้จักจากโลโก้ของมัน อย่าง Chrome, HEY หรือ YouTube จะคงรูปทรงเดิมไว้และรับสีของธีมไปใช้
- _Arcade_ วาดแอปเดียวกันเหล่านั้นเป็นศิลปะพิกเซลแบบ 8-bit เหมือนที่เครื่องเกมคอนโซลยุคเก่าจะทำ
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างของมันให้มา

#### การติดตั้งและการสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นสร้างไว้ได้ด้วย _ติดตั้ง > สไตล์ > ไอคอน_ (หรือ `omarchy icons install <git url>`) และลบออกอีกครั้งภายใต้ _ลบออก > ไอคอน_ ส่วน _อัปเดต > ไอคอนพิเศษ_ จะดึงเวอร์ชันล่าสุดของชุดที่คุณติดตั้งไว้มาให้

หากต้องการสร้างชุดของคุณเอง ให้ใส่ไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` หนึ่งไฟล์ต่อหนึ่งแอป โดยตั้งชื่อตามบรรทัด `Icon=` ในไฟล์ `.desktop` ของแอปนั้น (รายการตัวเปิดใช้งานของมัน):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่เลย
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะถูกวาดด้วยสีของธีม: เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ตรงตำแหน่งที่สีควรอยู่
- เพิ่ม `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดภาพตัวอย่างจากไอคอนของคุณให้เอง

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี หากต้องการเปลี่ยนไอคอนเพียงตัวเดียวของชุดเริ่มต้น ให้ใสเวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ขอรหัสผ่านไดรฟ์ของคุณตอนเครื่องเริ่มทำงาน และหน้าจอเข้าสู่ระบบ ก็ทำตามธีมเช่นกัน ทุกครั้งที่คุณสลับธีม หน้าจอเหล่านั้นจะรับพื้นหลัง ข้อความ สีเน้น และสีแดงของธีมนั้นไปใช้ ดังนั้นจึงไม่มีดีไซน์การปลดล็อกแยกต่างหากให้ต้องเลือก บน Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะคงรูปลักษณ์เริ่มต้นของ Omarchy ไว้ ไม่ว่าจะใช้ธีมใดก็ตาม

### ธีมต่าง ๆ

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
