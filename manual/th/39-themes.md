# ธีม

ธีมจะกำหนดสีและพื้นหลังของทั้งระบบในคราวเดียว Omarchy มาพร้อมกับธีมสวยงามยี่สิบสามธีม คุณสามารถเลือกระหว่างธีมเหล่านี้ได้ผ่าน _ลักษณะที่ปรากฏ > ธีม_ ในเมนู Omarchy (`Super + Space`) หรือกระโดดตรงไปยังตัวเลือกธีมได้โดยใช้ `Super + Ctrl + T`

แต่ละธีมจะกำหนดสไตล์ให้กับเดสก์ท็อป เทอร์มินัล Neovim Activity Monitor (btop) เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และเชลล์ทั้งหมดของ Omarchy ได้แก่ แถบด้านบน เมนู การแจ้งเตือน ป๊อปอัปเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตัวเองผ่าน _ลักษณะที่ปรากฏ > ธีม_ ภายในแอป

ธีมมีชุดภาพพื้นหลังที่คุณสามารถเลือกเปลี่ยนได้โดยใช้ `Super + Ctrl + W` ดู [พื้นหลัง](40-backgrounds.md) สำหรับการเพิ่มภาพของคุณเอง

คุณสามารถค้นหาธีมเพิ่มเติมได้ที่ [หน้าเว็บธีมเพิ่มเติม](https://omarchy.org/themes/) หรือแม้แต่ [สร้างธีมของคุณเอง](43-making-your-own-theme.md)

### ไอคอนแอป

ไอคอนในตัวเรียกใช้แอปและแถบ Dock จะถูกวาดด้วยสีของธีมของคุณ จึงเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านี้มาจากชุดไอคอน ซึ่งคุณเลือกแยกจากธีมได้ภายใต้ _ลักษณะที่ปรากฏ > ไอคอน_ จากภาพตัวอย่างของแต่ละชุด ในแบบเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น: ทุกอย่างที่ติดตั้งมาจะถูกวาดในสไตล์เดียวกัน แอปที่เป็นที่รู้จักจากโลโก้ของมัน เช่น Chrome, HEY หรือ YouTube จะคงรูปทรงเดิมไว้และเปลี่ยนเป็นสีของธีม
- _Arcade_ จะวาดแอปเดียวกันออกมาเป็นศิลปะพิกเซล 8 บิต เหมือนอย่างที่เครื่องเกมคอนโซลยุคเก่าทำ
- _Original_ จะแสดงทุกแอปด้วยไอคอนที่ผู้สร้างของมันกำหนดมาให้

#### การติดตั้งและสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นทำขึ้นได้ด้วย _ติดตั้ง > สไตล์ > ไอคอน_ (หรือ `omarchy icons install <git url>`) และนำออกอีกครั้งได้ภายใต้ _นำออก > ไอคอน_ _อัปเดต > ไอคอนเพิ่มเติม_ จะดึงเวอร์ชันล่าสุดของชุดที่คุณติดตั้งไว้

หากต้องการสร้างของคุณเอง ให้วางไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` หนึ่งไฟล์ต่อหนึ่งแอป โดยตั้งชื่อตามบรรทัด `Icon=` ของไฟล์ `.desktop` ของแอปนั้น (รายการในตัวเรียกใช้งานของมัน):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะถูกวาดด้วยสีของธีม: เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ตรงตำแหน่งที่ต้องการให้เป็นสี
- เพิ่ม `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดภาพตัวอย่างจากไอคอนของคุณให้

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี ในการเปลี่ยนไอคอนเพียงหนึ่งไอคอนของชุดเริ่มต้น ให้วางเวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ถามรหัสผ่านไดรฟ์ของคุณเมื่อเครื่องเริ่มทำงาน และหน้าจอเข้าสู่ระบบ ก็เป็นไปตามธีมเช่นกัน ทุกครั้งที่คุณสลับธีม หน้าจอเหล่านั้นจะใช้พื้นหลัง ข้อความ สีเน้น และสีแดงของธีมนั้น จึงไม่มีดีไซน์การปลดล็อกแยกต่างหากให้ต้องเลือก บนเครื่อง Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะยังคงรูปลักษณ์เริ่มต้นของ Omarchy ไม่ว่าจะใช้ธีมใดก็ตาม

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
