# Temas

Um tema define as cores e o fundo de todo o sistema de uma só vez. O Omarchy traz vinte e três temas bonitos. Pode escolher entre eles através de _Appearance > Theme_ no menu do Omarchy (`Super + Space`) ou ir diretamente para o seletor de temas com `Super + Ctrl + T`.

Cada tema define o estilo do ambiente de trabalho, do terminal, do Neovim, do Activity Monitor (btop), do seu navegador (Chrome, Chromium, Edge ou Brave) e de toda a shell do Omarchy: barra superior, menu, notificações, janelas flutuantes de volume e brilho e ecrã de bloqueio. No Obsidian, tem de selecionar manualmente o tema do Omarchy através de _Appearance > Themes_ dentro da aplicação.

Os temas têm um conjunto de imagens de fundo entre as quais pode escolher com `Super + Ctrl + W`. Consulte [fundos](40-backgrounds.md) para adicionar as suas próprias imagens.

Pode encontrar ainda mais temas na [página de temas extra](https://omarchy.org/themes/) ou até [criar o seu próprio tema](43-making-your-own-theme.md).

### Cursores do rato

Abra _Appearance > Cursors_ para pré-visualizar os conjuntos nas suas cores atuais. **Kite**, o predefinido, tem um ponteiro dobrado e um anel a girar. **Arcade** combina contornos escalonados e uma ampulheta em píxeis com os ícones Arcade. Ambos acompanham as suas cores quando muda de tema. Escolha **Adwaita** para voltar ao cursor padrão.

Os temas de cursor que instalar por si próprio, a partir de um pacote ou em `~/.local/share/icons`, aparecem no mesmo seletor com a respetiva pré-visualização. Mantêm as suas próprias cores.

Também pode executar `omarchy cursors list`, `omarchy cursors current` e `omarchy cursors set Kite`. Instale um conjunto a partir de um repositório Git em _Install > Style > Cursors_ ou com `omarchy cursors install <git-url>`. Para remover um conjunto, utilize _Remove > Cursors_ ou `omarchy cursors remove <name>`. Ao remover o conjunto ativo, o Kite volta a ser utilizado.

O ponteiro do ambiente de trabalho muda imediatamente. Se uma janela continuar a mostrar o ponteiro anterior, feche e volte a abrir a aplicação a partir do lançador. As aplicações Qt, Electron, XWayland e Flatpak podem manter o cursor que carregaram no arranque. Um terminal que já tivesse aberto pode transmitir a escolha anterior aos seus processos filhos.

### Ícones das aplicações

Os ícones no lançador de aplicações e na dock são desenhados com as cores do seu tema, por isso mudam juntamente com ele. Provêm de um conjunto de ícones, que escolhe separadamente do tema em _Appearance > Icons_, a partir das pré-visualizações de cada conjunto, da mesma forma que escolhe um tema:

- _Papercraft_ é o predefinido: tudo o que vem instalado, desenhado num único estilo. As aplicações conhecidas pelo seu logótipo, como o Chrome, o HEY ou o YouTube, mantêm a sua forma e adotam as cores do tema.
- _Arcade_ desenha as mesmas aplicações como pixel art de 8 bits, como faria uma consola de jogos antiga.
- _Original_ mostra cada aplicação com o ícone que o seu criador lhe deu.

#### Instalar e criar conjuntos de ícones

Pode instalar um conjunto de ícones criado por outra pessoa com _Install > Style > Icons_ (ou `omarchy icons install <git url>`) e removê-lo novamente em _Remove > Icons_. _Update > Extra Icons_ obtém a versão mais recente dos conjuntos que tem instalados.

Para criar o seu próprio conjunto, coloque os seus ícones em `~/.config/omarchy/icons/<name>/`, um ficheiro por aplicação, com o nome correspondente à linha `Icon=` do ficheiro `.desktop` da aplicação (a sua entrada no lançador):

- Um ficheiro com a extensão `.svg` é mostrado tal como está.
- Um ficheiro com a extensão `.svg.tpl` é desenhado com as cores do tema: escreva `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ou `{{ icon_orange }}` onde deve ir uma cor.
- Adicione um `preview.png` para mostrar o seu conjunto no seletor. Sem ele, o Omarchy desenha uma pré-visualização a partir dos seus ícones.

O conjunto predefinido em `/usr/share/omarchy/icons/papercraft/` é um bom ponto de partida. Para alterar um único ícone do conjunto predefinido, coloque a sua versão em `~/.config/omarchy/icons/papercraft/`.

### Arranque e início de sessão

O ecrã que pede a palavra-passe do disco quando o computador arranca e o ecrã de início de sessão também acompanham o tema. Sempre que muda de tema, estes ecrãs adotam o respetivo fundo e as cores do texto, de destaque e vermelha, por isso não existe um design de desbloqueio separado para escolher. Nos Macs com Apple Silicon, o ecrã da palavra-passe do disco mantém o aspeto predefinido do Omarchy, independentemente do tema.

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
