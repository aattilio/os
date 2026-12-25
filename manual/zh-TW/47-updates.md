# 更新

只要一個選單項目，就能讓一切保持最新：在 Omarchy 選單中選 _更新 > Omarchy_（`Super + Space`），或在終端機執行 `omarchy update`。它會更新 Omarchy 本身和系統上的每一個套件，並先建立一份[快照](48-system-snapshots.md)，所以就算更新出了問題，也只要重新開機就能還原。

有新版本推出時，你的時鐘右邊會出現一個圓形箭頭圖示。點一下它，更新程序就會開始。

![頂部列中時鐘旁邊的更新圖示](images/update-available.webp)

### 一次更新會做些什麼

Omarchy 本身是透過 [Omarchy 套件儲存庫](https://github.com/omacom-io/omarchy-pkgs)，以一般的 pacman 套件形式安裝（pacman 是 Arch 的套件管理器）。一次更新會：

1. 為目前的系統建立一份快照。
2. 安裝[最新 Omarchy 版本](https://github.com/omacom/omarchy/releases)，並從 [Omarchy Arch 鏡像站](https://github.com/omacom-io/omarchy-mirror)更新所有系統套件。
3. 執行所有待處理的遷移，也就是那些讓你現有設定跟上新版本的小腳本。
4. 如果你有安裝來自 [AUR](https://aur.archlinux.org/) 的套件，也一併更新它們。

### 不要直接用 pacman 或 yay 更新

如果你已經熟悉 Arch，你可能會想自己直接執行 `pacman -Syu` 或 `yay -Syu`。但這樣你就會錯過 Omarchy 在安裝新套件時一併執行的快照、遷移和設定更新。這就是為什麼 Omarchy 會阻止直接進行系統升級，並改為引導你使用 `omarchy update`。（如果你真的知道自己在做什麼，那道防護會告訴你如何只針對單次交易繞過它。）

### 還原有問題的更新

如果更新後遇到問題，就把系統還原到更新前剛建立的那份快照。在 Omarchy 選單中選 _系統 > 快照_，或在機器開機時按住 `Space`，然後選擇更新前的那份快照。在使用 Limine 開機的舊安裝上，在 Limine 啟動時按任意鍵，然後在那裡選擇快照。完整程序請見[系統快照](48-system-snapshots.md)，包括機器完全無法啟動時該怎麼做。

如果壞掉的是你的設定檔而不是更新本身，請見[重設為預設值](44-dotfiles.md#resetting-to-the-defaults)。

### 韌體更新

會過期的不只是你的套件。許多筆記型電腦和周邊設備會透過 Linux Vendor Firmware Service 提供 BIOS、SSD 和擴充基座韌體，而 Omarchy 選單中的 _更新 > 韌體_ 會取得並安裝你的硬體正在等待的所有更新。第一次執行時，它會安裝 `fwupd`。許多韌體只能在重新開機期間寫入，所以如果被要求重新開機，不用覺得意外。

當你需要變更 BIOS 本身的設定時，在系統選單（`Super + Escape`）中按住 `Alt`，_重新開機_ 就會變成 _重新開機進入 BIOS_，直接重新開機進入韌體設定畫面，不用在開機時搶按正確的按鍵。在終端機中，則是執行 `omarchy system firmware`。

### 切換核心

核心是 Linux 的中心，也就是負責和你的硬體溝通的那個部分。Omarchy 使用它自己的 `linux-omarchy` 核心開機，但你可以在旁邊同時安裝其他核心，例如 Arch 原廠的 `linux` 核心，或你正在測試的實驗性建置。

當有多個核心時，Omarchy 選單中的 _更新 > 核心_ 會列出它們，並在預設開機的那一個旁邊打勾。選另一個，輸入一次你的密碼，它就會在下次重新開機後啟動。其他核心仍會留在開機選單中，所以如果新的預設核心讓你遇到問題，你還是可以手動選一個來開機。

在終端機中：

- `omarchy kernel` 顯示目前的預設核心。
- `omarchy kernel list` 顯示已安裝的核心。
- `omarchy kernel set <kernel>` 進行切換。
