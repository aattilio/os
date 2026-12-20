# Mga Tema

Itinatakda ng isang tema ang mga kulay at background ng buong sistema nang sabay-sabay. May dalawampu't tatlong magagandang temang kasama ang Omarchy. Maaari kang pumili sa pagitan ng mga ito sa pamamagitan ng _Hitsura > Tema_ sa menu ng Omarchy (`Super + Space`) o dumiretso sa tagapili ng tema gamit ang `Super + Ctrl + T`.

Iniistilo ng bawat tema ang desktop, terminal, Neovim, Activity Monitor (btop), ang browser mo (Chrome, Chromium, Edge o Brave), at ang buong shell ng Omarchy: top bar, menu, mga notification, mga popup ng volume at liwanag, at ang lock screen. Para sa Obsidian, manu-mano mong kailangang piliin ang tema ng Omarchy sa pamamagitan ng _Hitsura > Mga Tema_ sa loob ng app.

May hanay ng mga background image ang mga tema na maaari mong pagpilian gamit ang `Super + Ctrl + W`. Tingnan ang [mga background](40-backgrounds.md) para sa pagdaragdag ng sarili mo.

Makakahanap ka pa ng mas maraming tema sa [pahina ng mga karagdagang tema](https://omarchy.org/themes/) o maaari ka pang [gumawa ng sarili mong tema](43-making-your-own-theme.md).

### Mga icon ng app

Iginuguhit ang mga icon sa app launcher at dock sa mga kulay ng tema mo, kaya nagbabago rin ang mga ito kasabay nito. Nagmumula ang mga ito sa isang hanay ng mga icon, na hiwalay mong pinipili mula sa tema sa ilalim ng _Hitsura > Mga Icon_, mula sa mga preview ng bawat hanay, sa parehong paraan ng pagpili mo ng tema:

- _Papercraft_ ang default: lahat ng kasamang naka-install, iginuhit sa iisang estilo. Pinapanatili ng mga app na kilala sa logo nila, tulad ng Chrome, HEY, o YouTube, ang hugis ng mga ito at ginagamit ang mga kulay ng tema.
- Iginuguhit ng _Arcade_ ang parehong mga app bilang 8-bit pixel art, tulad ng gagawin ng isang lumang game console.
- Ipinapakita ng _Original_ ang bawat app gamit ang icon na ibinigay dito ng gumawa nito.

#### Pag-install at paggawa ng mga hanay ng icon

Maaari kang mag-install ng hanay ng icon na ginawa ng iba gamit ang _Install > Style > Icons_ (o `omarchy icons install <git url>`), at alisin itong muli sa ilalim ng _Remove > Icons_. Kinukuha ng _Update > Extra Icons_ ang pinakabagong bersyon ng mga hanay na na-install mo.

Para gumawa ng sarili mo, ilagay ang mga icon mo sa `~/.config/omarchy/icons/<name>/`, isang file bawat app, na pinangalanan ayon sa linyang `Icon=` ng `.desktop` file ng app (ang launcher entry nito):

- Ipinapakita nang ganoon na lang ang isang file na nagtatapos sa `.svg`.
- Iginuguhit sa mga kulay ng tema ang isang file na nagtatapos sa `.svg.tpl`: isulat ang `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` kung saan ilalagay ang isang kulay.
- Magdagdag ng `preview.png` para ipakita ang hanay mo sa tagapili. Kung wala nito, gagawa ang Omarchy ng preview mula sa mga icon mo.

Magandang panimula ang default na hanay sa `/usr/share/omarchy/icons/papercraft/`. Para baguhin ang iisang icon ng default na hanay, ilagay ang bersyon mo sa `~/.config/omarchy/icons/papercraft/`.

### Pag-boot at pag-login

Sumusunod din sa tema ang screen na humihingi ng password ng drive mo kapag nagsisimula ang computer, at ang login screen. Sa tuwing nagpapalit ka ng tema, nakukuha ng mga ito ang background, teksto, accent, at pulang mga kulay nito, kaya wala nang hiwalay na disenyo ng pag-unlock na kailangang piliin. Sa mga Apple Silicon Mac, pinapanatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang tema.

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
