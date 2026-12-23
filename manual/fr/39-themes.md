# Thèmes

Un thème définit les couleurs et l'arrière-plan de tout le système en une seule fois. Omarchy est livré avec vingt-trois magnifiques thèmes. Vous pouvez choisir entre eux via _Apparence > Thème_ dans le menu Omarchy (`Super + Space`) ou accéder directement au sélecteur de thème avec `Super + Ctrl + T`.

Chaque thème habille le bureau, le terminal, Neovim, le Moniteur d'activité (btop), votre navigateur (Chrome, Chromium, Edge ou Brave), et tout le shell Omarchy : la barre supérieure, le menu, les notifications, les fenêtres contextuelles de volume et de luminosité, et l'écran de verrouillage. Pour Obsidian, vous devez sélectionner manuellement le thème Omarchy via _Apparence > Thèmes_ dans l'application.

Les thèmes disposent d'un ensemble d'images d'arrière-plan entre lesquelles vous pouvez choisir avec `Super + Ctrl + W`. Voir [arrière-plans](40-backgrounds.md) pour ajouter les vôtres.

Vous trouverez encore plus de thèmes sur [la page des thèmes supplémentaires](https://omarchy.org/themes/) ou vous pouvez même [créer votre propre thème](43-making-your-own-theme.md).

### Icônes des applications

Les icônes du lanceur d'applications et du dock sont dessinées aux couleurs de votre thème, donc elles changent en même temps que lui. Elles proviennent d'un ensemble d'icônes, que vous choisissez séparément du thème sous _Apparence > Icônes_, à partir d'aperçus de chaque ensemble, de la même façon que vous choisissez un thème :

- _Papercraft_ est l'ensemble par défaut : tout ce qui est installé, dessiné dans un seul style. Les applications connues pour leur logo, comme Chrome, HEY ou YouTube, conservent leur forme et adoptent les couleurs du thème.
- _Arcade_ dessine les mêmes applications en pixel art 8-bit, comme le ferait une ancienne console de jeu.
- _Original_ affiche chaque application avec l'icône que son créateur lui a donnée.

#### Installation et création d'ensembles d'icônes

Vous pouvez installer un ensemble d'icônes créé par quelqu'un d'autre avec _Installer > Style > Icônes_ (ou `omarchy icons install <git url>`), et le supprimer à nouveau sous _Supprimer > Icônes_. _Mettre à jour > Icônes supplémentaires_ récupère la dernière version des ensembles que vous avez installés.

Pour créer le vôtre, placez vos icônes dans `~/.config/omarchy/icons/<name>/`, un fichier par application, nommé d'après la ligne `Icon=` du fichier `.desktop` de l'application (son entrée de lanceur) :

- Un fichier se terminant par `.svg` est affiché tel quel.
- Un fichier se terminant par `.svg.tpl` est dessiné aux couleurs du thème : écrivez `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ou `{{ icon_orange }}` là où va une couleur.
- Ajoutez un `preview.png` pour afficher votre ensemble dans le sélecteur. Sans lui, Omarchy génère un aperçu à partir de vos icônes.

L'ensemble par défaut dans `/usr/share/omarchy/icons/papercraft/` est un bon point de départ. Pour modifier une seule icône de l'ensemble par défaut, placez votre version dans `~/.config/omarchy/icons/papercraft/`.

### Démarrage et connexion

L'écran qui demande le mot de passe de votre disque au démarrage de l'ordinateur, et l'écran de connexion, suivent eux aussi le thème. Chaque fois que vous changez de thème, ils reprennent son arrière-plan, son texte, sa couleur d'accentuation et sa couleur rouge, donc il n'y a pas de design de déverrouillage séparé à choisir. Sur les Mac Apple Silicon, l'écran du mot de passe du disque conserve l'apparence par défaut d'Omarchy quel que soit le thème.

### Les thèmes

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
