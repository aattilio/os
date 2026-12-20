# Temi

Un tema definisce i colori e lo sfondo dell'intero sistema in una sola volta. Omarchy include ventitré bellissimi temi. Puoi scegliere tra di essi tramite _Appearance > Theme_ nel menu di Omarchy (`Super + Space`) o passare direttamente al selettore dei temi con `Super + Ctrl + T`.

Ogni tema personalizza il desktop, il terminale, Neovim, Activity Monitor (btop), il tuo browser (Chrome, Chromium, Edge o Brave) e l'intera shell di Omarchy: barra superiore, menu, notifiche, popup del volume e della luminosità e schermata di blocco. Per Obsidian, devi selezionare manualmente il tema di Omarchy tramite _Appearance > Themes_ all'interno dell'app.

I temi includono una serie di immagini di sfondo tra cui puoi scegliere con `Super + Ctrl + W`. Vedi [sfondi](40-backgrounds.md) per aggiungere le tue.

Puoi trovare ancora più temi sulla [pagina dei temi aggiuntivi](https://omarchy.org/themes/) o persino [creare un tema tuo](43-making-your-own-theme.md).

### Icone delle app

Le icone nel launcher delle app e nella dock sono disegnate con i colori del tuo tema, quindi cambiano insieme a esso. Provengono da un set di icone, che scegli separatamente dal tema in _Appearance > Icons_, dalle anteprime di ciascun set, nello stesso modo in cui scegli un tema:

- _Papercraft_ è il set predefinito: tutto ciò che viene installato, disegnato in un unico stile. Le app riconoscibili dal loro logo, come Chrome, HEY o YouTube, ne mantengono la forma e assumono i colori del tema.
- _Arcade_ disegna le stesse app come pixel art a 8 bit, come farebbe una vecchia console da gioco.
- _Original_ mostra ogni app con l'icona che le ha dato il suo creatore.

#### Installare e creare set di icone

Puoi installare un set di icone creato da qualcun altro con _Install > Style > Icons_ (oppure `omarchy icons install <git url>`) e rimuoverlo di nuovo da _Remove > Icons_. _Update > Extra Icons_ scarica la versione più recente dei set che hai installato.

Per creare il tuo set, metti le tue icone in `~/.config/omarchy/icons/<name>/`, un file per app, con il nome tratto dalla riga `Icon=` del file `.desktop` dell'app (la sua voce nel launcher):

- Un file con estensione `.svg` viene mostrato così com'è.
- Un file con estensione `.svg.tpl` viene disegnato con i colori del tema: scrivi `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` nel punto in cui va un colore.
- Aggiungi un file `preview.png` per mostrare il tuo set nel selettore. Se manca, Omarchy disegna un'anteprima a partire dalle tue icone.

Il set predefinito in `/usr/share/omarchy/icons/papercraft/` è un buon punto di partenza. Per cambiare una singola icona del set predefinito, metti la tua versione in `~/.config/omarchy/icons/papercraft/`.

### Avvio e accesso

Anche la schermata che chiede la password del disco all'avvio del computer e la schermata di accesso seguono il tema. Ogni volta che cambi tema, ne acquisiscono i colori di sfondo, testo, accento e rosso, quindi non c'è un design di sblocco separato da scegliere. Sui Mac con Apple Silicon, la schermata della password del disco mantiene l'aspetto predefinito di Omarchy qualunque sia il tema.

### I temi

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
