#Requires AutoHotkey v2.0
#SingleInstance Force

; Rebuild the Windows thumbnail cache (fixes generic icons instead of image previews)
; Hotstring: type ;clearthumbs to run it (fires immediately, no Space or Enter needed)
;
; Disclaimer: Provided as-is, with no warranty. Closes all open File Explorer
; windows. Save your work first. Use at your own risk. Not affiliated with
; Microsoft or AutoHotkey.

:*:;clearthumbs::RebuildThumbnails()

RebuildThumbnails() {
    if MsgBox("This will close File Explorer, delete the thumbnail cache, and restart Explorer.`n`n"
              . "All open Explorer windows will close. Save your work first.`n"
              . "Provided as-is, with no warranty. Use at your own risk.`n`nContinue?",
              "Rebuild Thumbnails", "YesNo Icon?") != "Yes"
        return

    ; Close Explorer (taskkill /f /im explorer.exe)
    RunWait("taskkill /f /im explorer.exe", , "Hide")
    Sleep(1000)

    ; Delete thumbcache_*.db (del /f /s /q /a)
    cacheDir := EnvGet("LOCALAPPDATA") "\Microsoft\Windows\Explorer"
    RunWait(A_ComSpec ' /c del /f /s /q /a "' cacheDir '\thumbcache_*.db"', , "Hide")

    ; Restart Explorer (start explorer.exe)
    Run("explorer.exe")

    TrayTip("Thumbnail cache cleared and Explorer restarted.", "Rebuild Thumbnails")
}
