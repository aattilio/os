# Θέματα

Ένα θέμα ορίζει τα χρώματα και το φόντο ολόκληρου του συστήματος με μία κίνηση. Το Omarchy έρχεται με εικοσιτρία πανέμορφα θέματα. Μπορείτε να επιλέξετε ανάμεσά τους μέσω του _Appearance > Theme_ στο μενού του Omarchy (`Super + Space`) ή να μεταβείτε απευθείας στον επιλογέα θέματος χρησιμοποιώντας το `Super + Ctrl + T`.

Κάθε θέμα διαμορφώνει την επιφάνεια εργασίας, το τερματικό, το Neovim, το Activity Monitor (btop), το πρόγραμμα περιήγησής σας (Chrome, Chromium, Edge ή Brave) και ολόκληρο το κέλυφος του Omarchy: την επάνω γραμμή, το μενού, τις ειδοποιήσεις, τα αναδυόμενα παράθυρα έντασης και φωτεινότητας και την οθόνη κλειδώματος. Για το Obsidian, πρέπει να επιλέξετε χειροκίνητα το θέμα του Omarchy μέσω του _Appearance > Themes_ μέσα στην εφαρμογή.

Τα θέματα διαθέτουν ένα σύνολο εικόνων φόντου, ανάμεσα στις οποίες μπορείτε να επιλέξετε χρησιμοποιώντας το `Super + Ctrl + W`. Δείτε τα [φόντα](40-backgrounds.md) για να προσθέσετε τις δικές σας.

Μπορείτε να βρείτε ακόμη περισσότερα θέματα στη [σελίδα με τα επιπλέον θέματα](https://omarchy.org/themes/) ή ακόμη και να [δημιουργήσετε το δικό σας θέμα](43-making-your-own-theme.md).

### Εικονίδια εφαρμογών

Τα εικονίδια στον εκκινητή εφαρμογών και στο dock σχεδιάζονται στα χρώματα του θέματός σας, οπότε αλλάζουν μαζί με αυτό. Προέρχονται από ένα σύνολο εικονιδίων, το οποίο επιλέγετε ξεχωριστά από το θέμα στο _Appearance > Icons_, από προεπισκοπήσεις κάθε συνόλου, με τον ίδιο τρόπο που επιλέγετε ένα θέμα:

- Το _Papercraft_ είναι το προεπιλεγμένο: όλα όσα έρχονται εγκατεστημένα, σχεδιασμένα με ένα ενιαίο στυλ. Οι εφαρμογές που είναι γνωστές από το λογότυπό τους, όπως το Chrome, το HEY ή το YouTube, διατηρούν το σχήμα του και παίρνουν τα χρώματα του θέματος.
- Το _Arcade_ σχεδιάζει τις ίδιες εφαρμογές ως pixel art 8-bit, όπως θα έκανε μια παλιά κονσόλα παιχνιδιών.
- Το _Original_ εμφανίζει κάθε εφαρμογή με το εικονίδιο που της έδωσε ο δημιουργός της.

#### Εγκατάσταση και δημιουργία συνόλων εικονιδίων

Μπορείτε να εγκαταστήσετε ένα σύνολο εικονιδίων που έχει δημιουργήσει κάποιος άλλος με το _Install > Style > Icons_ (ή το `omarchy icons install <git url>`), και να το αφαιρέσετε ξανά από το _Remove > Icons_. Το _Update > Extra Icons_ λαμβάνει την πιο πρόσφατη έκδοση των συνόλων που έχετε εγκαταστήσει.

Για να δημιουργήσετε το δικό σας, τοποθετήστε τα εικονίδιά σας στο `~/.config/omarchy/icons/<name>/`, ένα αρχείο ανά εφαρμογή, με όνομα από τη γραμμή `Icon=` του αρχείου `.desktop` της εφαρμογής (της καταχώρισης εκκίνησής της):

- Ένα αρχείο που τελειώνει σε `.svg` εμφανίζεται ως έχει.
- Ένα αρχείο που τελειώνει σε `.svg.tpl` σχεδιάζεται στα χρώματα του θέματος: γράψτε `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ή `{{ icon_orange }}` όπου μπαίνει ένα χρώμα.
- Προσθέστε ένα `preview.png` για να εμφανίζεται το σύνολό σας στον επιλογέα. Χωρίς αυτό, το Omarchy σχεδιάζει μια προεπισκόπηση από τα εικονίδιά σας.

Το προεπιλεγμένο σύνολο στο `/usr/share/omarchy/icons/papercraft/` είναι ένα καλό σημείο για να ξεκινήσετε. Για να αλλάξετε ένα μόνο εικονίδιο του προεπιλεγμένου συνόλου, τοποθετήστε τη δική σας έκδοση στο `~/.config/omarchy/icons/papercraft/`.

### Εκκίνηση και σύνδεση

Η οθόνη που ζητά τον κωδικό πρόσβασης του δίσκου σας όταν ξεκινά ο υπολογιστής, καθώς και η οθόνη σύνδεσης, ακολουθούν κι αυτές το θέμα. Κάθε φορά που αλλάζετε θέμα, παίρνουν το φόντο, το κείμενο, το χρώμα έμφασης και τα κόκκινα χρώματά του, οπότε δεν υπάρχει ξεχωριστός σχεδιασμός ξεκλειδώματος για να επιλέξετε. Σε Mac με Apple Silicon, η οθόνη κωδικού πρόσβασης του δίσκου διατηρεί την προεπιλεγμένη εμφάνιση του Omarchy όποιο κι αν είναι το θέμα.

### Τα θέματα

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
