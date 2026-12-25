# Ažuriranja

Jedna stavka izbornika održava sve ažurnim: _Update > Omarchy_ u Omarchy izborniku (`Super + Space`) ili `omarchy update` u terminalu. Ažurira sam Omarchy i svaki paket na sustavu, a prije toga napravi [snimku sustava](48-system-snapshots.md), pa loše ažuriranje nikada nije udaljeno više od jednog ponovnog pokretanja od poništavanja.

Kada je dostupno novo izdanje, desno od vašeg sata pojavljuje se ikona kružne strelice. Kliknite je i postupak ažuriranja započet će.

![Ikona ažuriranja pokraj sata u gornjoj traci](images/update-available.webp)

### Što radi ažuriranje

Sam Omarchy instaliran je kao obični pacman paketi (pacman je upravitelj paketa u Archu) iz [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). Ažuriranje:

1. Napravi snimku sustava kakav trenutačno jest.
2. Instalira [najnovije izdanje Omarchyja](https://github.com/omacom/omarchy/releases) i ažurira sve pakete sustava iz [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Pokreće sve migracije na čekanju, male skripte koje vašu postojeću postavu usklađuju s novim izdanjem.
4. Ažurira pakete iz [AUR](https://aur.archlinux.org/), ako ste ih instalirali.

### Nemojte ažurirati izravno pomoću pacmana ili yaya

Ako ste već upoznati s Archom, možda ćete doći u iskušenje da sami jednostavno pokrenete `pacman -Syu` ili `yay -Syu`. Ali tada biste propustili snimku sustava, migracije i ažuriranja konfiguracije koje Omarchy pokreće zajedno s novim paketima. Zato Omarchy zaustavlja izravnu nadogradnju sustava i umjesto toga upućuje vas na `omarchy update`. (Ako doista znate što radite, zaštita će vam reći kako je zaobići za jednu transakciju.)

### Vraćanje loših ažuriranja

Ako nakon ažuriranja imate problem, vratite sustav na snimku sustava napravljenu neposredno prije njega. Odaberite _System > Snapshots_ u Omarchy izborniku ili držite `Space` dok se računalo pokreće i odaberite snimku sustava iz vremena prije ažuriranja. Na starijim instalacijama koje se pokreću pomoću Limine pritisnite bilo koju tipku dok se Limine pokreće i tamo odaberite snimku sustava. Pogledajte [snimke sustava](48-system-snapshots.md) za cijeli postupak, uključujući što učiniti kada se računalo uopće ne pokreće.

Ako su vaše konfiguracijske datoteke pokvarene, a ne ažuriranje, pogledajte [vraćanje na zadane postavke](44-dotfiles.md#resetting-to-the-defaults).

### Ažuriranja firmvera

Vaši paketi nisu jedino što zastarijeva. Mnogi prijenosni računali i periferni uređaji isporučuju BIOS, SSD i firmver za priključne stanice putem Linux Vendor Firmware Service, a _Update > Firmware_ u Omarchy izborniku preuzet će i instalirati sve što vaš hardver čeka. Prvi put kada ga pokrenete instalira `fwupd`. Dosta firmvera može se zapisati samo tijekom ponovnog pokretanja, pa se nemojte iznenaditi ako vas se to zatraži.

Kada trebate promijeniti postavku u samom BIOS-u, držite `Alt` u izborniku sustava (`Super + Escape`), a _Reboot_ se pretvara u _Reboot to BIOS_, što se ponovno pokreće izravno u postavljanje firmvera bez potrebe da hvatate pravu tipku pri pokretanju. Iz terminala to je `omarchy system firmware`.

### Promjena kernela

Kernel je jezgra Linuxa, dio koji razgovara s vašim hardverom. Omarchy pokreće vlastiti `linux-omarchy` kernel, ali uz njega možete držati instalirane i druge, poput standardnog Arch `linux` kernela ili eksperimentalne verzije koju testirate.

Kada ih ima više od jednog, _Update > Kernel_ u Omarchy izborniku navodi ih s kvačicom pokraj onog koji se pokreće prema zadanim postavkama. Odaberite drugi, jednom unesite lozinku i pokrenut će se nakon sljedećeg ponovnog pokretanja. Ostali kerneli ostaju u izborniku za pokretanje, pa i dalje možete ručno odabrati jedan ako vam novi zadani stvara probleme.

U terminalu:

- `omarchy kernel` prikazuje trenutačni zadani.
- `omarchy kernel list` prikazuje što je instalirano.
- `omarchy kernel set <kernel>` mijenja.
