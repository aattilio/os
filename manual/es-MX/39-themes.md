# Temas

Un tema define los colores y el fondo de todo el sistema a la vez. Omarchy incluye veintitrés temas hermosos. Puedes elegir entre ellos en _Apariencia > Tema_ en el menú de Omarchy (`Super + Space`) o ir directo al selector de temas con `Super + Ctrl + T`.

Cada tema le da estilo al escritorio, la terminal, Neovim, el Monitor de actividad (btop), tu navegador (Chrome, Chromium, Edge o Brave) y todo el shell de Omarchy: la barra superior, el menú, las notificaciones, las ventanas emergentes de volumen y brillo y la pantalla de bloqueo. En Obsidian, tienes que seleccionar manualmente el tema de Omarchy en _Apariencia > Temas_ dentro de la app.

Los temas tienen un conjunto de imágenes de fondo entre las que puedes elegir con `Super + Ctrl + W`. Consulta [fondos](40-backgrounds.md) para agregar las tuyas.

Puedes encontrar aún más temas en [la página de temas adicionales](https://omarchy.org/themes/) o incluso [crear tu propio tema](43-making-your-own-theme.md).

### Cursores del mouse

Abre _Apariencia > Cursores_ para ver una vista previa de los conjuntos con tus colores actuales. **Kite**, el predeterminado, tiene un puntero plegado y un anillo giratorio. **Arcade** combina bordes escalonados y un reloj de arena de píxeles con los iconos Arcade. Ambos se adaptan a tus colores cuando cambias de tema. Elige **Adwaita** para volver al cursor estándar.

Los temas de cursor que instalas por tu cuenta, desde un paquete o en `~/.local/share/icons`, aparecen en el mismo selector con su propia vista previa. Conservan sus propios colores.

También puedes ejecutar `omarchy cursors list`, `omarchy cursors current` y `omarchy cursors set Kite`. Instala un conjunto desde un repositorio Git en _Instalar > Estilo > Cursores_ o con `omarchy cursors install <git-url>`. Para quitar uno, usa _Quitar > Cursores_ o `omarchy cursors remove <name>`. Al quitar el conjunto activo, vuelve Kite.

El puntero del escritorio cambia de inmediato. Si una ventana todavía muestra el puntero anterior, cierra la app y vuelve a abrirla desde el lanzador. Las apps Qt, Electron, XWayland y Flatpak pueden conservar el cursor que cargaron al iniciar. Una terminal que ya tenías abierta puede pasar la elección anterior a sus procesos secundarios.

### Iconos de apps

Los iconos del lanzador de apps y del dock se dibujan con los colores de tu tema, así que cambian junto con él. Vienen de un conjunto de iconos, que eliges por separado del tema en _Apariencia > Iconos_, desde las vistas previas de cada conjunto, de la misma forma en que eliges un tema:

- _Papercraft_ es el predeterminado: todo lo que viene instalado, dibujado en un solo estilo. Las apps conocidas por su logotipo, como Chrome, HEY o YouTube, conservan su forma y adoptan los colores del tema.
- _Arcade_ dibuja las mismas apps como arte de píxeles de 8 bits, como lo haría una consola de videojuegos antigua.
- _Original_ muestra cada app con el icono que le dio su creador.

#### Instalar y crear conjuntos de iconos

Puedes instalar un conjunto de iconos que haya creado otra persona con _Instalar > Estilo > Iconos_ (o `omarchy icons install <git url>`), y quitarlo otra vez en _Quitar > Iconos_. _Actualizar > Iconos adicionales_ descarga la versión más reciente de los conjuntos que tienes instalados.

Para crear el tuyo, pon tus iconos en `~/.config/omarchy/icons/<name>/`, un archivo por app, con el nombre de la línea `Icon=` del archivo `.desktop` de la app (su entrada en el lanzador):

- Un archivo que termina en `.svg` se muestra tal cual.
- Un archivo que termina en `.svg.tpl` se dibuja con los colores del tema: escribe `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` donde va un color.
- Agrega un `preview.png` para mostrar tu conjunto en el selector. Sin uno, Omarchy dibuja una vista previa a partir de tus iconos.

El conjunto predeterminado en `/usr/share/omarchy/icons/papercraft/` es un buen punto de partida. Para cambiar un solo icono del conjunto predeterminado, pon tu versión en `~/.config/omarchy/icons/papercraft/`.

### Arranque e inicio de sesión

La pantalla que te pide la contraseña de tu unidad cuando la computadora arranca y la pantalla de inicio de sesión también siguen el tema. Cada vez que cambias de tema, adoptan su fondo, texto, color de acento y rojo, así que no hay un diseño de desbloqueo separado que elegir. En las Mac con Apple Silicon, la pantalla de contraseña de la unidad conserva el aspecto predeterminado de Omarchy sin importar el tema.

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
