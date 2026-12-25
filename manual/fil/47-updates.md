# Mga Update

Pinapanatili ng isang entry sa menu na napapanahon ang lahat: _Update > Omarchy_ sa menu ng Omarchy (`Super + Space`), o `omarchy update` sa terminal. Ina-update nito ang Omarchy mismo at bawat package sa system, at kumukuha muna ito ng [snapshot](48-system-snapshots.md), kaya ang isang masamang update ay hindi kailanman hihigit sa isang restart ang layo mula sa maibabalik.

Kapag may bagong release na, may lalabas na icon na bilog na arrow sa kanan ng iyong orasan. I-click ito at magsisimula ang proseso ng pag-update.

![Ang icon ng update sa tabi ng orasan sa top bar](images/update-available.webp)

### Ano ang ginagawa ng isang update

Naka-install ang Omarchy mismo bilang regular na mga pacman package (ang pacman ay ang package manager ng Arch) mula sa [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). Ang isang update ay:

1. Kumukuha ng snapshot ng system sa kasalukuyang kalagayan nito.
2. Ini-install [ang pinakabagong release ng Omarchy](https://github.com/omacom/omarchy/releases) at ina-update ang lahat ng package ng system mula sa [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Pinapatakbo ang anumang nakabinbing mga migration, ang maliliit na script na nag-aayon sa iyong kasalukuyang setup sa bagong release.
4. Ina-update ang mga package mula sa [AUR](https://aur.archlinux.org/), kung may na-install ka mang anuman mula roon.

### Huwag mag-update nang direkta gamit ang pacman o yay

Kung pamilyar ka na sa Arch, maaaring matukso kang patakbuhin na lang ang `pacman -Syu` o `yay -Syu` nang ikaw mismo. Ngunit makaliligtaan mo ang snapshot, mga migration, at mga update sa configuration na pinapatakbo ng Omarchy kasabay ng mga bagong package. Kaya pinipigilan ng Omarchy ang isang direktang pag-upgrade ng system at itinuturo ka sa `omarchy update` sa halip. (Kung talagang alam mo ang ginagawa mo, sasabihin sa iyo ng guard kung paano ito i-bypass para sa isang transaksyon.)

### Pag-rollback ng mga masamang update

Kung magkaproblema ka pagkatapos ng isang update, i-rollback ang system pabalik sa snapshot na kinuha bago ito. Piliin ang _System > Snapshots_ sa menu ng Omarchy, o pindutin nang matagal ang `Space` habang nagsisimula ang machine, at piliin ang snapshot mula bago ang update. Sa mas lumang mga install na nagbo-boot gamit ang Limine, pindutin ang anumang key habang nagsisimula ang Limine at piliin ang snapshot doon. Tingnan ang [mga snapshot ng system](48-system-snapshots.md) para sa buong proseso, kasama ang dapat gawin kapag ayaw nang magsimula ng machine.

Kung ang mga configuration file mo ang sira sa halip na ang update, tingnan ang [pag-reset sa mga default](44-dotfiles.md#resetting-to-the-defaults).

### Mga update sa firmware

Hindi lang ang mga package mo ang naluluma. Maraming laptop at peripheral ang nagpapadala ng BIOS, SSD, at dock firmware sa pamamagitan ng Linux Vendor Firmware Service, at kukunin at i-install ng _Update > Firmware_ sa menu ng Omarchy ang anumang naghihintay para sa iyong hardware. Ini-install nito ang `fwupd` sa unang beses na patakbuhin mo ito. Maraming firmware ang maisusulat lamang sa panahon ng isang reboot, kaya huwag magtaka kung hilingin sa iyo ang isa.

Kapag kailangan mong baguhin ang isang setting sa BIOS mismo, pindutin nang matagal ang `Alt` sa system menu (`Super + Escape`) at ang _Reboot_ ay magiging _Reboot to BIOS_, na direktang magre-restart papunta sa firmware setup nang hindi mo kailangang abangan ang tamang key sa boot. Mula sa terminal, ito ay `omarchy system firmware`.

### Pagpapalit ng mga kernel

Ang kernel ay ang pinakapuso ng Linux, ang bahaging nakikipag-usap sa iyong hardware. Nagbo-boot ang Omarchy gamit ang sarili nitong `linux-omarchy` kernel, ngunit maaari kang magpanatili ng iba pang naka-install sa tabi nito, tulad ng stock na `linux` kernel ng Arch o isang experimental build na sinusubukan mo.

Kapag may higit sa isa, inililista sila ng _Update > Kernel_ sa menu ng Omarchy na may check sa tabi ng nagbo-boot bilang default. Pumili ng isa pa, ilagay ang iyong password nang isang beses, at magbo-boot ito pagkatapos ng susunod na restart. Ang iba pang mga kernel ay mananatili sa boot menu, kaya maaari ka pa ring pumili ng isa nang manu-mano kung bigyan ka ng problema ng bagong default.

Sa terminal:

- Ipinapakita ng `omarchy kernel` ang kasalukuyang default.
- Ipinapakita ng `omarchy kernel list` kung ano ang naka-install.
- Lumilipat ang `omarchy kernel set <kernel>`.
