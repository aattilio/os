# Temas

Um tema define as cores e o plano de fundo de todo o sistema de uma só vez. O Omarchy vem com vinte e três temas lindos. Você pode escolher entre eles em _Aparência > Tema_ no menu do Omarchy (`Super + Space`) ou ir direto para o seletor de temas usando `Super + Ctrl + T`.

Cada tema define o estilo da área de trabalho, do terminal, do Neovim, do Monitor de Atividade (btop), do seu navegador (Chrome, Chromium, Edge ou Brave) e de todo o shell do Omarchy: barra superior, menu, notificações, pop-ups de volume e brilho e a tela de bloqueio. No Obsidian, você precisa selecionar manualmente o tema do Omarchy em _Aparência > Temas_ dentro do aplicativo.

Os temas têm um conjunto de imagens de plano de fundo entre as quais você pode escolher usando `Super + Ctrl + W`. Consulte [planos de fundo](40-backgrounds.md) para adicionar as suas próprias.

Você pode encontrar ainda mais temas na [página de temas extras](https://omarchy.org/themes/) ou até [criar seu próprio tema](43-making-your-own-theme.md).

### Ícones de aplicativos

Os ícones no inicializador de aplicativos e no dock são desenhados nas cores do seu tema, então eles mudam junto com ele. Eles vêm de um conjunto de ícones, que você escolhe separadamente do tema em _Aparência > Ícones_, a partir de pré-visualizações de cada conjunto, da mesma forma que escolhe um tema:

- _Papercraft_ é o padrão: tudo o que vem instalado, desenhado em um único estilo. Aplicativos conhecidos pelo logotipo, como Chrome, HEY ou YouTube, mantêm a forma e assumem as cores do tema.
- _Arcade_ desenha os mesmos aplicativos como arte em pixels de 8 bits, como faria um console de jogos antigo.
- _Original_ mostra cada aplicativo com o ícone que seu criador lhe deu.

#### Instalando e criando conjuntos de ícones

Você pode instalar um conjunto de ícones criado por outra pessoa em _Instalar > Estilo > Ícones_ (ou `omarchy icons install <git url>`) e removê-lo novamente em _Remover > Ícones_. _Atualizar > Ícones Extras_ busca a versão mais recente dos conjuntos que você instalou.

Para criar o seu próprio, coloque seus ícones em `~/.config/omarchy/icons/<name>/`, um arquivo por aplicativo, nomeado de acordo com a linha `Icon=` do arquivo `.desktop` do aplicativo (sua entrada no inicializador):

- Um arquivo que termina em `.svg` é exibido como está.
- Um arquivo que termina em `.svg.tpl` é desenhado nas cores do tema: escreva `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ou `{{ icon_orange }}` onde vai uma cor.
- Adicione um `preview.png` para mostrar seu conjunto no seletor. Sem um, o Omarchy desenha uma pré-visualização a partir dos seus ícones.

O conjunto padrão em `/usr/share/omarchy/icons/papercraft/` é um bom ponto de partida. Para alterar um único ícone do conjunto padrão, coloque sua versão em `~/.config/omarchy/icons/papercraft/`.

### Inicialização e login

A tela que pede a senha do seu disco quando o computador inicia e a tela de login também seguem o tema. Toda vez que você troca de tema, elas assumem o plano de fundo, o texto, a cor de destaque e a cor vermelha dele, então não há um visual de desbloqueio separado para escolher. Em Macs com Apple Silicon, a tela da senha do disco mantém o visual padrão do Omarchy, seja qual for o tema.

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
