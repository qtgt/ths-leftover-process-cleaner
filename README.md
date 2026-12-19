# ths-leftover-process-cleaner

同花顺 (THS, hexin) keeps two helper processes, `hexinhelper.exe` and `hxdaemonprocess.exe`, running after the main window is closed. These two batch files clean them up.

## Files

- `killth.bat` — kills both processes once, asks for elevation through UAC if needed.
- `ths.bat` — starts `hexin.exe` if it isn't running, relaunches itself hidden, checks every 3 seconds whether the main process is still alive, and once it exits kills the two leftovers after a 2 second delay.

## Usage

1. In `ths.bat`, set `APP_DIR` to where 同花顺 is installed. It is `C:\同花顺软件\同花顺` by default.
2. Double-click `ths.bat`, or drop a shortcut to it in the startup folder.
3. To clean up without starting the app, run `killth.bat`.

## Notes

- Only tested with the desktop version of 同花顺; if the process names change in a later version, edit the `taskkill` lines.
