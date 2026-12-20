# Temes

Un tema defineix els colors i el fons de tot el sistema d'una sola vegada. Omarchy inclou vint-i-tres temes preciosos. Pots triar entre ells mitjançant _Aparença > Tema_ al menú d'Omarchy (`Super + Space`) o anar directament al selector de temes amb `Super + Ctrl + T`.

Cada tema aplica el seu estil a l'escriptori, el terminal, Neovim, l'Activity Monitor (btop), el teu navegador (Chrome, Chromium, Edge o Brave) i a tota la interfície d'Omarchy: la barra superior, el menú, les notificacions, les finestres emergents de volum i brillantor i la pantalla de bloqueig. Per a Obsidian, has de seleccionar manualment el tema d'Omarchy mitjançant _Aparença > Temes_ dins de l'aplicació.

Els temes tenen un conjunt d'imatges de fons entre les quals pots triar amb `Super + Ctrl + W`. Consulta [fons](40-backgrounds.md) per afegir-hi els teus.

Pots trobar encara més temes a [la pàgina de temes addicionals](https://omarchy.org/themes/) o fins i tot [crear el teu propi tema](43-making-your-own-theme.md).

### Icones d'aplicacions

Les icones del llançador d'aplicacions i del dock es dibuixen amb els colors del teu tema, de manera que canvien juntament amb ell. Procedeixen d'un conjunt d'icones, que tries per separat del tema a _Aparença > Icones_, a partir de les previsualitzacions de cada conjunt, de la mateixa manera que tries un tema:

- _Papercraft_ és el predeterminat: tot el que ve instal·lat, dibuixat amb un sol estil. Les aplicacions conegudes pel seu logotip, com Chrome, HEY o YouTube, en conserven la forma i adopten els colors del tema.
- _Arcade_ dibuixa les mateixes aplicacions com a píxel art de 8 bits, com ho faria una consola de jocs antiga.
- _Original_ mostra cada aplicació amb la icona que li va donar el seu creador.

#### Instal·lació i creació de conjunts d'icones

Pots instal·lar un conjunt d'icones que hagi fet algú altre amb _Instal·la > Estil > Icones_ (o `omarchy icons install <git url>`), i tornar-lo a eliminar a _Elimina > Icones_. _Actualitza > Icones addicionals_ obté l'última versió dels conjunts que tens instal·lats.

Per crear el teu propi conjunt, posa les teves icones a `~/.config/omarchy/icons/<name>/`, un fitxer per aplicació, amb el nom segons la línia `Icon=` del fitxer `.desktop` de l'aplicació (la seva entrada del llançador):

- Un fitxer que acaba en `.svg` es mostra tal com és.
- Un fitxer que acaba en `.svg.tpl` es dibuixa amb els colors del tema: escriu `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` on va un color.
- Afegeix-hi un `preview.png` per mostrar el teu conjunt al selector. Sense aquest fitxer, Omarchy dibuixa una previsualització a partir de les teves icones.

El conjunt predeterminat de `/usr/share/omarchy/icons/papercraft/` és un bon punt de partida. Per canviar una sola icona del conjunt predeterminat, posa la teva versió a `~/.config/omarchy/icons/papercraft/`.

### Arrencada i inici de sessió

La pantalla que et demana la contrasenya de la unitat quan l'ordinador s'inicia, i la pantalla d'inici de sessió, també segueixen el tema. Cada vegada que canvies de tema, adopten els seus colors de fons, text, accent i vermell, de manera que no hi ha cap disseny de desbloqueig a part per triar. Als Mac amb Apple Silicon, la pantalla de contrasenya de la unitat manté l'aspecte predeterminat d'Omarchy sigui quin sigui el tema.

### Els temes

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
