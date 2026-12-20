# ZipUnziper 專案工作規則

## 自動提交與推送

- 每次完成專案修改後，檢查 Git 差異，只暫存本次任務相關檔案。排除敏感資訊、建置產物及使用者其他未提交的修改。
- 執行 `git diff --cached --check`。若修改程式或介面，執行 `dotnet build` 和相關測試。檢查失敗時先修正並重試，若仍失敗則保留變更並回報。
- 檢查通過且有變更時，自動以簡潔的繁體中文訊息執行 Git 提交，無須再次詢問。沒有變更時略過提交。
- 確認 origin 指向 https://github.com/huang1988pioneer/ZipUnziper.git 後，自動推送至遠端同名分支。禁止強制推送。若遠端不符、歷史分歧或權限不足，保留本機提交並回報原因。
- 完成後回報分支、提交雜湊、驗證及推送結果。若使用者明確要求暫停提交或推送，依當次指示處理。

## App 圖標與啟動

- 保留 ZipUnziper 專屬圖標。更新圖標時同步維護 SVG、視窗與執行檔使用的 ICO，以及 macOS App 使用的 ICNS。
- 啟動 App 時只顯示主視窗，不額外開啟終端機、主控台或空白背景視窗。已有主視窗時優先切回該視窗，避免重複啟動。
- macOS 使用 `packaging/build-macos.sh` 建置單一執行檔並自動更新桌面的 ZipUnziper.app，透過 `open "$HOME/Desktop/ZipUnziper.app"` 啟動，避免直接用 Finder 開啟命令列執行檔。
