# Mga Tema

Itinatakda ng isang tema ang mga kulay at background ng buong sistema nang sabay-sabay. May dalawampu't tatlong magagandang tema ang Omarchy. Maaari kang pumili sa pagitan ng mga ito sa pamamagitan ng _Hitsura > Tema > Pumili_ sa menu ng Omarchy (`Super + Space`) o dumiretso sa tagapili ng tema gamit ang `Super + Ctrl + T`.

Inii-istilo ng bawat tema ang desktop, terminal, Neovim, Activity Monitor (btop), ang browser mo (Chrome, Chromium, Edge o Brave), at ang buong shell ng Omarchy: top bar, menu, mga notification, mga popup ng volume at brightness, at ang lock screen. Para sa Obsidian, kailangan mong manu-manong piliin ang tema ng Omarchy sa pamamagitan ng _Hitsura > Mga Tema_ sa loob ng app.

May isang set ng mga background image ang mga tema na maaari mong pagpilian gamit ang `Super + Ctrl + W`. Tingnan ang [mga background](40-backgrounds.md) para sa pagdaragdag ng sarili mo.

Makakahanap ka pa ng mas maraming tema sa [pahina ng mga karagdagang tema](https://omarchy.org/themes/) o maaari ka pang [gumawa ng sarili mong tema](43-making-your-own-theme.md).

### Mga cursor ng mouse

Buksan ang _Hitsura > Mga Cursor > Pumili_ para i-preview ang mga set sa kasalukuyan mong mga kulay. Ang **Kite**, ang default, ay may nakatiklop na pointer at umiikot na ring. Ipinapares ng **Arcade** ang mga hakbang-hakbang na gilid at pixel na hourglass sa mga icon ng Arcade. Ang **Monolith** ang matino: isang wedge na walang buntot, tuwid na mga gilid at matitigas na sulok sa kabuuan, at isang ring ng mga bloke para sa paghihintay. Sumusunod ang tatlo sa mga kulay mo kapag nagpalit ka ng tema. Piliin ang **Adwaita** para bumalik sa karaniwang cursor.

Lumalabas sa parehong picker, kasama ang sarili nilang preview, ang mga tema ng cursor na ikaw mismo ang nag-install, mula sa isang package o sa `~/.local/share/icons`. Pinapanatili nila ang sarili nilang mga kulay.

Maaari mo ring patakbuhin ang `omarchy cursors list`, `omarchy cursors current` at `omarchy cursors set Kite`. Mag-install ng set mula sa isang Git repository sa ilalim ng _Hitsura > Mga Cursor > Mag-install_ o gamit ang `omarchy cursors install <git-url>`. Para mag-alis ng isa, gamitin ang _Hitsura > Mga Cursor > Mag-alis_ o `omarchy cursors remove <name>`. Ibabalik ng pag-alis sa aktibong set ang Kite.

Agad na nagbabago ang pointer sa desktop. Kung ipinapakita pa rin ng isang window ang nakaraang pointer, isara at buksang muli ang app mula sa launcher. Maaaring panatilihin ng mga Qt, Electron, XWayland at Flatpak app ang cursor na ni-load nila noong startup. Maaaring ipasa ng terminal na nakabukas mo na ang nakaraang pinili sa mga child nito.

### Mga icon ng app

Iginuguhit sa mga kulay ng tema mo ang mga icon sa app launcher at dock, kaya nagbabago ang mga ito kasama nito. Nagmumula ang mga ito sa isang icon set, na pipiliin mo nang hiwalay sa tema sa ilalim ng _Hitsura > Mga Icon > Pumili_, mula sa mga preview ng bawat set, sa parehong paraan ng pagpili mo ng tema:

- Ang _Papercraft_ ang default: lahat ng kasamang naka-install, iginuhit sa iisang estilo. Pinapanatili ng mga app na kilala sa logo nila, tulad ng Chrome, HEY, o YouTube, ang hugis nito at kinukuha ang mga kulay ng tema.
- Iginuguhit ng _Arcade_ ang parehong mga app bilang 8-bit pixel art, tulad ng gagawin ng isang lumang game console.
- Ipinapakita ng _Original_ ang bawat app gamit ang icon na ibinigay ng gumawa nito.

#### Pag-install at paggawa ng mga icon set

Maaari kang mag-install ng icon set na ginawa ng iba gamit ang _Hitsura > Mga Icon > Mag-install_ (o `omarchy icons install <git url>`), at alisin itong muli sa ilalim ng _Hitsura > Mga Icon > Mag-alis_. Kinukuha ng _Hitsura > Mga Icon > Mag-update_ ang pinakabagong bersyon ng mga set na na-install mo.

Para gumawa ng sarili mo, ilagay ang mga icon mo sa `~/.config/omarchy/icons/<name>/`, isang file bawat app, na pinangalanan ayon sa linyang `Icon=` ng `.desktop` file ng app (ang launcher entry nito):

- Ipinapakita nang ganoon mismo ang isang file na nagtatapos sa `.svg`.
- Iginuguhit sa mga kulay ng tema ang isang file na nagtatapos sa `.svg.tpl`: isulat ang `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` kung saan ilalagay ang isang kulay.
- Magdagdag ng `preview.png` para ipakita ang set mo sa picker. Kung wala nito, gagawa ang Omarchy ng preview mula sa mga icon mo.

Magandang simulan ang default na set sa `/usr/share/omarchy/icons/papercraft/`. Para baguhin ang isang icon ng default na set, ilagay ang bersyon mo sa `~/.config/omarchy/icons/papercraft/`.

### Boot at pag-login

Sumusunod din sa tema ang screen na humihingi ng password ng drive mo kapag nagsisimula ang computer, at ang login screen. Tuwing nagpapalit ka ng tema, kinukuha nila ang background, text, accent, at pulang mga kulay nito, kaya wala nang hiwalay na disenyo ng unlock na pipiliin. Sa mga Apple Silicon Mac, pinapanatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang tema.

### Ang mga tema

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
