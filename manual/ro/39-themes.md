# Teme

O temă stabilește culorile și fundalul întregului sistem dintr-o dată. Omarchy vine cu douăzeci și trei de teme frumoase. Poți alege dintre ele prin _Appearance > Theme_ în meniul Omarchy (`Super + Space`) sau poți sări direct la selectorul de teme folosind `Super + Ctrl + T`.

Fiecare temă stilizează desktopul, terminalul, Neovim, Activity Monitor (btop), browserul tău (Chrome, Chromium, Edge sau Brave) și întregul shell Omarchy: bara de sus, meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. Pentru Obsidian, trebuie să selectezi manual tema Omarchy prin _Appearance > Themes_ în interiorul aplicației.

Temele au un set de imagini de fundal între care poți alege folosind `Super + Ctrl + W`. Vezi [fundaluri](40-backgrounds.md) pentru a le adăuga pe ale tale.

Poți găsi și mai multe teme pe [pagina cu teme suplimentare](https://omarchy.org/themes/) sau chiar îți poți [crea propria temă](43-making-your-own-theme.md).

### Cursoare de mouse

Deschide _Appearance > Cursors_ ca să previzualizezi seturile în culorile tale actuale. **Kite**, cel implicit, are un indicator pliat și un inel care se învârte. **Arcade** combină marginile în trepte și o clepsidră din pixeli cu pictogramele Arcade. Ambele îți urmează culorile când schimbi temele. Alege **Adwaita** ca să revii la cursorul standard.

Temele de cursor pe care le instalezi singur, dintr-un pachet sau în `~/.local/share/icons`, apar în același selector, cu propria lor previzualizare. Ele își păstrează propriile culori.

Poți rula și `omarchy cursors list`, `omarchy cursors current` și `omarchy cursors set Kite`. Instalează un set dintr-un depozit Git din _Install > Style > Cursors_ sau cu `omarchy cursors install <git-url>`. Ca să elimini unul, folosește _Remove > Cursors_ sau `omarchy cursors remove <name>`. Eliminarea setului activ readuce Kite.

Indicatorul de pe desktop se schimbă imediat. Dacă o fereastră afișează încă indicatorul anterior, închide aplicația și redeschide-o din lansator. Aplicațiile Qt, Electron, XWayland și Flatpak pot păstra cursorul pe care l-au încărcat la pornire. Un terminal pe care îl aveai deja deschis poate transmite alegerea anterioară proceselor sale copil.

### Pictogramele aplicațiilor

Pictogramele din lansatorul de aplicații și din dock sunt desenate în culorile temei tale, așa că se schimbă odată cu ea. Ele provin dintr-un set de pictograme, pe care îl alegi separat de temă din _Appearance > Icons_, din previzualizările fiecărui set, la fel cum alegi o temă:

- _Papercraft_ este cel implicit: tot ce vine instalat, desenat într-un singur stil. Aplicațiile cunoscute după logo, cum ar fi Chrome, HEY sau YouTube, își păstrează forma și preiau culorile temei.
- _Arcade_ desenează aceleași aplicații ca artă din pixeli pe 8 biți, așa cum ar face o consolă de jocuri veche.
- _Original_ afișează fiecare aplicație cu pictograma pe care i-a dat-o creatorul ei.

#### Instalarea și crearea seturilor de pictograme

Poți instala un set de pictograme creat de altcineva cu _Install > Style > Icons_ (sau `omarchy icons install <git url>`) și îl poți elimina din nou din _Remove > Icons_. _Update > Extra Icons_ preia cea mai recentă versiune a seturilor pe care le ai instalate.

Ca să-ți creezi propriul set, pune-ți pictogramele în `~/.config/omarchy/icons/<name>/`, câte un fișier pentru fiecare aplicație, numit după linia `Icon=` din fișierul `.desktop` al aplicației (intrarea ei din lansator):

- Un fișier care se termină în `.svg` este afișat așa cum este.
- Un fișier care se termină în `.svg.tpl` este desenat în culorile temei: scrie `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` sau `{{ icon_orange }}` acolo unde trebuie să fie o culoare.
- Adaugă un `preview.png` ca să-ți afișezi setul în selector. Fără unul, Omarchy desenează o previzualizare din pictogramele tale.

Setul implicit din `/usr/share/omarchy/icons/papercraft/` este un bun punct de plecare. Ca să schimbi o singură pictogramă din setul implicit, pune versiunea ta în `~/.config/omarchy/icons/papercraft/`.

### Pornire și autentificare

Ecranul care îți cere parola discului când pornește computerul și ecranul de autentificare urmează și ele tema. De fiecare dată când schimbi tema, ele preiau fundalul, textul, accentul și culorile roșii ale acesteia, așa că nu există un design separat de deblocare pe care să-l alegi. Pe Mac-urile cu Apple Silicon, ecranul pentru parola discului păstrează aspectul implicit Omarchy, indiferent de temă.

### Temele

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
