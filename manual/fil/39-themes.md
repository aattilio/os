# Mga Tema

Itinatakda ng isang tema ang mga kulay at background ng buong sistema nang sabay-sabay. May kasamang dalawampu't tatlong magagandang tema ang Omarchy. Puwede kang mamili sa mga ito sa pamamagitan ng _Appearance > Theme > Choose_ sa menu ng Omarchy (`Super + Space`) o dumiretso sa tagapili ng tema gamit ang `Super + Ctrl + T`.

Iniistiluhan ng bawat tema ang desktop, terminal, Neovim, Activity Monitor (btop), ang browser mo (Chrome, Chromium, Edge o Brave), at ang buong shell ng Omarchy: ang top bar, menu, mga notification, mga popup ng volume at brightness, at ang lock screen. Para sa Obsidian, kailangan mong manu-manong piliin ang tema ng Omarchy sa pamamagitan ng _Appearance > Themes_ sa loob ng app.

May set ng mga background image ang mga tema na puwede mong pagpilian gamit ang `Super + Ctrl + W`. Tingnan ang [mga background](40-backgrounds.md) para sa pagdaragdag ng sarili mo.

Makakahanap ka pa ng mas maraming tema sa [pahina ng mga karagdagang tema](https://omarchy.org/themes/) o puwede ka pang [gumawa ng sarili mong tema](43-making-your-own-theme.md).

### Mga cursor ng mouse

Buksan ang _Appearance > Cursors > Choose_ para i-preview ang mga set sa kasalukuyan mong mga kulay. Ang **Kite**, ang default, ay may nakatiklop na pointer at umiikot na singsing. Pinagsasama ng **Arcade** ang mga pasu-sunod na gilid at isang pixel na hourglass sa mga icon ng Arcade. Ang **Monolith** ang matino: isang wedge na walang buntot, mga tuwid na gilid at matitigas na sulok sa kabuuan, at isang singsing ng mga bloke para sa paghihintay. Sumusunod ang lahat ng tatlo sa mga kulay mo kapag nagpalit ka ng tema. Piliin ang **Adwaita** para bumalik sa karaniwang cursor.

Ang mga tema ng cursor na ikaw mismo ang nag-install, mula sa isang package o sa `~/.local/share/icons`, ay lumalabas sa iisang tagapili na may sarili nilang preview. Pinapanatili nila ang sarili nilang mga kulay.

Puwede mo ring patakbuhin ang `omarchy cursors list`, `omarchy cursors current` at `omarchy cursors set Kite`. Mag-install ng isang set mula sa isang Git repository sa ilalim ng _Appearance > Cursors > Install_ o gamit ang `omarchy cursors install <git-url>`. Para mag-alis ng isa, gamitin ang _Appearance > Cursors > Remove_ o `omarchy cursors remove <name>`. Ibabalik ang Kite kapag inalis mo ang aktibong set.

Agad nagbabago ang pointer ng desktop. Kung ipinapakita pa rin ng isang window ang dating pointer, isara at buksang muli ang app mula sa launcher. Puwedeng panatilihin ng mga app na Qt, Electron, XWayland at Flatpak ang cursor na na-load nila noong nagsimula sila. Puwedeng ipasa ng isang terminal na nakabukas mo na ang dating pinili sa mga child process nito.

### Mga icon ng app

Iginuguhit ang mga icon sa launcher ng app at dock sa mga kulay ng tema mo, kaya nagbabago sila kasabay nito. Nagmumula sila sa isang set ng icon, na hiwalay mong pinipili mula sa tema sa ilalim ng _Appearance > Icons > Choose_, mula sa mga preview ng bawat set, sa parehong paraan ng pagpili mo ng tema:

- Ang _Papercraft_ ang default: lahat ng naka-install, iginuhit sa iisang estilo. Ang mga app na nakikilala sa logo nila, tulad ng Chrome, HEY, o YouTube, ay pinapanatili ang hugis nito at tinatanggap ang mga kulay ng tema.
- Iginuguhit ng _Arcade_ ang parehong mga app bilang 8-bit pixel art, tulad ng gagawin ng isang lumang game console.
- Ipinapakita ng _Original_ ang bawat app gamit ang icon na ibinigay ng gumawa nito.

#### Pag-install at paggawa ng mga set ng icon

Puwede kang mag-install ng set ng icon na ginawa ng iba gamit ang _Appearance > Icons > Install_ (o `omarchy icons install <git url>`), at alisin itong muli sa ilalim ng _Appearance > Icons > Remove_. Kinukuha ng _Appearance > Icons > Update_ ang pinakabagong bersyon ng mga set na na-install mo.

Para gumawa ng sarili mo, ilagay ang mga icon mo sa `~/.config/omarchy/icons/<name>/`, isang file bawat app, na pinangalanan ayon sa linyang `Icon=` ng `.desktop` file ng app (ang launcher entry nito):

- Ipinapakita ang isang file na nagtatapos sa `.svg` kung ano ito.
- Iginuguhit ang isang file na nagtatapos sa `.svg.tpl` sa mga kulay ng tema: isulat ang `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` kung saan ilalagay ang isang kulay.
- Magdagdag ng `preview.png` para ipakita ang set mo sa tagapili. Kung wala nito, gagawa ang Omarchy ng preview mula sa mga icon mo.

Magandang simulang lugar ang default na set sa `/usr/share/omarchy/icons/papercraft/`. Para baguhin ang isang icon lang ng default na set, ilagay ang bersyon mo sa `~/.config/omarchy/icons/papercraft/`.

### Pag-boot at pag-login

Sumusunod din sa tema ang screen na humihingi ng password ng drive mo kapag nagsimula ang computer, at ang login screen. Tuwing magpapalit ka ng tema, nakukuha nila ang background, text, accent, at pulang mga kulay nito, at ang sarili nitong larawan bilang kapalit ng logo ng Omarchy kung mayroon ito, kaya walang hiwalay na disenyo ng pag-unlock na kailangan mong piliin. Puwede ring magkaroon ang isang tema ng larawan para sa shutdown screen. Sa mga Apple Silicon Mac, pinapanatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang tema.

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
