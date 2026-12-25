# යාවත්කාලීන කිරීම්

එක් මෙනු අයිතමයක් සියල්ලම යාවත්කාලීනව තබා ගනී: Omarchy මෙනුවෙහි (`Super + Space`) _Update > Omarchy_, නැතහොත් terminal එකෙහි `omarchy update`. එය Omarchy ම සහ පද්ධතියෙහි ඇති සෑම package එකක්ම යාවත්කාලීන කරන අතර, පළමුව [snapshot](48-system-snapshots.md) එකක් ගන්නා බැවින්, නරක යාවත්කාලීනයක් අහෝසි කිරීම restart එකකට වඩා දුර නොවේ.

නව නිකුතුවක් නිකුත් වූ විට, ඔබේ ඔරලෝසුවට දකුණු පසින් රවුම් ඊතල නිරූපකයක් දිස් වේ. එය click කරන්න, එවිට යාවත්කාලීන කිරීමේ ක්‍රියාවලිය ආරම්භ වේ.

![ඉහළ තීරුවෙහි ඔරලෝසුව අසල ඇති යාවත්කාලීන නිරූපකය](images/update-available.webp)

### යාවත්කාලීනයක් කරන්නේ කුමක්ද

Omarchy ම [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs) වෙතින් සාමාන්‍ය pacman packages ලෙස ස්ථාපනය කෙරේ (pacman යනු Arch හි package manager එකයි). යාවත්කාලීනයක්:

1. පද්ධතිය දැනට පවතින ආකාරයෙහිම snapshot එකක් ගනී.
2. [නවතම Omarchy නිකුතුව](https://github.com/omacom/omarchy/releases) ස්ථාපනය කරන අතර [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) වෙතින් සියලුම පද්ධති packages යාවත්කාලීන කරයි.
3. ඔබේ පවතින සැකසුම නව නිකුතුවට ගැළපෙන අයුරින් ගෙන එන කුඩා scripts වන, ඉතිරි වී ඇති ඕනෑම migrations ක්‍රියාත්මක කරයි.
4. ඔබ කිසියම් ඒවා ස්ථාපනය කර ඇත්නම්, [AUR](https://aur.archlinux.org/) වෙතින් packages යාවත්කාලීන කරයි.

### pacman හෝ yay කෙලින්ම භාවිත කර යාවත්කාලීන නොකරන්න

ඔබ දැනටමත් Arch පිළිබඳව හුරුපුරුදු නම්, ඔබ විසින්ම `pacman -Syu` හෝ `yay -Syu` ධාවනය කිරීමට පෙළඹෙන්නට ඉඩ ඇත. එහෙත් එවිට, Omarchy නව packages සමඟම එකට ක්‍රියාත්මක කරන snapshot එක, migrations සහ configuration යාවත්කාලීන කිරීම් ඔබට මඟ හැරෙනු ඇත. Omarchy කෙලින්ම පද්ධතිය උත්ශ්‍රේණිගත කිරීම නවත්වන්නේත්, ඒ වෙනුවට `omarchy update` වෙත ඔබව යොමු කරන්නේත් එබැවිනි. (ඔබ සැබවින්ම ඔබ කරන්නේ කුමක්ද යන්න දන්නේ නම්, එක් ගනුදෙනුවක් සඳහා එය මඟ හැර යන ආකාරය guard එක ඔබට කියා දෙනු ඇත.)

### නරක යාවත්කාලීන ආපසු හැරවීම

යාවත්කාලීනයකින් පසුව ඔබට ගැටලුවක් ඇති නම්, ඊට මොහොතකට පෙර ගනු ලැබූ snapshot එක වෙත පද්ධතිය ආපසු හරවන්න. Omarchy මෙනුවෙහි _System > Snapshots_ තෝරන්න, නැතහොත් යන්ත්‍රය ආරම්භ වන විට `Space` ඔබාගෙන සිටින්න, ඉන්පසු යාවත්කාලීනයට පෙර snapshot එක තෝරන්න. Limine සමඟ boot වන පැරණි ස්ථාපනයන්හි, Limine ආරම්භ වන විට ඕනෑම key එකක් ඔබා එහිදී snapshot එක තෝරන්න. යන්ත්‍රය කිසිසේත්ම ආරම්භ නොවන විට කළ යුතු දේ ඇතුළුව සම්පූර්ණ ක්‍රියාපටිපාටිය සඳහා [system snapshots](48-system-snapshots.md) බලන්න.

බිඳ වැටී ඇත්තේ යාවත්කාලීනයට වඩා ඔබේ configuration files නම්, [resetting to the defaults](44-dotfiles.md#resetting-to-the-defaults) බලන්න.

### Firmware යාවත්කාලීන කිරීම්

කල් ඉකුත් වන්නේ ඔබේ packages පමණක් නොවේ. බොහෝ laptops සහ පර්යන්ත උපාංග BIOS, SSD සහ dock firmware Linux Vendor Firmware Service හරහා සපයන අතර, Omarchy මෙනුවෙහි _Update > Firmware_ මඟින් ඔබේ hardware සඳහා බලා සිටින ඕනෑම දෙයක් ලබා ගෙන ස්ථාපනය කරනු ඇත. ඔබ එය පළමු වරට ධාවනය කරන විට එය `fwupd` ස්ථාපනය කරයි. බොහෝ firmware ලිවිය හැක්කේ reboot එකක් අතරතුර පමණක් බැවින්, එවැන්නක් කිරීමට ඔබෙන් ඉල්ලා සිටියහොත් විස්මයට පත් නොවන්න.

ඔබට BIOS එකෙහිම සැකසුමක් වෙනස් කිරීමට අවශ්‍ය වූ විට, system menu එකෙහි (`Super + Escape`) `Alt` ඔබාගෙන සිටින්න, එවිට _Reboot_ යන්න _Reboot to BIOS_ බවට හැරේ. එය boot වන විට නිවැරදි key එක අල්ලා ගැනීමට සිදු නොවී, කෙලින්ම firmware setup එක වෙත restart වේ. Terminal එකෙන් එය `omarchy system firmware` වේ.

### Kernels මාරු කිරීම

Kernel එක යනු Linux හි හරයයි, ඔබේ hardware සමඟ කතා කරන කොටසයි. Omarchy එහිම `linux-omarchy` kernel එක boot කරයි, එහෙත් ඔබට සම්මත Arch `linux` kernel එක හෝ ඔබ පරීක්ෂා කරන පර්යේෂණාත්මක build එකක් වැනි අනෙකුත් ඒවා ඊට අසලින්ම ස්ථාපනය කර තබා ගත හැක.

එකකට වඩා ඇති විට, Omarchy මෙනුවෙහි _Update > Kernel_ ඒවා ලැයිස්තුගත කරන අතර, පෙරනිමියෙන් boot වන එක අසල check එකක් දක්වයි. තවත් එකක් තෝරන්න, ඔබේ මුරපදය වරක් ඇතුළත් කරන්න, එවිට එය මීළඟ restart එකෙන් පසුව boot වනු ඇත. අනෙකුත් kernels boot menu එකෙහි රැඳී ඇති බැවින්, නව පෙරනිමිය ඔබට ගැටලු ඇති කළහොත් ඔබට තවමත් අතින් එකක් තෝරා ගත හැක.

Terminal එකෙහි:

- `omarchy kernel` වත්මන් පෙරනිමිය පෙන්වයි.
- `omarchy kernel list` ස්ථාපනය කර ඇති දේ පෙන්වයි.
- `omarchy kernel set <kernel>` මාරු කරයි.
