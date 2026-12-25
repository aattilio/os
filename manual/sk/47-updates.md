# Aktualizácie

Jedna položka v menu udržiava všetko aktuálne: _Update > Omarchy_ v menu Omarchy (`Super + Space`) alebo `omarchy update` v termináli. Aktualizuje samotný Omarchy aj každý balík v systéme a najprv vytvorí [snímku](48-system-snapshots.md), takže zlá aktualizácia nikdy nie je ďalej než jeden reštart od vrátenia späť.

Keď je vonku nové vydanie, napravo od vašich hodín sa objaví ikona kruhovej šípky. Kliknite na ňu a proces aktualizácie sa spustí.

![Ikona aktualizácie vedľa hodín v hornom paneli](images/update-available.webp)

### Čo robí aktualizácia

Samotný Omarchy je nainštalovaný ako bežné balíky pacman (pacman je správca balíkov Archu) z [repozitára balíkov Omarchy](https://github.com/omacom-io/omarchy-pkgs). Aktualizácia:

1. Vytvorí snímku systému v jeho aktuálnom stave.
2. Nainštaluje [najnovšie vydanie Omarchy](https://github.com/omacom/omarchy/releases) a aktualizuje všetky systémové balíky z [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Spustí všetky čakajúce migrácie, malé skripty, ktoré privedú vaše existujúce nastavenie do súladu s novým vydaním.
4. Aktualizuje balíky z [AUR](https://aur.archlinux.org/), ak ste si nejaké nainštalovali.

### Neaktualizujte priamo cez pacman alebo yay

Ak už Arch poznáte, možno vás láka jednoducho spustiť `pacman -Syu` alebo `yay -Syu` sami. Lenže potom by ste prišli o snímku, migrácie a aktualizácie konfigurácie, ktoré Omarchy spúšťa spolu s novými balíkmi. Preto Omarchy priamu aktualizáciu systému zastaví a namiesto toho vás nasmeruje na `omarchy update`. (Ak naozaj viete, čo robíte, ochrana vám povie, ako ju pre jednu transakciu obísť.)

### Vrátenie zlých aktualizácií späť

Ak máte po aktualizácii problém, vráťte systém späť na snímku vytvorenú tesne pred ňou. Vyberte _System > Snapshots_ v menu Omarchy alebo podržte `Space` počas štartu počítača a vyberte snímku spred aktualizácie. Na starších inštaláciách, ktoré štartujú s Limine, stlačte počas spúšťania Limine ľubovoľnú klávesu a vyberte snímku tam. Úplný postup vrátane toho, čo robiť, keď sa počítač vôbec nespustí, nájdete v [systémových snímkach](48-system-snapshots.md).

Ak sú pokazené vaše konfiguračné súbory, a nie aktualizácia, pozrite si [obnovenie predvolených nastavení](44-dotfiles.md#resetting-to-the-defaults).

### Aktualizácie firmvéru

Vaše balíky nie sú to jediné, čo zastaráva. Mnohé notebooky a periférie dodávajú firmvér pre BIOS, SSD a doky cez Linux Vendor Firmware Service a _Update > Firmware_ v menu Omarchy stiahne a nainštaluje všetko, čo má váš hardvér pripravené. Pri prvom spustení nainštaluje `fwupd`. Veľa firmvéru sa dá zapísať len počas reštartu, takže sa nečudujte, ak vás oň požiada.

Keď potrebujete zmeniť nastavenie v samotnom BIOSe, podržte `Alt` v systémovom menu (`Super + Escape`) a _Reboot_ sa zmení na _Reboot to BIOS_, čo reštartuje priamo do nastavenia firmvéru bez toho, aby ste museli pri štarte trafiť správnu klávesu. Z terminálu je to `omarchy system firmware`.

### Prepínanie jadier

Jadro je srdcom Linuxu, časťou, ktorá komunikuje s vaším hardvérom. Omarchy štartuje vlastné jadro `linux-omarchy`, ale môžete mať vedľa neho nainštalované aj iné, napríklad štandardné jadro Archu `linux` alebo experimentálne zostavenie, ktoré testujete.

Keď ich je viac než jedno, _Update > Kernel_ v menu Omarchy ich vypíše s fajkou vedľa toho, ktoré sa štartuje predvolene. Vyberte iné, raz zadajte heslo a po ďalšom reštarte sa naštartuje ono. Ostatné jadrá zostanú v boot menu, takže si nejaké stále môžete vybrať ručne, ak vám nové predvolené spôsobí problémy.

V termináli:

- `omarchy kernel` zobrazí aktuálne predvolené jadro.
- `omarchy kernel list` zobrazí, čo je nainštalované.
- `omarchy kernel set <kernel>` prepne jadro.
