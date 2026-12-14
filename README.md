# RebuildThumbnails

![RebuildThumbnails](rebuildthumbnails-banner.png)

An AutoHotkey v2 script that clears the Windows thumbnail cache and restarts File Explorer. Use it when image files show the generic picture icon instead of a real preview.

## Requirements

- Windows (written for Windows; not tested on every version)
- [AutoHotkey v2](https://www.autohotkey.com/)

## Usage

1. Double-click `RebuildThumbnails.ahk` to load it. To load it at every sign-in, put a shortcut to it in your Startup folder (Win+R, then `shell:startup`).
2. Type `;clearthumbs` in any window. The hotstring fires immediately, with no Space or Enter needed.
3. Click **Yes** in the confirmation box.

Closing Explorer closes every open folder window, which is why the script asks first. **No** cancels with nothing changed.

## What it does

1. Closes Explorer with `taskkill /f /im explorer.exe`, then waits one second.
2. Deletes every `thumbcache_*.db` file in `%LOCALAPPDATA%\Microsoft\Windows\Explorer`.
3. Starts `explorer.exe` again.
4. Shows a tray notification when finished.

All commands run hidden, so no cmd window appears. Windows rebuilds the cache as you browse folders, so the first view of a large image folder may load slowly.

## If thumbnails are still missing

- Open File Explorer Options, then the View tab, and uncheck **Always show icons, never thumbnails**.
- Under Advanced system settings, Performance Settings, check **Show thumbnails instead of icons**.
- Use Medium, Large or Extra large icons view. List and Details views only show small icons.
- Files in Dropbox or OneDrive that are set to online-only show generic icons. Right-click the folder and choose to make it available offline.
- Make sure you are running AutoHotkey v2, not v1.

## License

Released under the MIT License. See [LICENSE](LICENSE).

## Disclaimer

Provided as-is, with no warranty. Closes all open File Explorer windows, and the taskbar and desktop briefly disappear while Explorer restarts, so save your work first. Use at your own risk.

Windows and AutoHotkey are names of their respective owners. This project is not affiliated with or endorsed by Microsoft or AutoHotkey.
