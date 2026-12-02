# 🟢 herdr-phosphor

Herdr（`herdr-app`）的駭客風磷光綠主題、layout、sidebar／分頁 mod、單色圖示與快捷鍵。

## 🚀 Quick start

Linux／macOS：

```sh
git clone <this repo> && cd herdr-phosphor && ./install.sh
```

Windows（PowerShell）：

```powershell
git clone <this repo>; cd herdr-phosphor
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

設定資料夾預設為 `~/.config/herdr-app`（Windows 為 `%USERPROFILE%\.config\herdr-app`），可用 `HERDR_APP_HOME` 覆寫。

原有的 `keys.json` 會備份為 `keys.json.bak-<time>`。安裝後按 `ctrl-shift-l` 切換到 `phosphor` layout。

指定 machine 開新 space：`alt-shift-1/2/3…` 依側欄順序（1 = 本機，其餘 machine 依名稱排序）在該 machine 開新 space；未連線的 machine 不動作。`alt-1…9` 則是切換 space。

## 🔤 字型

terminal 字型為 `JetBrainsMono Nerd Font`（Regular／Medium／Bold，OFL 授權），隨 `mods/phosphor-chrome/fonts/` 一併安裝，Herdr 啟動時自動載入。Nerd Font 的圖示是單色向量，會跟著 ANSI 顏色走，不會像 Noto Color Emoji 縮小後糊掉。
