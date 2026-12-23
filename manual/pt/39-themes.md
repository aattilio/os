# Temas

Um tema define as cores e o fundo de todo o sistema de uma só vez. O Omarchy traz vinte e três temas bonitos. Pode selecionar entre eles através de _Aparência > Tema_ no menu do Omarchy (`Super + Space`) ou ir diretamente para o seletor de temas com `Super + Ctrl + T`.

Cada tema aplica o estilo ao ambiente de trabalho, ao terminal, ao Neovim, ao Activity Monitor (btop), ao seu browser (Chrome, Chromium, Edge ou Brave) e a toda a shell do Omarchy: barra superior, menu, notificações, janelas instantâneas de volume e brilho e o ecrã de bloqueio. No Obsidian, tem de selecionar manualmente o tema do Omarchy através de _Aparência > Temas_ dentro da aplicação.

Os temas têm um conjunto de imagens de fundo entre as quais pode escolher com `Super + Ctrl + W`. Consulte [fundos](40-backgrounds.md) para adicionar as suas próprias.

Pode encontrar ainda mais temas na [página de temas extra](https://omarchy.org/themes/) ou até [criar o seu próprio tema](43-making-your-own-theme.md).

### Ícones das aplicações

Os ícones no lançador de aplicações e na dock são desenhados nas cores do seu tema, por isso mudam juntamente com ele. Vêm de um conjunto de ícones, que escolhe separadamente do tema em _Aparência > Ícones_, a partir de pré-visualizações de cada conjunto, da mesma forma que escolhe um tema:

- _Papercraft_ é o predefinido: tudo o que vem instalado, desenhado num único estilo. As aplicações conhecidas pelo seu logótipo, como o Chrome, o HEY ou o YouTube, mantêm a sua forma e assumem as cores do tema.
- _Arcade_ desenha as mesmas aplicações como pixel art de 8 bits, como faria uma consola de jogos antiga.
- _Original_ mostra cada aplicação com o ícone que o seu criador lhe deu.

#### Instalar e criar conjuntos de ícones

Pode instalar um conjunto de ícones criado por outra pessoa com _Instalar > Estilo > Ícones_ (ou `omarchy icons install <git url>`) e removê-lo novamente em _Remover > Ícones_. _Atualizar > Ícones Extra_ vai buscar a versão mais recente dos conjuntos que tem instalados.

Para criar o seu próprio conjunto, coloque os seus ícones em `~/.config/omarchy/icons/<name>/`, um ficheiro por aplicação, com o nome da linha `Icon=` do ficheiro `.desktop` da aplicação (a sua entrada no lançador):

- Um ficheiro terminado em `.svg` é mostrado tal como está.
- Um ficheiro terminado em `.svg.tpl` é desenhado nas cores do tema: escreva `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ou `{{ icon_orange }}` onde deve ir uma cor.
- Adicione um `preview.png` para mostrar o seu conjunto no seletor. Sem um, o Omarchy desenha uma pré-visualização a partir dos seus ícones.

O conjunto predefinido em `/usr/share/omarchy/icons/papercraft/` é um bom ponto de partida. Para alterar um único ícone do conjunto predefinido, coloque a sua versão em `~/.config/omarchy/icons/papercraft/`.

### Arranque e início de sessão

O ecrã que pede a palavra-passe do disco quando o computador arranca e o ecrã de início de sessão também seguem o tema. Sempre que muda de tema, eles assumem o fundo, o texto, a cor de destaque e as cores vermelhas desse tema, por isso não há um design de desbloqueio separado para escolher. Nos Macs com Apple Silicon, o ecrã da palavra-passe do disco mantém o aspeto predefinido do Omarchy, seja qual for o tema.

### Os temas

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
