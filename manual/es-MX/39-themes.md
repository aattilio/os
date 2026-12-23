# Temas

Un tema define los colores y el fondo de todo el sistema de una sola vez. Omarchy incluye veintitrés temas hermosos. Puedes elegir entre ellos desde _Appearance > Theme_ en el menú de Omarchy (`Super + Space`) o ir directo al selector de temas con `Super + Ctrl + T`.

Cada tema le da estilo al escritorio, la terminal, Neovim, el Monitor de actividad (btop), tu navegador (Chrome, Chromium, Edge o Brave) y todo el shell de Omarchy: la barra superior, el menú, las notificaciones, las ventanas emergentes de volumen y brillo y la pantalla de bloqueo. En Obsidian, debes seleccionar manualmente el tema de Omarchy desde _Appearance > Themes_ dentro de la app.

Los temas incluyen un conjunto de imágenes de fondo entre las que puedes elegir con `Super + Ctrl + W`. Consulta [fondos](40-backgrounds.md) para agregar las tuyas.

Puedes encontrar aún más temas en [la página de temas extra](https://omarchy.org/themes/) o incluso [crear tu propio tema](43-making-your-own-theme.md).

### Íconos de las apps

Los íconos del lanzador de apps y del dock se dibujan con los colores de tu tema, así que cambian junto con él. Vienen de un conjunto de íconos, que eliges por separado del tema en _Appearance > Icons_, desde las vistas previas de cada conjunto, igual que eliges un tema:

- _Papercraft_ es el predeterminado: todo lo que viene instalado, dibujado en un solo estilo. Las apps conocidas por su logotipo, como Chrome, HEY o YouTube, conservan su forma y adoptan los colores del tema.
- _Arcade_ dibuja las mismas apps como pixel art de 8 bits, como lo haría una consola de videojuegos vieja.
- _Original_ muestra cada app con el ícono que le dio su creador.

#### Instalar y crear conjuntos de íconos

Puedes instalar un conjunto de íconos que alguien más haya creado con _Install > Style > Icons_ (o `omarchy icons install <git url>`), y eliminarlo de nuevo en _Remove > Icons_. _Update > Extra Icons_ descarga la versión más reciente de los conjuntos que tengas instalados.

Para crear el tuyo, coloca tus íconos en `~/.config/omarchy/icons/<name>/`, un archivo por app, con el nombre que aparece en la línea `Icon=` del archivo `.desktop` de la app (su entrada en el lanzador):

- Un archivo que termina en `.svg` se muestra tal cual.
- Un archivo que termina en `.svg.tpl` se dibuja con los colores del tema: escribe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` donde vaya un color.
- Agrega un `preview.png` para mostrar tu conjunto en el selector. Si no tienes uno, Omarchy dibuja una vista previa a partir de tus íconos.

El conjunto predeterminado en `/usr/share/omarchy/icons/papercraft/` es un buen punto de partida. Para cambiar un solo ícono del conjunto predeterminado, coloca tu versión en `~/.config/omarchy/icons/papercraft/`.

### Arranque e inicio de sesión

La pantalla que te pide la contraseña de tu unidad cuando la computadora arranca, y la pantalla de inicio de sesión, también siguen el tema. Cada vez que cambias de tema, adoptan su fondo y sus colores de texto, acento y rojo, así que no hay un diseño de desbloqueo aparte que elegir. En las Mac con Apple Silicon, la pantalla de contraseña de la unidad conserva el aspecto predeterminado de Omarchy sin importar el tema.

### Los temas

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
